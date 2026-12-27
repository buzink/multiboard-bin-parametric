from lib import *
R=random.Random(4)
def plastic(n,h,r=.3,grain=.0015,speck=None,drift=1):
    """Molded plastic with handling wear: uneven gloss, fine scratches and slight color drift."""
    m=mat('p_'+n,srgb(h),r,IOR=1.5); t,N,L,b=nodes(m)
    if len(N)>3: return m
    tc=N.new('ShaderNodeTexCoord').outputs['Object']; c=srgb(h)
    col=ramp(N,L,noise(N,L,tc,1.1,4,.6),.3,.7,tuple(x*(1-.14*drift) for x in c),tuple(min(1,x*(1+.08*drift)+.002*drift) for x in c))
    if speck:   # fine paint overspray
        mx=N.new('ShaderNodeMix'); mx.data_type='RGBA'; cl=N.new('ShaderNodeMath'); cl.operation='MULTIPLY'   # clustered, not an even sprinkle
        L.new(ramp(N,L,noise(N,L,tc,13,3,.6),.70,.715,(0,0,0),(1,1,1)),cl.inputs[0]); L.new(ramp(N,L,noise(N,L,tc,.55,1),.52,.60,(0,0,0),(.8,.8,.8)),cl.inputs[1]); L.new(cl.outputs[0],mx.inputs[0]); L.new(col,mx.inputs[6]); mx.inputs[7].default_value=(*srgb(speck),1); col=mx.outputs[2]
    L.new(col,b.inputs['Base Color'])
    st=N.new('ShaderNodeVectorMath'); st.operation='MULTIPLY'; st.inputs[1].default_value=(9,9,.9); L.new(tc,st.inputs[0])
    wear=N.new('ShaderNodeMath'); wear.operation='ADD'; L.new(noise(N,L,tc,.9,5,.7),wear.inputs[0]); L.new(noise(N,L,st.outputs[0],3,3,.7),wear.inputs[1])
    q=N.new('ShaderNodeMapRange'); q.inputs[1].default_value=.7; q.inputs[2].default_value=1.3; q.inputs[3].default_value=max(.06,r-.10); q.inputs[4].default_value=r+.16; L.new(wear.outputs[0],q.inputs[0]); L.new(q.outputs[0],b.inputs['Roughness'])
    L.new(bump(N,L,noise(N,L,tc,42,2),grain,.6,bump(N,L,noise(N,L,tc,1.6,2),.02,.12)),b.inputs['Normal'])
    return m
soft=lambda h='1a1a1b':plastic('soft'+h,h,.62,.006)
def metal(n,c,r,dirt=.28):
    m=mat(n,c,r,1); t,N,L,b=nodes(m)
    if len(N)>3: return m
    tc=N.new('ShaderNodeTexCoord').outputs['Object']; w=noise(N,L,tc,2.2,6,.75)
    q=N.new('ShaderNodeMapRange'); q.inputs[1].default_value=.3; q.inputs[2].default_value=.7; q.inputs[3].default_value=r-.07; q.inputs[4].default_value=r+.16; L.new(w,q.inputs[0]); L.new(q.outputs[0],b.inputs['Roughness'])
    L.new(ramp(N,L,w,.3,.65,tuple(x*(1-dirt) for x in c),c),b.inputs['Base Color']); L.new(bump(N,L,noise(N,L,tc,30,3,.7),.002,.4),b.inputs['Normal']); return m
steel=lambda:metal('steel',(.55,.55,.56),.24)
zinc=lambda:metal('zinc',(.60,.58,.54),.28)
def text_mesh(txt,size,m,place,font=None,extrude=0,spacing=1):
    """Text as a mesh; place(x,y,z) maps the flat text to its surface."""
    c=bpy.data.curves.new('txt','FONT'); c.body=txt; c.size=size; c.align_x='CENTER'; c.align_y='CENTER'; c.extrude=extrude; c.space_character=spacing; c.offset=size*.012
    o=bpy.data.objects.new('txt',c); C.scene.collection.objects.link(o); C.view_layer.update()
    me=bpy.data.meshes.new_from_object(o.evaluated_get(C.evaluated_depsgraph_get())); bpy.data.objects.remove(o)
    for v in me.vertices: v.co=place(*v.co)
    me.materials.clear(); me.materials.append(m); o=bpy.data.objects.new('print',me); C.scene.collection.objects.link(o); return o
