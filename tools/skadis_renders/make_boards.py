"""Make one repeating cell of every board, for boards.py. Needs numpy, trimesh, manifold3d and OpenSCAD.
Output: export/listings/boards/<cell>.npz (not in git), in mm. Cell centre at x=y=0, board front at z=0, back at z=-thickness.

original    MultiBoard before Dec 2026: reference/multiboard_base.scad (from the MultiBoard remixing files), 6.4 mm
simplicity  MultiBoard Simplicity: cut from the official medium plate STL, 6.2 mm
opengrid    openGrid full tile, 28 mm, 6.8 mm: wall and corner profile of openGrid.scad (QuackWorks)
pegboard    25 mm grid, 1/4 inch (6.35 mm) round holes; 25 mm is the spacing of the print files, 5 mm thick is an assumption
insert      push-fit insert for the original board; 13.6 mm octagon hole, checked against images/photos/front-on-board.jpeg
"""
import os,subprocess,tempfile,numpy as np,trimesh
from trimesh.creation import box,cylinder
from shapely.geometry import Polygon
HERE=os.path.dirname(os.path.abspath(__file__)); REPO=os.path.abspath(HERE+'/../..'); REF=os.path.dirname(REPO)+'/multiboard-round-tray-parametric/reference/'
OUT=REPO+'/export/listings/boards/'; os.makedirs(OUT,exist_ok=True)
def ext(P,h): return trimesh.creation.extrude_polygon(Polygon(P),h)
def loft(rings):
    """Convex cross sections [(z,[(x,y)..])] with equal point counts, as a closed solid."""
    n=len(rings[0][1]); v=[(x,y,z) for z,r in rings for x,y in r]; f=[]
    for j in range(len(rings)-1):
        for i in range(n): k=(i+1)%n; f+=[(j*n+i,j*n+k,(j+1)*n+k),(j*n+i,(j+1)*n+k,(j+1)*n+i)]
    m=(len(rings)-1)*n; f+=[(0,i+1,i) for i in range(1,n-1)]+[(m,m+i,m+i+1) for i in range(1,n-1)]
    t=trimesh.Trimesh(v,f); t.fix_normals(); assert t.is_volume; return t
def octagon(flat): r=flat/2/np.cos(np.pi/8); return [(r*np.cos(np.pi/8+i*np.pi/4),r*np.sin(np.pi/8+i*np.pi/4)) for i in range(8)]
def circle(r,n=48): return [(r*np.cos(2*np.pi*i/n),r*np.sin(2*np.pi*i/n)) for i in range(n)]
def save(name,m,T):
    m.merge_vertices(); e=np.unique(m.edges_sorted,axis=0,return_counts=True)[1]; b=m.bounds
    assert (e%2).sum()==0 and (e!=2).mean()<.03 and m.volume>0,(name,np.unique(e,return_counts=True))   # threads touch at a few edges
    assert abs(b[1][2])<1e-3 and abs(b[0][2]+T)<1e-3,(name,b)
    np.savez_compressed(OUT+name,v=m.vertices,f=m.faces,T=T); print(name,'triangles',len(m.faces),'open edges',int((e!=2).sum()),'volume %.0f'%m.volume,'size',np.round(b[1]-b[0],2))
def original():
    d=tempfile.mkdtemp(); open(d+'/a.scad','w').write(f'use <{REF}multiboard_base.scad>\ntranslate([-37.5,-37.5,-6.4]) intersection() {{ render() multiboard_tile(3,3,true,true,[]); translate([25,25,-5]) cube([25,25,20]); }}')
    subprocess.run(['openscad','--backend=manifold','-o',d+'/a.off',d+'/a.scad'],check=True,capture_output=True); save('original',trimesh.load(d+'/a.off'),6.4)
def simplicity():
    m=trimesh.load(REF+'simplicity/medium_plate_8x8.stl'); b=m.bounds; m.apply_translation((0,0,-b[1][2]))
    g=m.section(plane_origin=[0,0,-3.1],plane_normal=[0,0,1]); big=[e for e in g.discrete if 18<np.ptp(e[:,0])<24 and 18<np.ptp(e[:,1])<24]
    ctr=np.array([(e.max(0)+e.min(0))/2 for e in big])[:,:2]; mid=(b[0]+b[1])[:2]/2; c0=ctr[np.argmin(((ctr-mid)**2).sum(1))]
    near=m.submesh([np.where((abs(m.triangles_center[:,:2]-c0)<60).all(1))[0]],append=True) if not m.is_watertight else m
    c=box((25,25,20)); c.apply_translation((*c0,0)); m=trimesh.boolean.intersection([near,c],engine='manifold'); m.apply_translation((-c0[0],-c0[1],0)); save('simplicity',m,6.2)
