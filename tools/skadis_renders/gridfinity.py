"""Scenes for the Gridfinity holder listing: gridfinity/holder_<1..5>. The holders and trays are the real print
models (export/listings/gridfinity/, made by tools/make_gridfinity_listing.py); the Gridfinity bins in them are
examples, drawn by gridfinity_bins.scad. 1 unit = 1 cm."""
import subprocess
from boards import *
GF=REPO+'/export/listings/gridfinity/'; U=4.2; WALL=.3; SHIFT=.4   # SHIFT: puts the inside floor of a bin at FL, like the printed bins
IDX={(1,1):1,(2,1):2,(3,1):3,(4,1):4,(2,2):5,(3,2):6,(4,2):7}
FILES={'snaps':'4-holders-multiboard-all-sizes','opengrid':'5-holders-opengrid-all-sizes','skadis':'6-holders-skadis-all-sizes'}
def holder(key,w,d):
    p=GF+FILES[key]+'.3mf'; m=fdm('pla_yellow',YEL); n=f'h{key}{w}x{d}'
    o=printed(n,p,IDX[w,d],m) if key=='skadis' else model(n,p,IDX[w,d],m,key); o['units']=(w,d); return o
def tray_(w,d,o,lift=0):
    """The tray above holder o, on the stacking lips of full-height bins."""
    v,f=load(GF+'7-trays-all-sizes.3mf',IDX[w,d]); mn,mx=v.min(0),v.max(0)
    q=add(f'tray{w}x{d}',np.stack([-(v[:,1]-(mn[1]+mx[1])/2),v[:,0]-mx[0],v[:,2]-mn[2]],1)/10,f,fdm('pla_yellow',YEL),32)
    q['hook']=0.0; q['units']=(w,d); q['w']=float((mx[1]-mn[1])/10); q['d']=float((mx[0]-mn[0])/10); q['h']=float((mx[2]-mn[2])/10); q['key']='tray'
    q.location=o.location+Vector((0,0,o['h']+.002+lift)); return q
def gbin(w,d,h,col):
    """A Gridfinity bin; local origin: middle of its back, SHIFT above its underside."""
    p=GF+f'bins/{w}x{d}x{h}.stl'
    if not os.path.exists(p):
        os.makedirs(os.path.dirname(p),exist_ok=True)
        subprocess.run(['/opt/homebrew/bin/openscad','-o',p,'--export-format','asciistl','-D',f'w={w}','-D',f'd={d}','-D',f'h={h}',os.path.dirname(os.path.abspath(__file__))+'/gridfinity_bins.scad'],check=True,capture_output=True)
    v=np.array([[float(q) for q in l.split()[1:]] for l in open(p) if 'vertex' in l])/10; a=d*U-.05
    P=np.stack([-v[:,1],v[:,0]-a/2,v[:,2]-SHIFT],1); o=add(f'g{w}x{d}x{h}{col}',P,[(i,i+1,i+2) for i in range(0,len(P),3)],fdm('pla_'+col,col),32)
    o['hook']=0.0; o['key']='gf'; o['w']=float(w*U-.05); o['d']=float(a); o['h']=float(h*.7+.38-SHIFT); return o
def put(o,g,i,j,floor=WALL,lift=0):
    """Put bin g in holder or tray o: i units from the left, j units from the back."""
    W=o['units'][0]*U; w=g['w']+.05; g.location=o.location+Vector((-W/2+i*U+w/2,-WALL-j*U-.025,floor+SHIFT+.002+lift)); return g
TF=.675   # floor of the tray grid
def small(o): x,y,z=inside(o); return x,y,z,o,o['w']/2-.2,o['d']/2-.2
def F_mk(cols,L=11.8):
    def g(x,y,z,o,rx,ry):
        for i,c in enumerate(cols): a=2*math.pi*i/len(cols)+.5; stand(pen(c,L+(i%3)*.4),(x+.9*math.cos(a),y+.9*math.sin(a),z),(x+1.15*math.cos(a),y+1.15*math.sin(a),z+6),i)
    return g
def F_bt(nx,ny): return grid(lambda i:battery((GRN,'c98a1e')[(i*3)%4==1]),nx,ny,1.5,1.55,.02)
def F_dr(n): return lambda x,y,z,o,rx,ry:[at(dropper(('5a2c10','123a5a')[i%2],(BLK,WHT)[i%2],('OIL','INK')[i%2],8.6,1.4),x+(i-(n-1)/2)*3.4,y,z,0,0,8-14*i) for i in range(n)]
def F_sd(x,y,z,o,rx,ry):
    for i,(c,m,dx,dy) in enumerate(((RED,'PH2',-.75,.55),(BLU,'SL4',.8,.45),(OCH,'T20',0,-.85))): stand(screwdriver(c,11.5+i*.5,6.4,.78,.2,mark=m),(x+dx*.9,y+dy*.8,z),(x+dx*1.05,y+dy*1.05,z+10),i)