def wrap_text(txt,size,r,z,m,t0=-90,spacing=1):
    t0=math.radians(t0); return text_mesh(txt,size,m,lambda x,y,_:((r+.018)*math.cos(t0+x/r),(r+.018)*math.sin(t0+x/r),z+y),spacing=spacing)
def flat_text(txt,size,z,m,rot=0,extrude=.012):
    a=math.radians(rot); return text_mesh(txt,size,m,lambda x,y,e:(x*math.cos(a)-y*math.sin(a),x*math.sin(a)+y*math.cos(a),z+e),extrude=extrude)
def panel(name,surf,t0,hw,z0,z1,m,h=.035,ridge=0,pitch=.22):
    """Raised soft-grip inlay with rounded ends on a surface radius surf(theta,z)."""
    v=[];f=[];S=64;K=26; zc,hz=(z0+z1)/2,(z1-z0)/2
    for k in range(K+1):
        p=k/K
        for s in range(S):
            a=2*math.pi*s/S; ca,sa=math.cos(a),math.sin(a); e=(abs(ca)**2.6+abs(sa)**2.6)**(-1/2.6)
            t=t0+hw*p*e*ca; z=zc+hz*p*e*sa; q=surf(t,z)+h*(1-p**14)-.012+(ridge*(.5+.5*math.cos(2*math.pi*z/pitch))*(1-p**6)); v.append((q*math.cos(t),q*math.sin(t),z))
    for k in range(K):
        for s in range(S): j=(s+1)%S; f.append((k*S+s,k*S+j,(k+1)*S+j,(k+1)*S+s))
    return add(name,v,f,m,60)
def pen(col,L=14.2,cap='1b1b1d'):
    a=lathe('pen',[(0,0),(.05,0),(.09,.25),(.33,1.2),(.36,1.6),(.36,L-3.2)],plastic(col,col,.28),32)
    b=lathe('pencap',[(.355,L-3.2),(.385,L-3.17),(.40,L-3.1),(.40,L-1.35),(.385,L-1.28),(.35,L-1.24),(.30,L-1.22),(.29,L-1.2)],plastic(cap,cap,.2),40)
    k=lathe('penknob',[(.27,L-1.24),(.27,L-.25),(.25,L-.1),(.19,L-.02),(0,L)],metal('chrome',(.62,.62,.63),.16),32)
    r=lathe('penring',[(.36,L-3.36),(.41,L-3.34),(.41,L-3.2),(.36,L-3.18)],metal('chrome',(.62,.62,.63),.16),40)
    v=[(0,.40,L-1.42),(0,.56,L-1.36),(0,.60,L-1.7),(0,.56,L-3.0),(0,.50,L-4.2),(0,.44,L-4.45),(0,.52,L-4.7)]
    c=tube('clip',v,.075,metal('chrome',(.62,.62,.63),.16)); c.scale=(1.7,1,1)
    return group('pen',[a,b,k,r,c])
def marker(col,L=13.6):
    ink=plastic('mink','28282a',.5)
    a=lathe('mbody',[(0,0),(.55,0),(.62,.08),(.62,L-5.2)],plastic('mk','e9e7e1',.35),40)
    r=lathe('mring',[(.625,L-5.6),(.64,L-5.58),(.64,L-5.22),(.625,L-5.2)],plastic(col,col,.3),40)
    b=lathe('mcap',[(.64,L-5.2),(.685,L-5.17),(.69,L-5.1),(.69,L-4.7),(.665,L-4.62),(.65,L-.75),(.645,L-.35),(.62,L-.2),(.56,L-.08),(.47,L-.02),(.40,L),(.38,L-.05),(0,L-.05)],plastic(col,col,.25),144,
            lambda t,z,q:q+(.016*math.cos(24*t) if L-4.65<z<L-.7 else 0))
    v=[(0,.62,L-.75),(0,.86,L-.7),(0,.90,L-1.1),(0,.86,L-2.6),(0,.80,L-3.4),(0,.74,L-3.7)]
    c=tube('mclip',v,.10,plastic(col,col,.25)); c.scale=(1.9,1,1)
    t=text_mesh('PERMANENT',.42,ink,lambda x,y,_:((.638)*math.cos(-math.pi/2+y/.63),(.638)*math.sin(-math.pi/2+y/.63),L-8.4-x))
    return group('marker',[a,r,b,c,t])
