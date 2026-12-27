"""More bin contents, so that the listings do not all show the same things. No brand names. Units: cm."""
from systems import *
def rod(r): return lambda t,z,q:q
def flat(name,P,h,m,holes=(),bv=.03):
    """Flat outline in the x-z plane with thickness h."""
    cu=bpy.data.curves.new(name,'CURVE'); cu.dimensions='2D'; cu.fill_mode='BOTH'; cu.extrude=h/2-bv; cu.bevel_depth=bv; cu.bevel_resolution=2; cu.offset=-bv
    for Q in(P,)+tuple(holes):
        s=cu.splines.new('POLY'); s.points.add(len(Q)-1); s.use_cyclic_u=True
        for i,p in enumerate(Q): s.points[i].co=(*p,0,1)
    t=bpy.data.objects.new(name,cu); C.scene.collection.objects.link(t); C.view_layer.update()
    me=bpy.data.meshes.new_from_object(t.evaluated_get(C.evaluated_depsgraph_get())); bpy.data.objects.remove(t); me.transform(Matrix.Rotation(math.pi/2,4,'X')); me.materials.clear(); me.materials.append(m)
    o=bpy.data.objects.new(name,me); C.scene.collection.objects.link(o); shade(o,35); return o
def wood(h='d2a56c',rough=.45):
    m=mat('wood'+h,srgb(h),rough); t,N,L,b=nodes(m)
    if len(N)<4:
        s=N.new('ShaderNodeVectorMath'); s.operation='MULTIPLY'; s.inputs[1].default_value=(7,7,.5); L.new(N.new('ShaderNodeTexCoord').outputs['Object'],s.inputs[0]); g=noise(N,L,s.outputs[0],1.6,5,.65); c=srgb(h)
        L.new(ramp(N,L,g,.32,.68,tuple(x*.62 for x in c),tuple(min(1,x*1.12) for x in c)),b.inputs['Base Color']); L.new(bump(N,L,g,.006,.4),b.inputs['Normal'])
    return m
def bristle(h):
    m=mat('br'+h,srgb(h),.65); t,N,L,b=nodes(m)
    if len(N)<4:
        s=N.new('ShaderNodeVectorMath'); s.operation='MULTIPLY'; s.inputs[1].default_value=(30,30,.9); L.new(N.new('ShaderNodeTexCoord').outputs['Object'],s.inputs[0]); g=noise(N,L,s.outputs[0],1.2,3,.6); c=srgb(h)
        L.new(ramp(N,L,g,.35,.65,tuple(x*.45 for x in c),tuple(min(1,x*1.15) for x in c)),b.inputs['Base Color']); L.new(bump(N,L,g,.05,1),b.inputs['Normal'])
    return m
def rrect(w,d,r,n=6): return [(sx*(w/2-r)+r*math.cos(a),sy*(d/2-r)+r*math.sin(a)) for sx,sy,q in((1,1,0),(-1,1,1),(-1,-1,2),(1,-1,3)) for a in np.linspace(q*math.pi/2,(q+1)*math.pi/2,n)]
def stack(name,rings,m,smooth=35):
    """Solid through outlines [(z,[(x,y)..])] with equal point counts."""
    n=len(rings[0][1]); v=[(x,y,z) for z,r in rings for x,y in r]; f=[tuple(range(n))[::-1],tuple(range((len(rings)-1)*n,len(rings)*n))]
    for j in range(len(rings)-1): f+=[(j*n+i,j*n+(i+1)%n,(j+1)*n+(i+1)%n,(j+1)*n+i) for i in range(n)]
    return add(name,v,f,m,smooth)
def paintbrush(col='b3231b',w=3.0,L=15.5,hair='2a211b'):
    """Flat paint brush, bristles up."""
    zf=L-6.2; p=lambda z,a,b:(z,rrect(a,b,min(a,b)*.42)); h=[p(0,.7,.55),p(.15,1.0,.75),p(1.2,1.25,.85),p(3.2,1.05,.8),p(5.2,1.15,.85),p(zf-1.4,w*.72,1.0),p(zf-.5,w*.93,1.05),p(zf,w*.95,1.05)]
    a=stack('bh',h,plastic(col,col,.25) if len(col)==6 and col!='d2a56c' else wood(),50)
    q=stack('bf',[p(zf-.15,w,1.12),p(zf+1.9,w,1.12)],steel()); g=stack('bb',[p(zf+1.8,w*.96,1.0),p(zf+4.2,w*1.04,1.06),p(zf+5.6,w*1.0,.62),p(L,w*.96,.28)],bristle(hair),60)
    r=[stack('bl',[p(zf+z,w+.05,1.17),p(zf+z+.12,w+.05,1.17)],steel()) for z in(.35,1.35)]
    return group('paintbrush',[a,q,g]+r)
