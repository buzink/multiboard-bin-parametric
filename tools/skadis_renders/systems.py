"""Boards and mounting systems for every listing. hang() measures the fittings on the real print model and stops when one
does not meet a hole, slot or rail. Uses the cells of make_boards.py. World: 1 unit = 1 cm, board front y=0, viewer at -y."""
from props import *
BD=REPO+'/export/listings/boards/'; TRAY=os.path.dirname(REPO)+'/multiboard-round-tray-parametric'
# proj: how far the fitting sticks out of the back plate (mm). hole: 'center' = middle of a board cell, 'corner' = small hole
# between cells. pen: allowed overlap of fitting and board (mm); snaps are designed to deflect, so they get more.
def S(tag,cell,proj,hole,pen,col,wall,rnd=None,pitch=2.5,gap=1.2,**k): return dict(tag=tag,cell=cell,proj=proj,hole=hole,pen=pen,col=col,wall=wall,rnd=rnd or tag,pitch=pitch,gap=gap,**k)
SYS={
 'snaps':         S('snaps_multiboard','simplicity',6.0,'center',.3,'34383d','paint',rnd='snaps_multiboard-simplicity'),
 'pegclicks':     S('pegs_multiboard','simplicity',6.2,'corner',.3,'34383d','paint',rnd='pegs_multiboard-simplicity'),
 'opengrid':      S('opengrid_snap','opengrid',7.3,'center',.45,'d9d8d3','paint',pitch=2.8),
 'pegboard':      S('pegs_round','pegboard',13.8,'center',.3,'e9e4d8','paint',gap=1.9),
 'multibin':      S('rails_lite_multibin','original',0,'center',0,'1b1b1d','wood',rail='lite'),
 'multiconnect':  S('multiconnect','original',0,'center',0,'1b1b1d','paint',rail='multiconnect'),
 'screws':        S('screws',None,0,None,0,None,'plaster'),
 'snaps-original':S('snaps_multiboard-original','original',6.18,'center',.7,'1b1b1d','wood'),
 'pegs-original': S('pegs_multiboard-original','original',10.7,'corner',.3,'1b1b1d','wood'),
 'pushfit':       S('push_fit_multiboard-original','original',8.4,'center',.1,'1b1b1d','wood',insert='insert'),
}
def shell(name):
    z=np.load(BD+name+'.npz'); return z['v']/10,z['f'],float(z['T'])/10
def cell_mesh(name,m,pitch,angle=35):
    """One board cell without the faces between cells."""
    v,f,T=shell(name); h=pitch/2; keep=np.ones(len(f),bool)
    if name!='insert':
        for a in(0,1):
            for s in(-h,h): keep&=~(abs(v[f][:,:,a]-s)<1e-4).all(1)
    o=add('cell_'+name,v,[tuple(map(int,t)) for t in f[keep]],m,angle); C.scene.collection.objects.unlink(o); return o.data,T
def board_plastic(h):
    m=mat('bp'+h,srgb(h),.5); t,N,L,b=nodes(m)
    if len(N)>3: return m
    p=N.new('ShaderNodeNewGeometry').outputs['Position']; c=srgb(h)
    L.new(ramp(N,L,noise(N,L,p,.5,4),.3,.7,tuple(x*.86 for x in c),tuple(min(1,x*1.12+.002) for x in c)),b.inputs['Base Color'])
    st=N.new('ShaderNodeVectorMath'); st.operation='MULTIPLY'; st.inputs[1].default_value=(18,18,18); mp=N.new('ShaderNodeMapping'); mp.inputs['Rotation'].default_value=(0,math.radians(45),0); mp.inputs['Scale'].default_value=(24,2,.6); L.new(p,mp.inputs[0])
    L.new(bump(N,L,noise(N,L,mp.outputs[0],1,2),.004,.45,bump(N,L,noise(N,L,p,40,2),.002,.4)),b.inputs['Normal'])
    q=N.new('ShaderNodeMapRange'); q.inputs[3].default_value=.42; q.inputs[4].default_value=.6; L.new(noise(N,L,p,1.5,4),q.inputs[0]); L.new(q.outputs[0],b.inputs['Roughness']); return m