def pencil(col,L=16.5):
    hexr=lambda t,z,q:q/math.cos((t%(math.pi/3))-math.pi/6)*math.cos(math.pi/6)
    a=lathe('pc',[(.37,0),(.37,L-1.9)],plastic(col,col,.22),96,hexr,25); k=.37/2.0
    wood=mat('pinewood',srgb('d9b283'),.75); t,N,LK,b=nodes(wood)
    if len(N)<4:
        tc=N.new('ShaderNodeTexCoord').outputs['Object']; sc=N.new('ShaderNodeVectorMath'); sc.operation='MULTIPLY'; sc.inputs[1].default_value=(14,14,1.2); LK.new(tc,sc.inputs[0])
        g=noise(N,LK,sc.outputs[0],2,4,.7); LK.new(ramp(N,LK,g,.35,.65,srgb('b98a58'),srgb('e6c597')),b.inputs['Base Color']); LK.new(bump(N,LK,g,.01,.5),b.inputs['Normal'])
    w=lathe('pw',[(.37,L-1.9),(.115,L-k**-1*.115)],wood,96,lambda t,z,q:hexr(t,z,q) if q>.3 else q)
    for o in(a,w):   # sharpening a hex pencil leaves a scalloped paint edge
        for v in o.data.vertices:
            if abs(v.co.z-(L-1.9))<1e-4 and math.hypot(v.co.x,v.co.y)>.2: v.co.z=L-math.hypot(v.co.x,v.co.y)/k
    g=lathe('pg',[(.115,L-.115/k),(.035,L-.06),(.02,L-.03),(0,L-.02)],mat('lead',(.03,.03,.035),.35),24)
    return group('pencil',[a,w,g])
def screwdriver(col,L=17,hl=8.5,r=1.25,sr=.26,accent='17181a',mark='PH2'):
    """Two-component handle: hard colored core, soft dark grip inlays, printed tip size."""
    z0=L-hl; za,zb=z0+1.9,L-.95
    def env(z): u=min(1,max(0,(z-za)/(zb-za))); return r*(.80+.20*math.sin(math.pi*(.14+.66*u)))
    def lobe(t): return 1-.055*(.5+.5*math.cos(3*t))
    ez=lambda z:min(1,max(0,(z-z0-1.5)/.7))*min(1,max(0,(L-.35-z)/.7))
    surf=lambda t,z:env(z)*(1+(lobe(t)-1)*ez(z))
    pr=[(0,z0),(sr+.12,z0),(.50,z0+.03),(.60,z0+.12),(.63,z0+.3),(.60,z0+.85),(.62,z0+1.15),(.72,z0+1.5)]
    pr+=[(env(za+u*(zb-za)),za+u*(zb-za)) for u in [i/30 for i in range(31)]]
    R1=env(zb); pr+=[(R1*.985,L-.62),(R1*.94,L-.36),(R1*.86,L-.17),(R1*.76,L-.06),(R1*.66,L-.02)]
    h=lathe('sdh',pr,plastic(col,col,.24),192,lambda t,z,q:q*(1+(lobe(t)-1)*ez(z)))
    hexm=lathe('sdb',[(.60,z0+.32),(.66,z0+.36),(.66,z0+.78),(.60,z0+.82)],plastic(col,col,.24),96,lambda t,z,q:q/math.cos((t%(math.pi/3))-math.pi/6)*.98,25)
    e=lathe('sde',[(R1*.67,L-.05),(R1*.655,L+.0),(R1*.60,L+.015),(0,L+.02)],soft(accent),64)
    g=[panel('sdg',surf,2*math.pi*i/3,.62,z0+2.0,L-1.0,soft(accent),.04,.018) for i in range(3)]
    s=lathe('sds',[(0,0),(sr*.6,0),(sr,.5),(sr,z0+.1)],steel(),32)
    return group('sd',[h,hexm,e,s,flat_text(mark,R1*.52,L+.022,plastic('wht','dddcd6',.5),0)]+g)