def artbrush(col='1f3f94',L=17,r=.3,hair='7a4a22'):
    a=lathe('ab',[(0,0),(.10,.05),(.15,1),(r,L-7),(r*1.05,L-5.6),(r*.8,L-4.2)],plastic(col,col,.2),32); q=lathe('af',[(r*.86,L-4.4),(r*.9,L-4.3),(r*.9,L-3.4),(r*.95,L-3.3),(r*.9,L-3.2),(r*.8,L-1.9)],metal('ferr',(.62,.55,.38),.25),32)
    return group('artbrush',[a,q,lathe('ah',[(r*.75,L-2),(r*1.05,L-1.4),(r*.85,L-.7),(r*.3,L-.12),(0,L)],bristle(hair),32)])
def wrench(af=1.3,L=15,mark=None):
    """Combination spanner: open end up, ring end down."""
    R=af*.98; w=af*.36; zt=L-R*.9; a0=math.radians(75); P=[(-w,R*1.0),(-w*.85,zt-R*.9)]
    P+=[(R*math.cos(a),zt+R*math.sin(a)) for a in np.linspace(math.radians(236),math.radians(112),14)]+[(-af/2,zt+R*.8),(-af/2,zt-.05*af),(-af*.28,zt-.32*af),(af*.28,zt-.32*af),(af/2,zt-.05*af),(af/2,zt+R*.8)]
    P+=[(R*math.cos(a),zt+R*math.sin(a)) for a in np.linspace(math.radians(68),math.radians(-56),14)]+[(w*.85,zt-R*.9),(w,R*1.0)]
    P+=[(R*.82*math.cos(a),R*.82+R*.82*math.sin(a)) for a in np.linspace(math.radians(50),math.radians(-230),30)]
    return flat('wrench',P,af*.42,metal('cv',(.60,.60,.61),.24,.1),[[(af*.5*math.cos(a),R*.82+af*.5*math.sin(a)) for a in np.linspace(0,2*math.pi,12,endpoint=False)]],.05)
def battery(col='c98a1e',H=5.05,r=.72):
    a=lathe('ba',[(0,0),(r-.06,0),(r,.05),(r,H-1.35),(r-.004,H-1.34)],plastic(col,col,.25,.0005),64); b=lathe('bb2',[(r-.004,H-1.35),(r,H-1.33),(r,H-.23),(r-.07,H-.15),(r-.12,H-.15)],plastic('1c1c1e','1c1c1e',.25,.0005),64)
    t=lathe('bt',[(r-.1,H-.17),(.3,H-.17),(.27,H-.15),(.27,H-.02),(.24,H),(0,H)],steel(),32); return group('battery',[a,b,t,wrap_text('AA  1.5V',.42,r,1.6,plastic('wht','dddcd6',.5))])
def battery1(col='c98a1e',H=5.05,r=.72):
    """Single mesh for piles."""
    o=lathe('bat1',[(0,0),(r-.06,0),(r,.05),(r,H-1.35),(r,H-1.33),(r,H-.23),(r-.07,H-.15),(.28,H-.15),(.27,H-.02),(.24,H),(0,H)],plastic(col,col,.25,.0005),40); me=o.data
    me.materials.append(plastic('1c1c1e','1c1c1e',.25,.0005)); me.materials.append(steel())
    for p in me.polygons: z=p.center.z; p.material_index=2 if z>H-.18 or z<.01 else (1 if z>H-1.34 else 0)
    return o
def wallplug(col='c5281c',L=3.0,r=.3): return lathe('wp',[(0,0),(r*.55,0),(r*.8,.12)]+[(r*(.86+.16*((i%3)/2)),.2+i*(L-.6)/18) for i in range(19)]+[(r*1.02,L-.3),(r*1.05,L-.1),(r*1.32,L-.06),(r*1.32,L),(r*.55,L),(r*.5,L-.9),(0,L-.95)],plastic(col,col,.45),24,lambda t,z,q:q*(1-.10*(abs(math.sin(t))<.25)*(z<L-.3)),40)
def marble(h,r=.62):
    m=mat('gl'+h,srgb(h),.04,Transmission_Weight=.35,Coat_Weight=1.0); t,N,L,b=nodes(m)
    if len(N)<4: g=noise(N,L,N.new('ShaderNodeTexCoord').outputs['Object'],1.3,2,.6); c=srgb(h); L.new(ramp(N,L,g,.46,.56,tuple(x*.7 for x in c),(.8,.8,.76)),b.inputs['Base Color'])
    return lathe('marble',[(0,-r)]+[(r*math.cos(a),r*math.sin(a)) for a in np.linspace(-1.45,1.45,19)]+[(0,r)],m,40)