TEALC,WHITE,GREY,REDC='1f7f86','e9e6de','4a4f55','c23a28'
def fill3(o,lift=0):
    a=put(o,gbin(1,1,6,TEALC),0,0); b=put(o,gbin(1,1,6,WHITE),1,0); c=put(o,gbin(1,1,6,GREY),2,0); return a,b,c
def holder_1(_):
    """Cover: filled holders on the board, one with a tray and a second layer."""
    board2('snaps')
    o=holder('snaps',4,1); hang2(o,allowed(o,2.5,-1),3)
    g=put(o,gbin(1,1,6,TEALC),0,0); F_sd(*small(g)); g=put(o,gbin(2,1,6,WHITE),1,0); F_bt(4,2)(*small(g)); g=put(o,gbin(1,1,6,REDC),3,0); F_mk((BLU,BLK,GRN,OCH))(*small(g))
    o=holder('snaps',2,1); hang2(o,allowed(o,2.5,-3),19.5)
    g=put(o,gbin(1,1,6,GREY),0,0); g=put(o,gbin(1,1,6,TEALC),1,0); t=tray_(2,1,o)
    g=put(t,gbin(1,1,3,WHITE),0,0,TF); P(S_screw,60,3,170)(*small(g)); g=put(t,gbin(1,1,3,REDC),1,0,TF); P(S_nut,34,5,170)(*small(g))
    o=holder('snaps',2,1); hang2(o,allowed(o,2.5,3),19.5)
    g=put(o,gbin(1,1,6,WHITE),0,0); F_mk((RED,BLU,BLK,TEA),12)(*small(g)); g=put(o,gbin(1,1,6,GREY),1,0); P(S_plug,60,5,170)(*small(g))
    dl(); lo,hi=extent(); cam((-1.2,-3,(lo+hi)/2-.2),(9,-78,34),.80,56,2.8,(0,-5,14))
def holder_2(_):
    """The grid floor: one bin is lifted out."""
    board2('snaps'); o=holder('snaps',3,2); hang2(o,allowed(o,2.5,0),8)
    g=put(o,gbin(1,1,6,WHITE),0,0); F_bt(2,2)(*small(g)); g=put(o,gbin(1,1,6,REDC),0,1); P(S_screw,75,4,170)(*small(g))
    g=put(o,gbin(1,1,6,GREY),2,0); P(S_plug,60,6,170)(*small(g)); put(o,gbin(1,1,6,TEALC),2,1,WALL,5.6)
    z=o.location.z; dl(); camera((-7,-33,z+45),(.2,-5.4,z+3.0),58,5.6,(0,-6,z+3))
def holder_3(_):
    """How it stacks: holder with bins, tray, and bins on the tray, pulled apart."""
    board2('snaps',side=1); o=holder('snaps',2,1); hang2(o,allowed(o,2.5,0),6)
    put(o,gbin(1,1,6,TEALC),0,0); put(o,gbin(1,1,6,WHITE),1,0); t=tray_(2,1,o,3.4)
    put(t,gbin(1,1,3,GREY),0,0,TF,3.0); put(t,gbin(.5,1,3,REDC),1,0,TF,3.0); put(t,gbin(.5,1,3,WHITE),1.5,0,TF,3.0)
    z=o.location.z; dl(); camera((-17,-50,z+19),(0,-3,z+7.4),57,4.5,(0,-4,z+7))
def holder_4(_):
    """The backs: MultiBoard snaps, openGrid snaps and SKADIS hooks."""
    board2('snaps',z0=1.75,h=56); table(0,0)
    for k,x,y,r in(('snaps',-7.6,-30,194),('opengrid',.6,-15,182),('skadis',8.4,-30,168)): o=holder(k,2,1); at(o,x,y,0,0,0,r)
    dl(); camera((-2,-70,32),(.4,-20,2.0),54,4.5,(0,-24,2.5))
def holder_5(_):
    """Sizes on a table."""
    board2('snaps',z0=1.75,h=56); table(0,0)
    for w,d,x,y,r in((3,2,-7.4,-9,-3),(2,2,8.6,-9.5,5),(2,1,-9.6,-25,-7),(1,1,.2,-26,4)): o=holder('snaps',w,d); at(o,x,y,0,0,0,r)
    o=holder('snaps',2,1); t=tray_(2,1,o); bpy.data.objects.remove(o); at(t,9.8,-25,0,0,0,10)
    dl(); camera((-3,-70,40),(.4,-18.5,1.6),52,4.5,(0,-20,2))
def build(name):
    key,s=name.split('/'); reset(); globals()[s](key); return key,s