def pliers(col,L=17.5,spread=2.3):
    """Handles up; the jaws end in the bin. Red sleeves with dark soft inlays."""
    obs=[]
    for s in(-1,1):
        pts=[(s*.35,0,4.5),(s*.75,0,6.2),(s*spread*.62,0,8.6),(s*spread*.74,0,11.6),(s*spread*.68,0,14.5),(s*spread*.80,0,L-.6),(s*spread*.88,0,L)]
        o=tube('grip',pts,.50,plastic(col,col,.34),radii=[.62,.8,1.0,1.08,1.0,.98,.86],res=10); o.scale=(1,.8,1); obs.append(o)
        # inlay follows the outer front of the sleeve
        q=[(x+s*.10,-.30,z) for x,y,z in pts[2:-1]]; q=[(q[0][0]-s*.1,-.22,q[0][2]-.7)]+q+[(pts[-1][0],-.22,L-.35)]
        o=tube('gripin',q,.27,soft(),radii=[.3,.95,1.05,1.0,.95,.3],res=8); obs.append(o)
        obs.append(tube('shank',[(s*-.3,0,2.4),(s*.05,0,3.6),(s*.4,0,4.8),(s*.8,0,6.4)],.42,steel(),radii=[1.2,1.2,.95,.8]))
    obs.append(lathe('jaw',[(0,0),(.35,0),(.75,2.2),(.95,3.2),(.6,4.1),(0,4.3)],steel(),24)); obs[-1].scale=(1,.55,1)
    return group('pliers',obs)
def scissors(col='c5281c',L=16.5):
    obs=[]
    for s,(rx,rz) in((-1,(1.5,2.9)),(1,(1.4,2.1))):
        cx,cz=s*1.75,L-rz-.2
        ring=[(cx+rx*math.cos(a)*(1+.10*s*math.sin(a)),0,cz+rz*math.sin(a)) for a in[2*math.pi*i/14 for i in range(14)]]
        o=tube('loop',ring,.47,plastic(col,col,.32),cyc=True,res=10); o.scale=(1,.9,1); obs.append(o)
        inner=[(cx+(x-cx)*(1-.30/rx),0,cz+(z-cz)*(1-.30/rz)) for x,_,z in ring]
        obs.append(tube('loopin',inner,.30,soft(),cyc=True,res=8))
        obs.append(tube('arm',[(cx*.95,0,cz-rz*.95),(s*1.0,0,cz-rz-1.0),(s*.35,0,L-8.2),(0,0,L-9.6)],.42,plastic(col,col,.36),radii=[1,1,.9,.7]))
        b=box('blade',1.0,.12,L-8.6,steel(),.02); b.location=(-s*.12,s*.07,0); obs.append(b)
    return group('scissors',obs)
def spraycan(col,cap,H=17.2,r=2.6,title='SPRAY PAINT',sub='ACRYLIC  MATT  400 ml',base='ecebe6',ink='1c1c1e'):
    """Generic aerosol can: tinplate body, printed label, rolled seams, ribbed cap with a recessed top."""
    body=lathe('can',[(0,0),(r-.25,0),(r-.05,.12),(r,.3),(r,.55),(r-.06,.62),(r-.06,H-4.78),(r-.02,H-4.74),(r+.03,H-4.68),(r+.05,H-4.58),(r+.03,H-4.48),(r-.03,H-4.44),(r-.10,H-4.46),(r-.16,H-4.5)],zinc(),128)
    lab=lathe('label',[(r-.045,.75),(r-.02,.78),(r-.02,H-4.88),(r-.045,H-4.85)],plastic('lb'+base,base,.22,.0006),128)
    band=lathe('band',[(r-.017,H-5.45),(r-.010,H-5.44),(r-.010,H-4.89),(r-.017,H-4.88)],plastic('bn'+col,col,.22,.0006),128)
    low=lathe('band2',[(r-.017,.8),(r-.010,.82),(r-.010,H-8.2),(r-.017,H-8.18)],plastic('bn'+col,col,.22,.0006),128)
    dome=lathe('dome',[(r-.14,H-4.52),(r-.3,H-4.35),(r-.5,H-3.95),(1.35,H-3.35),(1.35,H-3.2)],zinc(),96)
    R=r-.17; zb=H-4.42
    pr=[(R-.10,zb),(R-.01,zb),(R,zb+.05),(R,zb+.42),(R-.03,zb+.50)]+[(R-.035-.05*u,zb+.55+u*(H-.62-zb-.55)) for u in(0,.25,.5,.75,1)]
    R2=R-.085; k=.42; pr+=[(R2-k+k*math.cos(a),H-.5+k*math.sin(a)) for a in np.linspace(.15,math.pi/2,9)]
    pr+=[(R2-.62,H-.08),(R2-.68,H-.10),(R2-.72,H-.17),(R2-.80,H-.20),(0,H-.20)]
    c=lathe('ccap',pr,plastic('cap'+cap,cap,.36,.003,speck='dcdad4' if cap!='e8e6e0' else None),288,lambda t,z,q:q+(.013*math.cos(72*t) if zb+.6<z<H-.7 else 0))
    nub=lathe('cnub',[(.5,H-.21),(.5,H-.16),(.46,H-.14),(0,H-.14)],plastic('cap'+cap,cap,.36),48)
    m=plastic('ink'+ink,ink,.4)
    return group('can',[body,lab,band,low,dome,c,nub,wrap_text(title,.62,r,H-6.15,m,spacing=1.05),wrap_text(sub,.27,r,H-6.85,m,spacing=1.1)])