def dropper(col='5a2c10',cap='1b1b1d',title='OIL',H=9.5,r=1.6,lab='ece7da'):
    """Glass bottle with a dropper cap and paper label."""
    b=lathe('db',[(0,0),(r-.12,0),(r,.12),(r,H-4.6),(r-.12,H-4.15),(r-.55,H-3.75),(.72,H-3.6),(.72,H-3.2)],mat('gb'+col,srgb(col),.06,Transmission_Weight=.25,Coat_Weight=1.0),64)
    l=lathe('dl',[(r-.005,.7),(r+.012,.72),(r+.012,H-5.1),(r-.005,H-5.08)],plastic('lb'+lab,lab,.55,.0006),64); c=lathe('dc',[(.74,H-3.5),(.92,H-3.5),(.94,H-3.45),(.94,H-2.2),(.88,H-2.1),(.5,H-2.08)],plastic(cap,cap,.35),96,lambda t,z,q:q+(.018*math.cos(32*t) if H-3.44<z<H-2.2 and q>.9 else 0))
    u=lathe('du',[(.5,H-2.1),(.52,H-1.2),(.46,H-.35),(.3,H-.05),(0,H)],plastic('rub','2b2b2e',.6),32); return group('dropper',[b,l,c,u,wrap_text(title,.55,r+.015,(H-4.4)*.62,plastic('ink1c1c1e','1c1c1e',.4),spacing=1.05),wrap_text('50 ml',.3,r+.015,(H-4.4)*.38,plastic('ink1c1c1e','1c1c1e',.4))])
def spool(col='1a7a45',H=5.2,r=1.35):
    """Sewing thread on a plastic spool."""
    m=mat('thr'+col,srgb(col),.6,Sheen_Weight=.4); t,N,L,b=nodes(m)
    if len(N)<4: w=N.new('ShaderNodeTexWave'); w.bands_direction='Z'; w.inputs['Scale'].default_value=7; w.inputs['Distortion'].default_value=.6; L.new(N.new('ShaderNodeTexCoord').outputs['Object'],w.inputs['Vector']); L.new(bump(N,L,w.outputs['Fac'],.02,.8),b.inputs['Normal'])
    c=plastic('sp','e7e3d8',.4); return group('spool',[lathe('st',[(r*.5,.42),(r*.86,.45),(r*.93,.9),(r*.93,H-.9),(r*.86,H-.45),(r*.5,H-.42)],m,96)]+[lathe('sf',[(.35,z),(r,z),(r+.03,z+.05),(r+.03,z+.36),(r,z+.41),(.42,z+.41),(.35,z+.36),(.35,z)],c,64) for z in(0,H-.41)]+[lathe('sc',[(.35,.1),(.6,.1),(.6,H-.1),(.35,H-.1),(.35,.1)],c,32)])
def gluestick(col='1d5fae',H=10.5,r=1.25):
    return group('gluestick',[lathe('gs',[(0,0),(r-.05,0),(r,.05),(r,1.1),(r-.08,1.15),(r-.08,H-3.3)],plastic('mk','e9e7e1',.35),64),lathe('gl',[(r-.082,1.4),(r-.068,1.42),(r-.068,H-3.6),(r-.082,H-3.58)],plastic('lb'+col,col,.3,.0006),64),wrap_text('GLUE',.75,r-.066,4.0,plastic('wht','dddcd6',.5)),
        lathe('gc',[(r-.04,H-3.3),(r,H-3.28),(r,H-.2),(r-.08,H-.05),(r-.2,H),(0,H)],plastic(col,col,.3),128,lambda t,z,q:q+(.012*math.cos(48*t) if H-3.2<z<H-.4 else 0))])
def torch(col='1b1b1d',H=14.5,acc='c5281c'):
    """Pocket torch, lens up."""
    k=lambda t,z,q:q*(1+(.012*math.cos(30*t) if 1.6<z<H-5.4 and abs(((z*1.6)%1)-.5)<.36 else 0)); g=mat('lens',(.75,.78,.8),.03,Transmission_Weight=.6,Coat_Weight=1.0)
    return group('torch',[lathe('to',[(0,0),(1.2,0),(1.35,.12),(1.35,1.3),(1.2,1.45),(1.25,1.6),(1.25,H-5.3),(1.2,H-5.1),(1.25,H-4.2),(1.75,H-3.2),(1.8,H-3.0),(1.8,H-.15),(1.72,H),(1.55,H),(1.5,H-.25)],mat('anod'+col,srgb(col),.35,.6),192,k),lathe('tr',[(1.81,H-2.4),(1.84,H-2.35),(1.84,H-1.9),(1.81,H-1.85)],plastic(acc,acc,.3),96),lathe('tl',[(1.52,H-.2),(0,H-.2)],g,64),lathe('tm',[(1.5,H-.25),(.4,H-1.6),(0,H-1.6)],steel(),64)])
