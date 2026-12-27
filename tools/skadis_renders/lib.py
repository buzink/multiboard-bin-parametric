"""Helpers for the SKADIS product renders. 1 Blender unit = 1 cm. Board front face is y=0, the viewer is at -y."""
import bpy, bmesh, math, os, random, zipfile, re
from mathutils import Vector, Matrix, Quaternion
import numpy as np
REPO=os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)),'..','..'))
BIN=REPO+'/export/listings/skadis/starter/'
RND=os.path.dirname(REPO)+'/multiboard-round-tray-parametric/export/3mf/round_tray-v9-hooks_skadis-'
WORLD='/Applications/Blender.app/Contents/Resources/5.1/datafiles/studiolights/world/'
C=bpy.context
def reset():
    bpy.ops.wm.read_factory_settings(use_empty=True)
    s=C.scene; s.render.engine='CYCLES'
    p=C.preferences.addons['cycles'].preferences; p.compute_device_type='METAL'; p.get_devices()
    for d in p.devices: d.use=d.type=='METAL'
    s.cycles.device='GPU'; s.cycles.use_denoising=True; s.cycles.denoiser='OPENIMAGEDENOISE'
    s.cycles.max_bounces=10; s.cycles.glossy_bounces=5; s.cycles.transmission_bounces=8
    s.cycles.sample_clamp_indirect=6; s.cycles.use_adaptive_sampling=True; s.cycles.adaptive_threshold=0.015
    s.view_settings.view_transform='AgX'; s.view_settings.look='AgX - Punchy'
# ---------- materials ----------
def mat(name,color,rough=.4,metal=0,**k):
    m=bpy.data.materials.get(name)
    if m: return m
    m=bpy.data.materials.new(name); m.use_nodes=True
    b=m.node_tree.nodes['Principled BSDF']
    b.inputs['Base Color'].default_value=(*color,1); b.inputs['Roughness'].default_value=rough; b.inputs['Metallic'].default_value=metal
    for n,v in k.items(): b.inputs[n.replace('_',' ')].default_value=v
    return m
def nodes(m): t=m.node_tree; return t,t.nodes,t.links,t.nodes['Principled BSDF']
def srgb(h): return tuple(((int(h[i:i+2],16)/255+.055)/1.055)**2.4 if int(h[i:i+2],16)>10 else int(h[i:i+2],16)/3294 for i in (0,2,4))
def noise(N,L,vec,scale,detail=2,rough=.5):
    n=N.new('ShaderNodeTexNoise'); n.inputs['Scale'].default_value=scale; n.inputs['Detail'].default_value=detail; n.inputs['Roughness'].default_value=rough; L.new(vec,n.inputs['Vector']); return n.outputs['Fac']
def bump(N,L,h,dist,strength=1,normal=None):
    b=N.new('ShaderNodeBump'); b.inputs['Distance'].default_value=dist; b.inputs['Strength'].default_value=strength; L.new(h,b.inputs['Height'])
    if normal: L.new(normal,b.inputs['Normal'])
    return b.outputs['Normal']
def ramp(N,L,f,a,b,ca,cb):
    r=N.new('ShaderNodeValToRGB'); r.color_ramp.elements[0].position=a; r.color_ramp.elements[1].position=b
    r.color_ramp.elements[0].color=(*ca,1); r.color_ramp.elements[1].color=(*cb,1); L.new(f,r.inputs[0]); return r.outputs[0]