def gluebottle(H=15,r=2.05):
    gl=plastic('glue','f1efe8',.30); b=nodes(gl)[3]; b.inputs['Subsurface Weight'].default_value=.35; b.inputs['Subsurface Scale'].default_value=.4
    b=lathe('gl',[(0,0),(r-.2,0),(r-.06,.06),(r,.2),(r,H-6.0)]+[(.92+(r-.92)*math.cos(a)**.8,H-6.0+1.9*math.sin(a)) for a in np.linspace(.12,math.pi/2-.02,14)]+[(.90,H-3.7)],gl,96)
    l=lathe('gll',[(r+.004,1.2),(r+.012,1.22),(r+.012,H-6.6),(r+.004,H-6.58)],plastic('gluel','2b5fa8',.4),96)
    red=plastic('glc','c8261b',.28)
    n=lathe('gln',[(.94,H-3.86),(1.01,H-3.84),(1.03,H-3.78),(1.03,H-2.95),(1.0,H-2.86),(.90,H-2.80),(.66,H-2.74),(.60,H-2.6),(.40,H-1.35)],red,192,lambda t,z,q:q+(.03*max(-.4,math.cos(32*t)) if H-3.8<z<H-2.9 else 0))
    tip=lathe('glt',[(.44,H-1.42),(.50,H-1.40),(.51,H-1.32),(.45,H-.30),(.42,H-.12),(.34,H-.03),(.24,H),(0,H)],red,144,lambda t,z,q:q+(.02*math.cos(18*t) if H-1.3<z<H-.3 else 0))
    # dried glue that ran down from the nozzle
    dg=mat('dried',(.74,.68,.50),.22,Subsurface_Weight=.4,Subsurface_Scale=.1)
    d=tube('drip',[(.05,-.45,H-1.5),(.07,-.57,H-2.1),(.04,-.67,H-2.65),(.06,-.98,H-2.82),(.05,-1.07,H-3.1)],.07,dg,radii=[1.2,.8,1.1,.9,1.5])
    return group('glue',[b,l,n,tip,d])
def earbud_case(W=5.6,H=4.5,T=2.15):
    """Generic charging case lying on its back: full-round shell, lid seam, hinge and status light."""
    rr=T/2; a=W/2-rr; prof=[]; e=.95
    for x in np.linspace(0,math.pi/2,16): prof.append((rr*(1-math.sin(x)**.9),e*(1-math.cos(x))))
    zs=H*.66; prof+=[(0,zs-.035),(.012,zs-.02),(.045,zs-.012),(.045,zs+.012),(.012,zs+.02),(0,zs+.035)]
    prof+=[(d,H-z) for d,z in reversed(prof[:16])]
    v=[];f=[];S=128
    for d,z in prof:
        for i in range(S):
            t=2*math.pi*i/S; ct,st=math.cos(t),math.sin(t); q=max(rr-d,1e-3)
            cx=(a-.75*(d/rr)**1.6)*math.tanh(2.6*ct)/math.tanh(2.6); v.append((cx+q*ct,q*st,z))
    for j in range(len(prof)-1):
        for i in range(S): k=(i+1)%S; f.append((j*S+i,j*S+k,(j+1)*S+k,(j+1)*S+i))
    f+=[tuple(range(S-1,-1,-1)),tuple((len(prof)-1)*S+i for i in range(S))]
    m=plastic('budc','f4f3f0',.15,.0003,drift=.12); o=add('buds',v,f,m,75)
    led=lathe('budled',[(.055,0),(.05,.012),(0,.014)],mat('led',(.05,.5,.12),.3,Emission_Strength=.6,Emission_Color=(.1,.9,.25,1)),24)
    led.matrix_world=Matrix.Translation((0,rr-.002,H*.44))@Matrix.Rotation(-math.pi/2,4,'X')
    return group('budcase',[o,led])
