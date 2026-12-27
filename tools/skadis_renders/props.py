from lib import *
R=random.Random(4)
plastic=lambda n,h,r=.3:mat('p_'+n,srgb(h),r,IOR=1.5)
steel=lambda:mat('steel',(.55,.55,.56),.24,1)
zinc=lambda:mat('zinc',(.60,.58,.54),.30,1)
def pen(col,L=14.2,cap='1b1b1d'):
    a=lathe('pen',[(0,0),(.05,0),(.09,.25),(.33,1.2),(.36,1.6),(.36,L-3.2)],plastic(col,col,.28),24)
    b=lathe('pencap',[(.37,L-3.2),(.40,L-3.15),(.40,L-1.2),(.37,L-1.1),(.27,L-1.05),(.25,L-.1),(.2,L),(0,L)],plastic(cap,cap,.22),24)
    c=box('clip',.16,.09,3.1,plastic(cap,cap,.22),.03); c.location=(0,.45,L-3.9)
    return group('pen',[a,b,c])
def marker(col,L=13.6):
    a=lathe('mbody',[(0,0),(.55,0),(.62,.08),(.62,L-5.2)],plastic('mk','e9e7e1',.35),32)
    r=lathe('mring',[(.625,L-5.6),(.64,L-5.58),(.64,L-5.22),(.625,L-5.2)],plastic(col,col,.3),32)
    b=lathe('mcap',[(.64,L-5.2),(.69,L-5.12),(.66,L-.25),(.6,L-.05),(.5,L),(0,L)],plastic(col,col,.27),32,
            lambda t,z,q:q+(.018*math.cos(16*t) if L-4.8<z<L-.6 or q>.65 else 0))
    return group('marker',[a,r,b])
def pencil(col,L=16.5):
    hexr=lambda t,z,q:q/math.cos((t%(math.pi/3))-math.pi/6)*math.cos(math.pi/6)
    a=lathe('pc',[(.37,0),(.37,L-1.9)],plastic(col,col,.25),48,hexr,25)
    w=lathe('pw',[(.36,L-1.9),(.12,L-.55)],mat('pinewood',srgb('d9b283'),.7),32)
    g=lathe('pg',[(.12,L-.55),(.02,L),(0,L)],mat('lead',(.03,.03,.035),.35),24)
    return group('pencil',[a,w,g])
def screwdriver(col,L=17,hl=8.5,r=1.25,sr=.26,accent='17181a'):
    z0=L-hl; lob=lambda t,z,q:q*(1-.075*(1-abs(math.cos(3*t)))*(1 if z0+1.6<z<L-.8 else .15))
    pr=[(.0,z0),(sr+.12,z0),(.55,z0+.05),(.72,z0+.35),(.66,z0+.9),(.62,z0+1.3),(.8,z0+1.8)]
    pr+=[(r*(.78+.22*math.sin(math.pi*(.18+.62*u))),z0+1.9+u*(hl-3.0)) for u in [i/14 for i in range(15)]]
    pr+=[(r*.86,L-.75),(r*.74,L-.32),(r*.5,L-.06),(0,L)]
    h=lathe('sdh',pr,plastic(col,col,.33),96,lob)
    e=lathe('sde',[(r*.80,L-.62),(r*.72,L-.27),(r*.48,L-.03),(0,L+.02)],plastic(accent,accent,.4),64)
    s=lathe('sds',[(0,0),(sr*.6,0),(sr,.5),(sr,z0+.1)],steel(),24)
    return group('sd',[h,e,s])
def pliers(col,L=17.5,spread=2.3):
    """Handles up; the jaws end in the bin."""
    obs=[]
    for s in(-1,1):
        pts=[(s*.35,0,4.5),(s*.75,0,6.2),(s*spread*.62,0,8.6),(s*spread*.74,0,11.6),(s*spread*.68,0,14.5),(s*spread*.80,0,L-.6),(s*spread*.88,0,L)]
        o=tube('grip',pts,.52,plastic(col,col,.42),radii=[.62,.8,1.0,1.08,1.0,.98,.7]); o.scale=(1,.8,1); obs.append(o)
        obs.append(tube('shank',[(s*-.3,0,2.4),(s*.05,0,3.6),(s*.4,0,4.8),(s*.8,0,6.4)],.42,steel(),radii=[1.2,1.2,.95,.8]))
    obs.append(lathe('jaw',[(0,0),(.35,0),(.75,2.2),(.95,3.2),(.6,4.1),(0,4.3)],steel(),24)); obs[-1].scale=(1,.55,1)
    return group('pliers',obs)
def scissors(col='c5281c',L=16.5):
    obs=[]
    for s,(rx,rz) in((-1,(1.5,2.9)),(1,(1.4,2.1))):
        cx,cz=s*1.75,L-rz-.2
        ring=[(cx+rx*math.cos(a)*(1+.10*s*math.sin(a)),0,cz+rz*math.sin(a)) for a in[2*math.pi*i/14 for i in range(14)]]
        o=tube('loop',ring,.50,plastic(col,col,.36),cyc=True); o.scale=(1,.9,1); obs.append(o)
        obs.append(tube('arm',[(cx*.95,0,cz-rz*.95),(s*1.0,0,cz-rz-1.0),(s*.35,0,L-8.2),(0,0,L-9.6)],.42,plastic(col,col,.36),radii=[1,1,.9,.7]))
        b=box('blade',1.0,.12,L-8.6,steel(),.02); b.location=(-s*.12,s*.07,0); obs.append(b)
    return group('scissors',obs)