def wall_mat(kind):
    if kind=='wood':
        m=mat('ply',srgb('c79a6b'),.6); t,N,L,b=nodes(m)
        if len(N)<4:
            p=N.new('ShaderNodeNewGeometry').outputs['Position']; mp=N.new('ShaderNodeMapping'); mp.inputs['Scale'].default_value=(.035,1,.55); L.new(p,mp.inputs[0]); w=noise(N,L,mp.outputs[0],1.6,6,.65)
            L.new(ramp(N,L,w,.3,.7,srgb('a87a4c'),srgb('d3aa7c')),b.inputs['Base Color']); L.new(bump(N,L,w,.01,.3),b.inputs['Normal'])
        return m
    h={'paint':'d3d0c8','plaster':'8fa3ad'}[kind]; m=mat('w'+kind,srgb(h),.9); t,N,L,b=nodes(m)
    if len(N)<4:
        p=N.new('ShaderNodeNewGeometry').outputs['Position']; c=srgb(h)
        n=bump(N,L,noise(N,L,p,2.2,5,.6),.06,.4); L.new(bump(N,L,noise(N,L,p,9,3,.6),.02,.5,n) if kind=='plaster' else n,b.inputs['Normal'])
        L.new(ramp(N,L,noise(N,L,p,.08,3),.3,.7,tuple(x*.95 for x in c),tuple(min(1,x*1.04) for x in c)),b.inputs['Base Color'])
    return m
CUR={}
def board2(key,x0=-76,z0=-42,w=152,h=112,side=0):
    """Board of repeating cells. The holes that carry the fittings are at multiples of the pitch, in x and z."""
    s=SYS[key]; p=s['pitch']; CUR.clear(); CUR.update(s,key=key,rails=[]); T=0; y=0
    if s['cell']:
        me,T=cell_mesh(s['cell'],board_plastic(s['col']),p); off=0 if s['hole']=='center' else .5; y=T+s['gap']
        for i in range(math.ceil(x0/p),int((x0+w)/p)+1):
            for k in range(math.ceil(z0/p),int((z0+h)/p)+1):
                o=bpy.data.objects.new('cell',me); C.scene.collection.objects.link(o); o.rotation_euler=(math.pi/2,0,0); o.location=((i+off)*p,0,(k+off)*p)
    CUR['T']=T; wm=wall_mat(s['wall']); add('wall',[(-1500,y,-300),(1500,y,-300),(1500,y,500),(-1500,y,500)],[(0,1,2,3)],wm)
    if side: add('side',[(side*95,y,-300),(side*95,-600,-300),(side*95,-600,500),(side*95,y,500)],[(0,1,2,3)],wall_mat('paint'))
def spans(seg,gap):
    seg=sorted(seg); r=[list(seg[0])]
    for a,b in seg[1:]:
        if a>r[-1][1]+gap: r.append([a,b])
        else: r[-1][1]=max(r[-1][1],b)
    return [((a+b)/2,b-a) for a,b in r]
def model(name,path,idx,m,key):
    """Local origin: x centre of the back plate, y=0 at the back plate, z=0 at the bin bottom. Fittings point to +y."""
    s=SYS[key]; v,f=load(path,idx); mn,mx=v.min(0),v.max(0); back=mx[0]-s['proj']
    P=np.stack([-(v[:,1]-(mn[1]+mx[1])/2),v[:,0]-back,v[:,2]-mn[2]],1)/10; F=np.array(f)
    o=add(name,P,f,m,32); o['w']=float((mx[1]-mn[1])/10); o['d']=float((back-mn[0])/10); o['h']=float((mx[2]-mn[2])/10); o['hook']=0.0; o['key']=key
    q=P[F]; n=np.cross(q[:,1]-q[:,0],q[:,2]-q[:,0]); flat=(abs(q[:,:,1])<.003).all(1); area=np.linalg.norm(n[flat],axis=1).sum()/2
    assert area>3,(name,'no flat back plate where the fitting depth says it is',area)
    if s['proj']:
        lo,hi=q[:,:,1].min(1),q[:,:,1].max(1); e=.2 if key=='opengrid' else .15; c=q[(lo<e)&(hi>e)]; g=.05 if key=='snaps-original' else .2   # section 1.5 mm behind the back plate (openGrid 2 mm: the corner flange of the snap starts at 1.5); original snaps sit 1.7 mm apart
        xs=spans([(t[:,0].min(),t[:,0].max()) for t in c],g); zs=spans([(t[:,2].min(),t[:,2].max()) for t in c],g)
    elif key=='screws':
        t=tree(o); W=abs(P[abs(P[:,1])<.002][:,0]).max()-.4; g=[(x,z) for x in np.arange(-W,W,.04) for z in np.arange(.45,o['h']-.45,.04) if not solid(t,(x,-.05,z),(0,1,0)) and t.ray_cast(Vector((x,-.05,z)),Vector((0,1,0)))[0] is None]
        xs,zs=(spans([(q[a],q[a]) for q in g],.2) for a in(0,1)); xs=[(round(c/1.25)*1.25,d) for c,d in xs]; assert xs and zs and all(.5<d<.64 for _,d in xs+zs),(name,xs,zs)
    else:   # slots: open strips just above the bottom edge of the back plate
        t=tree(o); W=max(abs(P[abs(P[:,1])<.002][:,0]))-.35; g=np.arange(-W,W,.02); hit=[solid(t,(x,-.02,.31 if o['h']<9 else 2.0)) for x in g]; seg=[(x,x+.02) for x,k in zip(g,hit) if not k]
        xs=[(round(c/1.25)*1.25,d) for c,d in spans(seg,.05)]; top=[t.ray_cast(Vector((c,-.38 if s['rail']=='multiconnect' else -.19,1.0)),Vector((0,0,1)))[3]+1.0 for c,_ in xs]; assert xs and max(top)-min(top)<.01,(name,xs,top); zs=[(top[0],0)]
    o['cx']=[float(a) for a,_ in xs]; o['cz']=[float(a) for a,_ in zs]; return o