def hexkey(af,L,S):
    m=metal('hexk',(.10,.10,.105),.32); r=af/2/math.cos(math.pi/6); path=[(0,0,z) for z in np.linspace(0,L-.5*2*af-.3,3)]
    R0=af*1.4; path+=[(R0-R0*math.cos(a),0,L-R0+R0*math.sin(a)) for a in np.linspace(0,math.pi/2,10)]; path+=[(S,0,L)]
    v=[];f=[];n=6
    for i,p in enumerate(path):
        p=Vector(p); d=(Vector(path[min(i+1,len(path)-1)])-Vector(path[max(i-1,0)])).normalized(); u=Vector((0,1,0)); w=d.cross(u)
        for j in range(n): a=math.pi/3*j; v.append(p+u*r*math.cos(a)+w*r*math.sin(a))
    for i in range(len(path)-1):
        for j in range(n): k=(j+1)%n; f.append((i*n+j,i*n+k,(i+1)*n+k,(i+1)*n+j))
    f+= [tuple(range(n)),tuple((len(path)-1)*n+j for j in range(n))]
    return bevel(add('hexkey',v,f,m,20),.01)
def ruler(L=20,W=2.5):
    o=[box('ruler',W,.1,L,metal('rul',(.62,.62,.63),.34,.07),.02)]; k=mat('ink',(.01,.01,.01),.5)
    v=[];f=[]
    for i in range(1,int(L*10)-2):
        ln=.75 if i%10==0 else .55 if i%5==0 else .35; z=i/10; n=len(v)
        v+=[(-W/2,-.0515,z-.008),(-W/2+ln,-.0515,z-.008),(-W/2+ln,-.0515,z+.008),(-W/2,-.0515,z+.008)]; f.append((n,n+1,n+2,n+3))
    o.append(add('ticks',v,f,k,0))
    for c in range(1,int(L)):
        t=bpy.data.curves.new('n','FONT'); t.body=str(c); t.size=.42; t.align_x='CENTER'; t.materials.append(k); q=bpy.data.objects.new('n',t); C.scene.collection.objects.link(q)
        q.matrix_world=Matrix.Translation((-W/2+1.1,-.052,c-.13))@Matrix.Rotation(math.pi/2,4,'X'); o.append(q)
    return group('ruler',o)
def screw(L=2.2,r=.17):
    p=.13; prof=[(0,0)]+[(r*min(1,z/.45),z) for z in np.arange(.02,L-.2,.026)]+[(r*.85,L-.2),(r*2.05,L-.03),(r*2.05,L),(r*1.0,L)]+[(r*.8,L-.12),(0,L-.14)]
    th=lambda t,z,q:q*(.80+.24*(1-abs(((z/p-t/(2*math.pi))%1)*2-1))) if .02<z<L*.86 else (q*(1-.35*abs(math.cos(2*t))**.5) if z>L-.15 and q<r*.95 else q)
    return lathe('screw',prof,zinc(),20,th,30)
def nut(af=1.0,h=.5,hole=.31):
    hx=lambda t,z,q:q/math.cos((t%(math.pi/3))-math.pi/6)*math.cos(math.pi/6) if q>hole+.1 else q
    R0=af/2/math.cos(math.pi/6); return lathe('nut',[(hole,.04),(hole+.05,0),(R0*.93,0),(R0,.05),(R0,h-.05),(R0*.93,h),(hole+.05,h),(hole,h-.04),(hole,.04)],zinc(),48,hx,25)