def opengrid():
    T=6.8; W=[(0,1.1),(.4,1.5),(1.4,1.5),(2.4,.8),(4.4,.8),(5.4,1.5),(6.4,1.5),(6.8,1.1)]; o=2.96985+2.6; C=[(0,4.16985),(1.4,o),(5.4,o),(6.8,4.16985)]
    sq=[(-1,-1),(1,-1),(1,1),(-1,1)]; w=loft([(z,[(x*(14-t),y*(14-t)) for x,y in sq]) for z,t in W])
    r2=2**.5; k=loft([(z,[(x*(14*r2-t),y*(14*r2-t)) for x,y in sq]) for z,t in C]); k.apply_transform(trimesh.transformations.rotation_matrix(np.pi/4,[0,0,1]))
    hole=trimesh.boolean.intersection([w,k],engine='manifold'); cell=box((28,28,T)); cell.apply_translation((0,0,T/2)); hole.apply_scale((1,1,1.0002)); hole.apply_translation((0,0,-.0005))
    m=trimesh.boolean.difference([cell,hole],engine='manifold'); m.apply_translation((0,0,-T)); save('opengrid',m,T)
def pegboard():
    T=5; r=3.175; m=box((25,25,T)); h=loft([(0,circle(r+.35)),(.35,circle(r)),(T-.35,circle(r)),(T,circle(r+.35))]); h.apply_scale((1,1,1.0002)); h.apply_translation((0,0,-T/2*1.0002))
    m=trimesh.boolean.difference([m,h],engine='manifold'); m.apply_translation((0,0,-T/2)); save('pegboard',m,T)
def insert():
    T=6.4; a=loft([(0,octagon(20.9)),(4.3,octagon(20.9)),(5.75,octagon(22.9)),(6.4,octagon(22.9))]); h=loft([(-1,octagon(13.6)),(T+1,octagon(13.6))])
    a.apply_translation((0,0,-T)); h.apply_translation((0,0,-T)); save('insert',trimesh.boolean.difference([a,h],engine='manifold'),T)
def slab(w,L,ends):
    """Rail outline: width w, centre line from y=0 to y=L, octagon or round ends."""
    if ends=='octagon': P=[(x,y) for x,y in octagon(w)]
    else: P=circle(w/2,64)
    return [(x,y+(L if y>0 else 0)) for x,y in P]
def rails():
    """Rails stand on the board (z=0) and stick out to +z. y=0 is the lowest, y=25(n-1) the highest hole they cover.
    Lite: slot of rail_slot_negative() in bin.scad (14 mm neck, 17 mm head, 2.2 deep) less 0.2 mm clearance per side.
    Multiconnect: slotTool() in bin.scad without its 0.15 mm slot tolerance, with the 1.5 mm lock dimple every 25 mm."""
    for n in range(2,7):
        L=25*(n-1); c=.2; a=loft([(0,slab(13.95-2*c,L,'octagon')),(.4+c,slab(13.95-2*c,L,'octagon')),(1.9,slab(16.95-2*c-.1,L,'octagon')),(2.0,slab(16.95-2*c-.1,L,'octagon'))])
        np.savez_compressed(OUT+f'lite{n}',v=a.vertices,f=a.faces,T=2.0)
        a=loft([(0,slab(15,L,'round')),(.55,slab(15,L,'round')),(3.05,slab(20,L,'round')),(4.05,slab(20,L,'round'))]); D=[]
        for k in range(n): d=loft([(2.35,circle(.05)),(4.06,circle(1.76))]); d.apply_translation((0,25*k,0)); D.append(d)
        a=trimesh.boolean.difference([a]+D,engine='manifold'); np.savez_compressed(OUT+f'multiconnect{n}',v=a.vertices,f=a.faces,T=4.05)
    print('rails ok')
if __name__=='__main__':
    for f in(original,simplicity,opengrid,pegboard,insert,rails): f()