def cable(col='e9e7e1',R=3.6,turns=9,r=.27,seed=1):
    """Coiled lead held by a strap, with a plain barrel plug on top."""
    q=random.Random(seed); P=[]; k=16; lay=3
    for i in range(turns*k+1):
        u=i/k; j=int(u)%lay; l=int(u)//lay; f=u%1; s=max(0,(f-.75)/.25); s=s*s*(3-2*s); nj=(int(u)+1)%lay; nl=(int(u)+1)//lay
        rr=R-(j*(1-s)+nj*s)*(2.12*r); z=r+(l*(1-s)+nl*s)*2.12*r; a=2*math.pi*u; P.append((rr*math.cos(a),rr*math.sin(a),z))
    a=P[-1]; P+=[(a[0]-.5,a[1]+1.0,a[2]+.35),(a[0]-1.7,a[1]+1.9,a[2]+.45),(a[0]-2.9,a[1]+1.6,a[2]+.42)]; m=plastic(col,col,.4)
    c=tube('cable',P,r,m,res=8); d=(Vector(P[-1])-Vector(P[-2])).normalized(); pl=lathe('plg',[(0,-.1),(r*1.2,-.1),(r*1.7,.5),(r*2.0,.6),(r*2.0,2.2),(r*1.7,2.3),(0,2.3)],plastic('1c1c1e','1c1c1e',.35),40); pt=lathe('plt',[(.27,2.2),(.27,3.2),(.2,3.25),(0,3.25)],metal('nickel',(.56,.55,.52),.25),32)
    for o in(pl,pt): stand(o,P[-1],Vector(P[-1])+d)
    H=(turns-1)//lay*2.12*r+2*r; w=R-(lay-1)*1.06*r; strap=[(w+(lay*1.06*r+.09)*x,0,H/2+(H/2+.07)*z) for x,z in((1,-.8),(1,.8),(.8,1),(-.8,1),(-1,.8),(-1,-.8),(-.8,-1),(.8,-1))]
    st=tube('strap',strap,.07,plastic('strap','2a2a2c',.7),cyc=True); st.scale=(1,7,1); st.rotation_euler=(0,0,math.radians(-60)); g=group('cablecoil',[c,pl,pt,st]); return g
def tealight(col='efe9da',r=1.9): return group('tea',[lathe('tc',[(0,0),(r-.05,0),(r,.05),(r,1.55),(r+.03,1.6),(r-.02,1.62),(r-.04,1.55),(r-.04,1.2)],metal('alu',(.7,.7,.7),.3,.1),144,lambda t,z,q:q*(1+.006*math.cos(48*t)) if .1<z<1.5 else q),lathe('tw',[(r-.04,1.3),(r-.25,1.24),(.3,1.24),(.12,1.27),(0,1.27)],mat('wax'+col,srgb(col),.4,Subsurface_Weight=.5,Subsurface_Scale=.3),64),lathe('wk',[(.06,1.2),(.05,1.8),(0,1.82)],plastic('wick','d9d4c4',.8),12)])
def chisel(w=1.8,L=16,col='d2a56c'):
    z=L-9.5; p=lambda zz,a,b:(zz,rrect(a,b,min(a,b)*.12)); return group('chisel',[stack('cb',[p(0,w,.05),p(.9,w,.38),p(z-1.2,w*.97,.42),p(z-.4,.7,.5),p(z+.1,.6,.5)],steel()),lathe('ch',[(0,z),(.62,z),(.66,z+.1),(.66,z+1.0),(.8,z+1.3),(1.12,z+3.4),(1.18,z+5.8),(1.0,L-1.0),(.9,L-.35),(.55,L),(0,L)],wood(col),64),lathe('cr',[(.67,z+.05),(.70,z+.08),(.70,z+.95),(.67,z+1.0)],metal('brass',(.58,.42,.18),.28),48),lathe('cr2',[(1.02,L-1.1),(1.05,L-1.05),(1.0,L-.6),(.96,L-.55)],steel(),48)])