def bolt(L=2.0,r=.25,af=.85):
    p=.1; R0=af/2/math.cos(math.pi/6); hx=lambda t,z,q:(q/math.cos((t%(math.pi/3))-math.pi/6)*math.cos(math.pi/6) if q>r*1.2 else q*(.88+.14*(1-abs(((z/p-t/(2*math.pi))%1)*2-1))) if z>.4 else q)
    return lathe('bolt',[(0,0),(R0*.92,0),(R0,.05),(R0,.33),(r*1.1,.35)]+[(r,z) for z in np.arange(.42,L,.022)]+[(r*.7,L),(0,L)],zinc(),24,hx,28)
def tape(ro,ri,w,col,core='b08a5a',rough=.45):
    m=plastic('t'+col,col,rough); t,N,L,b=nodes(m)
    if len(N)<4:   # wound layers on the sides
        tc=N.new('ShaderNodeTexCoord').outputs['Object']; ln=N.new('ShaderNodeVectorMath'); ln.operation='LENGTH'
        s=N.new('ShaderNodeSeparateXYZ'); L.new(tc,s.inputs[0]); c=N.new('ShaderNodeCombineXYZ'); L.new(s.outputs[0],c.inputs[0]); L.new(s.outputs[1],c.inputs[1]); L.new(c.outputs[0],ln.inputs[0])
        L.new(bump(N,L,noise(N,L,ln.outputs['Value'],45,2),.01,.5),b.inputs['Normal'])
    a=lathe('tape',[(ri+.12,0),(ro-.03,0),(ro,.03),(ro,w-.03),(ro-.03,w),(ri+.12,w),(ri+.12,0)],m,128)
    k=lathe('core',[(ri,.02),(ri+.12,.01),(ri+.12,w-.01),(ri,w-.02),(ri,.02)],plastic('c'+core,core,.8,.012),96)
    v=[];f=[];n=28   # loose end, lifting slightly
    for i in range(n+1):
        u=i/n; t=-1.95+.55*u; q=ro+.006+.10*u**4; j=.03*math.sin(9*u) if i==n else 0
        for z in(.03,w*.33,w*.66,w-.03): v.append((q*math.cos(t+(R.uniform(-.006,.006) if i==n else 0)),q*math.sin(t),z))
    for i in range(n):
        for j in range(3): f.append((i*4+j,(i+1)*4+j,(i+1)*4+j+1,i*4+j+1))
    e=add('tapeend',v,f,m,60); sm=e.modifiers.new('s','SOLIDIFY'); sm.thickness=.014
    return group('tape',[a,k,e])
def filters(r=4.75,n=85,t=.036):
    m=mat('paper',(.80,.79,.75),.85,Subsurface_Weight=.2,Subsurface_Scale=.05); v=[];f=[];S=96
    t_,N,L,b=nodes(m)
    if len(N)<4:
        tc=N.new('ShaderNodeTexCoord').outputs['Object']; L.new(bump(N,L,noise(N,L,tc,26,5,.7),.012,.6,bump(N,L,noise(N,L,tc,1.3,3),.05,.35)),b.inputs['Normal'])
    for i in range(n):
        ox,oy,ph=R.gauss(0,.035),R.gauss(0,.035),R.uniform(0,6.28); b=len(v); amp=R.uniform(.0,.02)*(i/n)
        for q,z in((0,0),(.97,0),(1,.4),(.97,.8),(0,.8)):
            for s in range(S):
                a=2*math.pi*s/S; w=amp*math.sin(2*a+ph)*q; v.append((ox+r*q*math.cos(a),oy+r*q*math.sin(a),i*t+z*t+w))
        for j in range(4):
            for s in range(S): k=(s+1)%S; f.append((b+j*S+s,b+j*S+k,b+(j+1)*S+k,b+(j+1)*S+s))
    return add('filters',v,f,m,60)