def fdm(name,hexcol):
    m=mat(name,srgb(hexcol),.38,Subsurface_Weight=.12,Subsurface_Scale=.12)
    t,N,L,b=nodes(m)
    if len(N)>3: return m
    b.inputs['Subsurface Radius'].default_value=(1,.6,.3); b.inputs['IOR'].default_value=1.46
    tc=N.new('ShaderNodeTexCoord').outputs['Object']; sx=N.new('ShaderNodeSeparateXYZ'); L.new(tc,sx.inputs[0])
    cz=N.new('ShaderNodeCombineXYZ'); L.new(sx.outputs[2],cz.inputs[2])
    # slow drift along the perimeter keeps the layers from looking machined
    xy=N.new('ShaderNodeVectorMath'); xy.operation='MULTIPLY'; xy.inputs[1].default_value=(.004,.004,1); L.new(tc,xy.inputs[0])
    irregular=noise(N,L,xy.outputs[0],24,2,.7)                         # layer to layer variation
    w=N.new('ShaderNodeMath'); w.operation='MULTIPLY'; w.inputs[1].default_value=2*math.pi/.02; L.new(sx.outputs[2],w.inputs[0])
    s=N.new('ShaderNodeMath'); s.operation='SINE'; L.new(w.outputs[0],s.inputs[0])   # 0.2 mm layers
    ab=N.new('ShaderNodeMath'); ab.operation='ABSOLUTE'; L.new(s.outputs[0],ab.inputs[0])
    n1=bump(N,L,ab.outputs[0],.0035,.8); n2=bump(N,L,irregular,.013,.7,n1)
    n3=bump(N,L,noise(N,L,tc,1.2,2),.03,.12,n2); L.new(n3,b.inputs['Normal'])
    r=N.new('ShaderNodeMapRange'); r.inputs[3].default_value=.30; r.inputs[4].default_value=.50; L.new(irregular,r.inputs[0]); L.new(r.outputs[0],b.inputs['Roughness'])
    return m
def board_mat():
    m=mat('board',(.021,.020,.0195),.42); t,N,L,b=nodes(m)
    if len(N)>3: return m
    tc=N.new('ShaderNodeTexCoord').outputs['Object']
    peel=noise(N,L,tc,9,3,.55); fine=noise(N,L,tc,60,2)
    L.new(bump(N,L,peel,.03,.55,bump(N,L,fine,.002,.35)),b.inputs['Normal'])
    dust=ramp(N,L,noise(N,L,tc,34,1),.80,.84,(.021,.020,.0195),(.07,.068,.065)); L.new(dust,b.inputs['Base Color'])
    r=N.new('ShaderNodeMapRange'); r.inputs[3].default_value=.40; r.inputs[4].default_value=.54; L.new(noise(N,L,tc,.35,3),r.inputs[0]); L.new(r.outputs[0],b.inputs['Roughness'])
    return m
# ---------- meshes ----------
def add(name,verts,faces,m,smooth=40):
    me=bpy.data.meshes.new(name); me.from_pydata([tuple(v) for v in verts],[],faces); me.validate(); me.update()
    o=bpy.data.objects.new(name,me); C.scene.collection.objects.link(o); me.materials.append(m); shade(o,smooth); return o
def shade(o,ang):
    bm=bmesh.new(); bm.from_mesh(o.data); bmesh.ops.remove_doubles(bm,verts=bm.verts,dist=1e-4); bmesh.ops.recalc_face_normals(bm,faces=bm.faces)
    for f in bm.faces: f.smooth=ang>0
    for e in bm.edges:
        if len(e.link_faces)==2 and e.calc_face_angle(0)>math.radians(ang): e.smooth=False
    bm.to_mesh(o.data); bm.free()
def bevel(o,w,seg=2):
    b=o.modifiers.new('b','BEVEL'); b.width=w; b.segments=seg; b.limit_method='ANGLE'; b.angle_limit=math.radians(50); return o