def tree(o): me=o.data; return BVH.FromPolygons([v.co.copy() for v in me.vertices],[p.vertices[:] for p in me.polygons])
from mathutils.bvhtree import BVHTree as BVH
def solid(t,p,d=(.0137,.0071,1)):
    p=Vector(p); d=Vector(d).normalized(); n=0
    for _ in range(60):
        h=t.ray_cast(p,d)
        if h[0] is None: break
        n+=1; p=h[0]+d*1e-4
    return n%2==1
def penetration(o,x,z,bt,T,limit=1e9):
    """Deepest point of the fittings inside the board, in mm, with the bin at x,z."""
    p=CUR['pitch']; c=0 if CUR['hole']=='center' or CUR.get('insert') else p/2; w=0
    for q in o['_pts']:
        a,b=q[0]+x-c,q[2]+z-c; u=Vector((a-round(a/p)*p,b-round(b/p)*p,-(q[1]-.01)))
        if u.z<-T or u.z>0: continue
        l,n,i,d=bt.find_nearest(u)
        if d*10>w and (u-l).dot(n)<0 and solid(bt,u,(0,0,1)): w=d*10
        if w>limit: break
    return w
CACHE={}
def hang2(o,xu,zb,dy=0,dz=0):
    """Hang bin o with its centre at xu pitches and its bottom as close as possible to zb cm. dy, dz: pull it off the board."""
    s=CUR; p=s['pitch']; key=s['key']; assert o['key']==key; x=xu*p
    if key=='screws': o.location=(x,-.01-dy,zb+dz); fix_screws(o,dy); return o
    for c in o['cx']: assert abs((x+c)/p-round((x+c)/p))<.03,('fitting is not at a board hole',o.name,xu,c)
    if s.get('rail'):
        top=round((zb+o['cz'][0])/p); n=min(6,max(2,math.ceil(o['h']/p)+1)); v,f,H=shell(s['rail']+str(n))
        r=v[:,1].max()-p*(n-1); z=top*p+r-o['cz'][0]+(.015 if key=='multiconnect' else .02); o.location=(x,-.01-dy,z+dz)
        m=board_plastic('c9c9c6')
        for c in o['cx']:
            g=(round((x+c)/p),top)
            q=add('rail',[(a,-d,b) for a,b,d in v],[tuple(map(int,t)) for t in f],m,35); q.location=(g[0]*p,0,(top-n+1)*p-.004); s['rails'].append(q)
        check_rails(o,x,z); return o
    P=[v.co for v in o.data.vertices if v.co.y>.03]+[f.center for f in o.data.polygons if f.center.y>.03]; pts=[tuple(q) for q in P]
    name=s.get('insert') or s['cell']; k=(o.name.split('.')[0],key)
    if k not in CACHE or k[0]=='': 
        me,T=cell_mesh(name,board_plastic('c9c9c6'),p); bt=BVH.FromPolygons([v.co.copy() for v in me.vertices],[q.vertices[:] for q in me.polygons])
        O={'_pts':pts[::max(1,len(pts)//3000)]}; base=-o['cz'][-1]; R=[]
        for i in range(-14,15): R.append((penetration(O,x,base+i*.02,bt,T),i*.02))
        w=min(R)[0]; ok=sorted(d for a,d in R if a<=max(w+.03,min(.15,s['pen']/2))); d=ok[0] if len(ok)<4 or 'peg' in key else ok[len(ok)//2]
        O={'_pts':pts}; w=penetration(O,x,base+d,bt,T); CACHE[k]=(w,d); print('FIT',key,o.name,'overlap %.2f mm'%w,'shift %.1f mm'%(d*10),'fittings',len(o['cx']),'x',len(o['cz']))
    w,d=CACHE[k]; assert w<=s['pen'],('fitting runs into the board',o.name,w)
    row=round((zb+o['cz'][-1]-d)/p)
    for c in o['cz']: assert abs((row*p-(o['cz'][-1]-c))/p-round((row*p-(o['cz'][-1]-c))/p))<.13,('row not on the grid',o.name,o['cz'])
    o.location=(x,-.01-dy,row*p-o['cz'][-1]+d+dz)
    if s.get('insert'):
        me,T=cell_mesh('insert',board_plastic('c9c9c6'),p)
        for c in o['cx']:
            for e in o['cz']: insert(me,round((x+c)/p),row-round((o['cz'][-1]-e)/p))
    return o
def insert(me,i,k):
    n=f'ins_{i}_{k}'
    if n in bpy.data.objects: return
    q=bpy.data.objects.new(n,me); C.scene.collection.objects.link(q); q.rotation_euler=(math.pi/2,0,0); q.location=(i*CUR['pitch'],-.002,k*CUR['pitch'])
def check_rails(o,x,z):
    """Every slot holds a rail head: no overlap, and bin material sits between the head and the board."""
    C.view_layer.update(); bt=tree(o)
    for r in s_rails(len(o['cx'])):
        M=Matrix.Translation(-Vector((x,-.01,z)))@Matrix.Translation(r.location); rt=BVH.FromPolygons([M@v.co for v in r.data.vertices],[p.vertices[:] for p in r.data.polygons])
        n=len(bt.overlap(rt)); assert n==0,('rail runs into the bin',o.name,n)
        w=max(v.co.x for v in r.data.vertices); head=min(v.co.y for v in r.data.vertices)
        k=0
        for sx in(-1,1): q=Vector((r.location.x-x+sx*(w-.02),head+.01+.05,o['cz'][0]-1.6)); h=bt.ray_cast(q,Vector((0,1,0))); k+=bool(h[0] and h[3]<.4)
        assert k,('rail head is not held by the slot',o.name)
        if k<2: print('NOTE',o.name,'rail at %.2f is held on one side only (round back)'%(r.location.x-x))
    print('FIT',CUR['key'],o.name,'rails',len(o['cx']),'held')
def s_rails(n): return CUR['rails'][-n:]
def panscrew(L=4.5):
    """Pan head wood screw. Head seat at z=0, tip at -L."""
    p=.2; r=.235; th=lambda t,z,q:q*(.80+.22*(1-abs(((z/p-t/(2*math.pi))%1)*2-1))) if z<-.9 else (q*(1-.4*abs(math.cos(2*t))**.4) if z>.14 and q<.3 else q)
    return lathe('wscrew',[(0,-L)]+[(r*min(1,(z+L)/.7),z) for z in np.arange(-L+.03,-.9,.03)]+[(r*.85,-.88),(r*.85,0),(.52,0),(.55,.05),(.52,.16),(.44,.25),(.30,.29),(.24,.28),(.22,.15),(0,.14)],zinc(),32,th,30)
def fix_screws(o,dy=0):
    """One screw per hole of the bin: from the inside, head in the recess, shank into the wall."""
    bt=tree(o); hole=.31; me=panscrew(); 
    for cx in o['cx']:
        for cz in o['cz']:
            seats=[bt.ray_cast(Vector((cx+.45*math.cos(a),-1.4,cz+.45*math.sin(a))),Vector((0,1,0)))[0] for a in np.linspace(0,5.5,8)]
            assert all(seats) and max(h.y for h in seats)-min(h.y for h in seats)<.005,('no flat seat for the screw head',o.name,cx,cz)
            assert bt.ray_cast(Vector((cx,-1.4,cz)),Vector((0,1,0)))[0] is None,('screw hole is blocked',o.name,cx,cz)
            q=me.copy(); C.scene.collection.objects.link(q); q.name='wscrew'; q.matrix_world=Matrix.Translation(o.location+Vector((cx,seats[0].y-(.0 if not dy else .6),cz)))@Matrix.Rotation(math.pi/2,4,'X')@Matrix.Rotation(cx*3+cz,4,'Z')
            if dy:   # wall plug in the drilled hole, ready for the screw
                w=lathe('plug',[(.24,0),(.40,0),(.42,.03),(.40,.06),(.30,.07),(.26,.02),(.24,-1.5)],plastic('plug','b9b9b4',.5),32); w.matrix_world=Matrix.Translation((o.location.x+cx,0,o.location.z+cz))@Matrix.Rotation(math.pi/2,4,'X')
                w=lathe('plugh',[(.25,.004),(0,.004)],mat('hole',(.004,.004,.004),.9),32); w.matrix_world=Matrix.Translation((o.location.x+cx,0,o.location.z+cz))@Matrix.Rotation(math.pi/2,4,'X')
    bpy.data.objects.remove(me); print('FIT screws',o.name,'screws',len(o['cx'])*len(o['cz']))