def coin(r,h,m,mark='1'):
    o=lathe('coin',[(0,.02),(r-.14,.02),(r-.10,0),(r-.02,0),(r,.02),(r,h-.02),(r-.02,h),(r-.10,h),(r-.14,h-.03),(0,h-.03)],m,192,lambda t,z,q:q+(.008*math.cos(60*t) if q>r-.01 else 0))
    dots=[]
    for i in range(12):
        a=2*math.pi*i/12; d=lathe('cdot',[(.045,h-.035),(.035,h-.012),(0,h-.008)],m,10); d.location=(r*.78*math.cos(a),r*.78*math.sin(a),0); dots.append(d)
    return group('coing',[o,flat_text(mark,r*1.0,h-.03,m,0,.018)]+dots)
def key(col=None):
    m=metal('brass',(.58,.42,.18),.28) if col else metal('nickel',(.56,.55,.52),.25)
    cu=bpy.data.curves.new('key','CURVE'); cu.dimensions='2D'; cu.fill_mode='BOTH'; cu.extrude=.09; cu.bevel_depth=.015
    out=[(1.15*math.cos(a),1.15*math.sin(a)) for a in np.linspace(math.radians(24),math.radians(336),40)]
    cuts=[(1.3,-.42)]; x=1.9
    for d in(.12,.3,.2,.34,.16,.26): cuts+=[(x,-.42+d),(x+.18,-.42+d),(x+.36,-.40)]; x+=.46
    out+=cuts+[(4.75,-.1),(4.75,.12),(4.5,.42),(1.3,.42)]
    for P in(out,[(-.55+.28*math.cos(a),.28*math.sin(a)) for a in np.linspace(0,2*math.pi,24,endpoint=False)]):
        s=cu.splines.new('POLY'); s.points.add(len(P)-1); s.use_cyclic_u=True
        for i,p in enumerate(P): s.points[i].co=(*p,0,1)
    o=bpy.data.objects.new('key',cu); C.scene.collection.objects.link(o); cu.materials.append(m); return o
def ring(r=1.35): return tube('kr',[(r*math.cos(a),r*math.sin(a),0) for a in np.linspace(0,2*math.pi,12,endpoint=False)],.07,metal('nickel',(.56,.55,.52),.25),cyc=True)
def pile(binobj,makers,n,cx,cy,rx,ry,z,seed=1,frames=110):
    """Drop n small parts into a bin with rigid body physics and bake the result."""
    rr=random.Random(seed); s=C.scene; s.gravity=(0,0,-981)
    if not s.rigidbody_world: bpy.ops.rigidbody.world_add()
    w=s.rigidbody_world; w.substeps_per_frame=60; w.solver_iterations=40; w.point_cache.frame_end=frames; s.frame_end=frames
    protos=[mk() for mk in makers]; obs=[]
    def rb(o,t,shape,mass=.004):
        bpy.ops.object.select_all(action='DESELECT'); o.select_set(True); C.view_layer.objects.active=o; bpy.ops.rigidbody.object_add(type=t)
        o.rigid_body.collision_shape=shape; o.rigid_body.friction=.55; o.rigid_body.restitution=.05; o.rigid_body.use_margin=True; o.rigid_body.collision_margin=.004
        if t=='ACTIVE': o.rigid_body.mass=mass; o.rigid_body.linear_damping=.2; o.rigid_body.angular_damping=.4
    C.view_layer.update(); rb(binobj,'PASSIVE','MESH')
    for i in range(n):
        p=rr.choice(protos); o=p.copy(); s.collection.objects.link(o)
        a=[rr.uniform(0,6.28) for _ in range(3)]; o.location=(cx+rr.uniform(-rx,rx),cy+rr.uniform(-ry,ry),z+.55*i); o.rotation_euler=a; rb(o,'ACTIVE','CONVEX_HULL'); obs.append(o)
    for p in protos: p.hide_render=True; p.location=(0,500,0)
    for f in range(1,frames+1): s.frame_set(f)
    dg=C.evaluated_depsgraph_get(); mats=[o.evaluated_get(dg).matrix_world.copy() for o in obs]
    bpy.ops.object.select_all(action='DESELECT')
    for o in obs+[binobj]: o.select_set(True)
    C.view_layer.objects.active=binobj; keep=binobj.matrix_world.copy(); bpy.ops.rigidbody.objects_remove(); bpy.ops.rigidbody.world_remove(); s.frame_set(1); binobj.matrix_world=keep
    for o,m in zip(obs,mats): o.matrix_world=m
    return obs