def lathe(name,prof,m,n=64,rad=None,smooth=40):
    """prof: [(r,z)...]; rad(theta,z,r) optional radius modulation."""
    v=[];f=[]
    for r,z in prof:
        for i in range(n):
            a=2*math.pi*i/n; q=rad(a,z,r) if rad else r; v.append((q*math.cos(a),q*math.sin(a),z))
    for j in range(len(prof)-1):
        for i in range(n): k=(i+1)%n; f.append((j*n+i,j*n+k,(j+1)*n+k,(j+1)*n+i))
    if prof[0][0]>1e-6 and prof[0]!=prof[-1]: f.append(tuple(range(n-1,-1,-1)))
    if prof[-1][0]>1e-6 and prof[0]!=prof[-1]: f.append(tuple((len(prof)-1)*n+i for i in range(n)))
    return add(name,v,f,m,smooth)
def box(name,sx,sy,sz,m,bv=.03):
    v=[(x*sx/2,y*sy/2,z*sz) for z in(0,1) for x,y in((-1,-1),(1,-1),(1,1),(-1,1))]
    return bevel(add(name,v,[(3,2,1,0),(4,5,6,7),(0,1,5,4),(1,2,6,5),(2,3,7,6),(3,0,4,7)],m,30),bv)
def tube(name,pts,r,m,cyc=False,res=6,radii=None,flat=1):
    cu=bpy.data.curves.new(name,'CURVE'); cu.dimensions='3D'; cu.bevel_depth=r; cu.bevel_resolution=res; cu.resolution_u=16; cu.use_fill_caps=True
    s=cu.splines.new('NURBS' if not cyc else 'NURBS'); s.points.add(len(pts)-1)
    for i,p in enumerate(pts): s.points[i].co=(*p,1); s.points[i].radius=radii[i] if radii else 1
    s.use_cyclic_u=cyc; s.order_u=4; s.use_endpoint_u=not cyc
    o=bpy.data.objects.new(name,cu); C.scene.collection.objects.link(o); cu.materials.append(m)
    for sp in cu.splines: sp.use_smooth=True
    return o
def group(name,obs):
    e=bpy.data.objects.new(name,None); C.scene.collection.objects.link(e)
    for o in obs: o.parent=e
    return e
def stand(o,base,top,spin=0):
    """Put local origin at base and point local +z to top."""
    d=(Vector(top)-Vector(base)).normalized(); q=Vector((0,0,1)).rotation_difference(d)@Quaternion((0,0,1),spin)
    o.matrix_world=Matrix.Translation(base)@q.to_matrix().to_4x4(); return o
def at(o,x,y,z,rx=0,ry=0,rz=0):
    from mathutils import Euler
    o.matrix_world=Matrix.Translation((x,y,z))@Euler([math.radians(a) for a in(rx,ry,rz)]).to_matrix().to_4x4(); return o
# ---------- board and wall ----------
def board(x0=-76,z0=-41.25,w=152,h=112,side=0,gap=1.6):
    """Slots 5 x 15 mm, 40 mm pitch both ways, second grid shifted by 20/20 mm. Slot bottoms are at z=4k (x=4i) and z=4k+2 (x=4i+2)."""
    B=.09; cu=bpy.data.curves.new('board','CURVE'); cu.dimensions='2D'; cu.fill_mode='BOTH'; cu.resolution_u=8
    cu.extrude=.25-B; cu.bevel_depth=B; cu.bevel_resolution=3; cu.offset=-B
    def rr(cx,cy,a,b,r):
        s=cu.splines.new('POLY'); P=[]
        for sx,sy,st in((1,1,0),(-1,1,90),(-1,-1,180),(1,-1,270)):
            for i in range(9):
                t=math.radians(st+i*90/8); P.append((cx+sx*(a-r)+r*math.cos(t),cy+sy*(b-r)+r*math.sin(t)))
        Q=[];[Q.append(p) for p in P if not Q or (abs(p[0]-Q[-1][0])+abs(p[1]-Q[-1][1]))>1e-5]
        s.points.add(len(Q)-1)
        for i,p in enumerate(Q): s.points[i].co=(*p,0,1)
        s.use_cyclic_u=True
    rr(x0+w/2,z0+h/2,w/2,h/2,.8)
    for i in range(-40,41):
        for k in range(-24,40):
            if (i+k)%2: continue
            x=2*i; z=2*k+.75
            if x0+1<x<x0+w-1 and z0+1.2<z<z0+h-1.2: rr(x,z,.25,.75,.2499)
    o=bpy.data.objects.new('board',cu); C.scene.collection.objects.link(o); cu.materials.append(board_mat())
    o.rotation_euler=(math.pi/2,0,0); o.location=(0,.25,0)
    wm=mat('wall',(.80,.785,.75),.9); t,N,L,b=nodes(wm)
    if len(N)<4:
        tc=N.new('ShaderNodeTexCoord').outputs['Object']; L.new(bump(N,L,noise(N,L,tc,2.2,5,.6),.06,.4),b.inputs['Normal'])
    y=.5+gap; add('wall',[(-1500,y,-300),(1500,y,-300),(1500,y,500),(-1500,y,500)],[(0,1,2,3)],wm)
    if side: add('side',[(side*95,y,-300),(side*95,-600,-300),(side*95,-600,500),(side*95,y,500)],[(0,1,2,3)],wm)
    return o