def spraycan(col,cap,H=17.2,r=2.6):
    body=lathe('can',[(0,0),(r-.25,0),(r-.05,.12),(r,.3),(r,.55),(r-.06,.62),(r-.06,H-4.7),(r,H-4.62),(r,H-4.4)],zinc(),96)
    lab=lathe('label',[(r-.045,.75),(r-.02,.78),(r-.02,H-4.85),(r-.045,H-4.82)],plastic(col,col,.24),96)
    band=lathe('band',[(r-.017,3.2),(r-.012,3.22),(r-.012,6.6),(r-.017,6.62)],plastic('wh','ece9e2',.3),96)
    dome=lathe('dome',[(r,H-4.4),(r-.1,H-4.25),(r-.5,H-3.75),(1.35,H-3.35),(1.35,H-3.2)],zinc(),96)
    c=lathe('ccap',[(r-.28,H-4.25),(r-.22,H-4.2),(r-.28,H-.5),(r-.42,H-.12),(r-.7,H),(0,H)],plastic(cap,cap,.3),96)
    return group('can',[body,lab,band,dome,c])
def gluebottle(H=15,r=2.05):
    b=lathe('gl',[(0,0),(r-.2,0),(r,.2),(r,H-5.6),(r*.86,H-4.6),(.95,H-3.9),(.85,H-3.6)],plastic('glue','f1efe8',.34),64)
    l=lathe('gll',[(r+.004,1.2),(r+.012,1.22),(r+.012,H-6.6),(r+.004,H-6.58)],plastic('gluel','2b5fa8',.4),64)
    n=lathe('gln',[(.98,H-3.75),(1.02,H-3.7),(1.02,H-2.8),(.8,H-2.6),(.42,H-1.0),(.34,H-.05),(.28,H),(0,H)],plastic('glc','c8261b',.3),48,lambda t,z,q:q+(.025*math.cos(24*t) if q>1 else 0))
    return group('glue',[b,l,n])
def hexkey(af,L,S):
    m=mat('hexk',(.10,.10,.105),.32,1); r=af/2/math.cos(math.pi/6); path=[(0,0,z) for z in np.linspace(0,L-.5*2*af-.3,3)]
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
    o=[box('ruler',W,.1,L,mat('rul',(.62,.62,.63),.30,1),.02)]; k=mat('ink',(.01,.01,.01),.5)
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
    k=lathe('core',[(ri,.02),(ri+.12,.01),(ri+.12,w-.01),(ri,w-.02),(ri,.02)],mat('c'+core,srgb(core),.8),96)
    return group('tape',[a,k])
def filters(r=4.75,n=85,t=.036):
    m=mat('paper',(.80,.79,.75),.85,Subsurface_Weight=.2,Subsurface_Scale=.05); v=[];f=[];S=96
    for i in range(n):
        ox,oy,ph=R.gauss(0,.035),R.gauss(0,.035),R.uniform(0,6.28); b=len(v); amp=R.uniform(.0,.02)*(i/n)
        for q,z in((0,0),(.97,0),(1,.4),(.97,.8),(0,.8)):
            for s in range(S):
                a=2*math.pi*s/S; w=amp*math.sin(2*a+ph)*q; v.append((ox+r*q*math.cos(a),oy+r*q*math.sin(a),i*t+z*t+w))
        for j in range(4):
            for s in range(S): k=(s+1)%S; f.append((b+j*S+s,b+j*S+k,b+(j+1)*S+k,b+(j+1)*S+s))
    return add('filters',v,f,m,60)
def coin(r,h,m): return lathe('coin',[(0,.02),(r-.14,.02),(r-.10,0),(r-.02,0),(r,.02),(r,h-.02),(r-.02,h),(r-.10,h),(r-.14,h-.02),(0,h-.02)],m,96,lambda t,z,q:q+(.008*math.cos(60*t) if q>r-.01 else 0))
def key(col=None):
    m=mat('brass',(.58,.42,.18),.28,1) if col else mat('nickel',(.56,.55,.52),.25,1)
    cu=bpy.data.curves.new('key','CURVE'); cu.dimensions='2D'; cu.fill_mode='BOTH'; cu.extrude=.09; cu.bevel_depth=.015
    out=[(1.15*math.cos(a),1.15*math.sin(a)) for a in np.linspace(math.radians(24),math.radians(336),40)]
    cuts=[(1.3,-.42)]; x=1.9
    for d in(.12,.3,.2,.34,.16,.26): cuts+=[(x,-.42+d),(x+.18,-.42+d),(x+.36,-.40)]; x+=.46
    out+=cuts+[(4.75,-.1),(4.75,.12),(4.5,.42),(1.3,.42)]
    for P in(out,[(-.55+.28*math.cos(a),.28*math.sin(a)) for a in np.linspace(0,2*math.pi,24,endpoint=False)]):
        s=cu.splines.new('POLY'); s.points.add(len(P)-1); s.use_cyclic_u=True
        for i,p in enumerate(P): s.points[i].co=(*p,0,1)
    o=bpy.data.objects.new('key',cu); C.scene.collection.objects.link(o); cu.materials.append(m); return o
def ring(r=1.35): return tube('kr',[(r*math.cos(a),r*math.sin(a),0) for a in np.linspace(0,2*math.pi,12,endpoint=False)],.07,mat('nickel',(.56,.55,.52),.25,1),cyc=True)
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