# ---------- printed bins ----------
def load(path,idx):
    z=zipfile.ZipFile(path); t=z.read(f'3D/Objects/object_{idx}.model').decode()
    v=np.array([[float(q) for q in m] for m in re.findall(r'<vertex x="([^"]+)" y="([^"]+)" z="([^"]+)"',t)])
    f=[tuple(map(int,m)) for m in re.findall(r'<triangle v1="(\d+)" v2="(\d+)" v3="(\d+)"',t)]
    return v,f
def printed(name,path,idx,m):
    """Local origin: x centre of the back plate, y=0 at the back plate, z=0 at the bin bottom. Hooks point to +y.
    ob['hook']: height of the lowest hook's neck above the bottom."""
    v,f=load(path,idx); mn,mx=v.min(0),v.max(0)
    back=mx[0]-10.8
    P=np.stack([-(v[:,1]-(mn[1]+mx[1])/2),v[:,0]-back,v[:,2]-mn[2]],1)/10
    o=add(name,P,f,m,32); tip=P[P[:,1]>.9]; zs=np.unique(np.round(tip[:,2],3)); o['hook']=float(zs.min()+.54)
    o['hx']=sorted({int(round(float(q)/2))*2 for q in tip[:,0]}); o['w']=float((mx[1]-mn[1])/10); o['d']=float((back-mn[0])/10); o['h']=float((mx[2]-mn[2])/10)
    assert abs(tip[:,2].min()-zs.min())<1e-3
    return o
def hang(o,x,k):
    """Hang on the slots: x = centre in cm, k = slot row (slot bottom z=2k). Checks that every hook meets a slot."""
    for h in o['hx']:
        i=(x+h)/2; assert abs(i-round(i))<1e-6 and (round(i)+k)%2==0,(o.name,x,h,k)
    o.location=(x,-.015,2*k-o['hook']); return o
# ---------- light, camera, render ----------
def light(name,loc,target,size,power,col=(1,1,1),sizey=None):
    l=bpy.data.lights.new(name,'AREA'); l.size=size; l.energy=power; l.color=col
    if sizey: l.shape='RECTANGLE'; l.size_y=sizey
    o=bpy.data.objects.new(name,l); C.scene.collection.objects.link(o); o.location=loc
    o.rotation_euler=(Vector(target)-Vector(loc)).to_track_quat('-Z','Y').to_euler(); return o
def daylight(strength=.22,win=1.0,side=-1,rot=60):
    w=bpy.data.worlds.new('w'); C.scene.world=w; w.use_nodes=True; N,L=w.node_tree.nodes,w.node_tree.links
    e=N.new('ShaderNodeTexEnvironment'); e.image=bpy.data.images.load(WORLD+'interior.exr'); mp=N.new('ShaderNodeMapping'); mp.inputs['Rotation'].default_value=(0,0,math.radians(rot))
    L.new(N.new('ShaderNodeTexCoord').outputs['Generated'],mp.inputs[0]); L.new(mp.outputs[0],e.inputs[0]); hs=N.new('ShaderNodeHueSaturation'); hs.inputs['Saturation'].default_value=.25; L.new(e.outputs[0],hs.inputs['Color']); L.new(hs.outputs[0],N['Background'].inputs[0]); N['Background'].inputs[1].default_value=strength
    light('window',(side*95,-75,75),(0,0,8),42,95000*win,(1,.975,.94),60)
    light('fill',(-side*90,-110,30),(0,0,5),120,9000*win,(1,.98,.95))
def camera(loc,target,mm=52,f=2.2,focus=None,roll=0):
    c=bpy.data.cameras.new('c'); c.lens=mm; c.sensor_width=36; c.clip_start=.5; c.clip_end=2000
    o=bpy.data.objects.new('c',c); C.scene.collection.objects.link(o); o.location=loc
    q=(Vector(target)-Vector(loc)).to_track_quat('-Z','Y'); o.rotation_euler=(q@Quaternion((0,0,1),math.radians(roll))).to_euler()
    c.dof.use_dof=True; c.dof.focus_distance=(Vector(focus or target)-Vector(loc)).length; c.dof.aperture_fstop=f*.01*10; c.dof.aperture_blades=0
    C.scene.camera=o
def render(path,w=2400,h=1800,samples=256,exposure=1.3):
    s=C.scene; s.render.resolution_x=w; s.render.resolution_y=h; s.cycles.samples=samples; s.view_settings.exposure=exposure
    s.render.image_settings.file_format='PNG'; s.render.filepath=path; bpy.ops.render.render(write_still=True)

def table(z=0,back=.0,col=('a98256','c9a577')):
    m=mat('oak',(.4,.25,.12),.42); t,N,L,b=nodes(m)
    if len(N)<4:
        tc=N.new('ShaderNodeTexCoord').outputs['Object']; mp=N.new('ShaderNodeMapping'); mp.inputs['Scale'].default_value=(.03,.8,1); L.new(tc,mp.inputs[0]); v=mp.outputs[0]
        warp=N.new('ShaderNodeVectorMath'); warp.operation='ADD'; n0=N.new('ShaderNodeTexNoise'); n0.inputs['Scale'].default_value=.35; n0.inputs['Detail'].default_value=2; L.new(v,n0.inputs['Vector'])
        sc=N.new('ShaderNodeVectorMath'); sc.operation='SCALE'; sc.inputs['Scale'].default_value=2.2; L.new(n0.outputs['Color'],sc.inputs[0]); L.new(v,warp.inputs[0]); L.new(sc.outputs[0],warp.inputs[1])
        g=noise(N,L,warp.outputs[0],1.5,6,.62); fine=noise(N,L,v,13,4,.7)
        c1=ramp(N,L,g,.32,.68,srgb(col[0]),srgb(col[1])); c2=ramp(N,L,fine,.34,.56,(.78,.72,.66),(1,1,1))
        mx=N.new('ShaderNodeMix'); mx.data_type='RGBA'; mx.blend_type='MULTIPLY'; mx.inputs[0].default_value=.75; L.new(c1,mx.inputs[6]); L.new(c2,mx.inputs[7]); L.new(mx.outputs[2],b.inputs['Base Color'])
        L.new(bump(N,L,fine,.006,.35),b.inputs['Normal'])
    return bevel(add('table',[(-90,-75,z-2.5),(90,-75,z-2.5),(90,back,z-2.5),(-90,back,z-2.5),(-90,-75,z),(90,-75,z),(90,back,z),(-90,back,z)],[(3,2,1,0),(4,5,6,7),(0,1,5,4),(1,2,6,5),(2,3,7,6),(3,0,4,7)],m,30),.15)
