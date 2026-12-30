"""Five scenes for the rectangular and five for the round bins, for every mounting system in systems.SYS.
Scene name: <system>/<bin|round>_<1..5>. Contents and colours differ per system (MIXES)."""
from props2 import *
import scenes as K
YEL,ORA,FL=K.YEL,K.ORA,K.FL; inside,ring_c=K.inside,K.ring_c
RED,BLU,GRN,BLK,OCH,TEA,WHT,PUR='c5281c','1f3f94','1a7a45','1b1b1d','e2a516','157a80','e6e3da','6a3a8a'
CB={k:i for i,k in enumerate(SYS)}
def rb(n,key,d,h):
    s=SYS[key]; return model(f'b{n}d{d}h{h}',REPO+f"/export/3mf/bin-{s['tag']}-d{d}-h{h}_small.3mf",n,fdm('pla_yellow',YEL),key)
RF={'81':('h100',8),'61':('h100',6),'141':('h20',14),'111':('h40',11),'51':('h40',5),'31':('h40',3),'N':('h40-notch',11),'91':('h40',9)}
def rr(n,key):
    s=SYS[key]; h,i=RF[n]; return model('r'+n,TRAY+f"/export/3mf/round_tray-v9-{s['rnd']}-{h}_small.3mf",i,fdm('pla_orange',ORA),key)
# ---------- contents: f(x,y,z,o,rx,ry) with the free half sizes of the bin ----------
def box_in(o): x,y,z=inside(o); return x,y,z,o,o['w']/2-.35,o['d']/2-.35
def mid(o): return -.5 if len(o['cx'])%2==0 else 0   # an odd number of fittings hangs in the middle of a cell
def rnd_in(o): x,y,z=ring_c(o); return x,y,z,o,o['w']/2-.35,o['w']/2-.35
def ringset(mk,n,f=.8,lean=.18,h=10,ph=.3,seed=5):
    """n long things leaning outward against the wall."""
    def g(x,y,z,o,rx,ry):
        q=random.Random(seed); it=mk(q)
        r=min(o['h']-.3,h)
        for i,t in enumerate(it):
            a=2*math.pi*i/len(it)+ph; e=f if len(it)<9 else f; stand(t,(x+rx*(e-lean)*math.cos(a+.1),y+ry*(e-lean*.4)*math.sin(a+.1),z),(x+rx*e*math.cos(a),y+ry*e*math.sin(a),z+r),q.uniform(-.5,.5))
    return g
def pens(cols): return ringset(lambda q:[{'p':pen,'m':marker,'c':pencil}[k](c,{'p':14.4,'m':13.2,'c':16.0}[k]+q.uniform(-.5,.5)) for k,c in cols],0,.74,.14,10)
PA=K.MIX; PB=[('c',GRN),('m',OCH),('p',BLK),('c',BLU),('m',RED),('p',TEA),('c',RED),('m',BLK)]; PC=[('m',BLU),('m',RED),('m',GRN),('m',BLK),('m',OCH),('m',PUR),('m',TEA)]
def art(cols): return ringset(lambda q:[artbrush(c,14.5+q.uniform(-.8,1.4),.26+.05*(i%3),('7a4a22','2a211b','c9a06a')[i%3]) for i,c in enumerate(cols)],0,.78,.16,10)
AA=[BLU,RED,BLK,GRN,OCH,BLU,TEA,RED]; AB=[BLK,OCH,BLK,RED,TEA,BLK,WHT]
def tools4(L):   # four things on a rough 4-corner layout, big one at the left back
    def g(x,y,z,o,rx,ry):
        for (mk,dx,dy,tx,ty,s) in L: stand(mk(),(x+dx*rx,y+dy*ry,z),(x+tx*rx,y+ty*ry,z+14),s)
    return g
sd=lambda c,L,h=7.4,r=1.05,m='PH2':(lambda:screwdriver(c,L,h,r,mark=m))
F_pliers=lambda c,a,b:tools4([(lambda:pliers(c,14.4),-.62,.25,-.62,.42,.3),(sd(a,13.4,7.4,1.1,'PZ2'),.12,-.42,.05,-.55,0),(sd(b,14.4,7.8,1.15,'SL6'),.55,.42,.52,.6,.5),(sd(b,12.4,7.0,.95,'PH1'),.80,-.35,.82,-.5,.9)])
F_brush=lambda a,b,c:tools4([(lambda:paintbrush(a,3.6,15.0),-.55,.45,-.58,.55,.12),(lambda:paintbrush('d2a56c',2.4,14.0,'c9a06a'),-.35,-.35,-.42,-.45,-.15),(lambda:paintbrush(b,3.0,14.6),.45,.35,.42,.5,-.1),(lambda:paintbrush(c,1.8,13.0,'c9a06a'),.62,-.45,.70,-.5,.25)])
F_wrench=lambda a:tools4([(lambda:wrench(1.9,15.2),-.54,.60,-.54,.72,.05),(lambda:wrench(1.6,14.2),-.28,.35,-.30,.45,.05),(lambda:wrench(1.3,13.0),.05,.1,.05,.2,.1),(lambda:wrench(1.0,11.6),.32,-.15,.32,-.08,.05),(lambda:wrench(.8,10.4),.56,-.4,.56,-.35,.08),(sd(a,14.0,7.4,1.1,'PH2'),.72,.5,.74,.6,.4)])
F_chisel=lambda a:tools4([(lambda:chisel(2.4,15.2),-.62,.35,-.62,.5,.1),(lambda:chisel(1.8,14.4),-.15,-.25,-.18,-.35,-.1),(lambda:chisel(1.2,14.8),.28,.4,.28,.55,.1),(sd(a,13.2,7.2,1.05,'SL5'),.70,-.25,.72,-.35,.3)])
F_scis=lambda c,a,b:tools4([(lambda:scissors(c,14.8),-.42,.45,-.42,.6,.1),(lambda:marker(a,13.4),.18,-.35,.12,-.45,.4),(lambda:marker(b,13.0),.66,.40,.66,.45,2.6),(lambda:gluestick(b,9.8),.72,-.45,.72,-.45,.2)])
F_torch=lambda c,a:tools4([(lambda:torch(BLK,13.6,c),-.52,.1,-.52,.1,0),(sd(a,13.6,7.4,1.1,'PH2'),.10,.45,.08,.62,.4),(lambda:wrench(1.4,13.4),.42,.1,.42,.25,.1),(sd(a,12.2,6.8,.95,'T20'),.70,-.4,.72,-.5,.1)])
def F_hex(x,y,z,o,rx,ry):
    stand(ruler(15,2.5),(x-.6,y+ry*.78,z),(x-.5,y+ry*.9,z+15))
    for i,(af,L,S) in enumerate(((.8,11.6,3.0),(.6,10.4,2.6),(.5,9.6,2.2),(.4,8.9,1.9),(.3,8.2,1.6))): stand(hexkey(af,L,S),(x-1.4+.1*i,y+1.5-1.1*i,z),(x-1.45+.1*i,y+1.5-1.12*i,z+10),-1.0+.12*i)
def grid(mk,nx,ny,sx,sy,jit=.06,seed=3,rot=360,layers=1,lz=0):
    def g(x,y,z,o,rx,ry):
        q=random.Random(seed)
        for l in range(layers):
            for i in range(nx):
                for j in range(ny): at(mk(i+j*nx+l),x+(i-(nx-1)/2)*sx+q.uniform(-jit,jit),y+(j-(ny-1)/2)*sy+q.uniform(-jit,jit),z+l*lz,0,0,q.uniform(-.5,.5)*rot)
    return g
SPC=[RED,OCH,BLU,GRN,WHT,PUR,TEA,BLK,'d9702b']
F_spool=grid(lambda i:spool(SPC[i%9],5.0,1.22),2,2,3.0,3.0,layers=1); F_spool2=lambda x,y,z,o,rx,ry:(F_spool(x,y,z,o,rx,ry),grid(lambda i:spool(SPC[(i+4)%9],5.0,1.22),2,2,3.0,3.0,.04,8)(x,y,z+5.02,o,rx,ry))
F_batt=grid(lambda i:battery(('c98a1e',GRN,'c98a1e')[i%3]),4,4,1.6,1.65,.03)
F_batt2=lambda x,y,z,o,rx,ry:(F_batt(x,y,z,o,rx,ry),grid(lambda i:battery((GRN,'c98a1e')[(i*7)%2]),4,4,1.6,1.65,.03,9)(x,y,z+5.06,o,rx,ry))
F_batt42=grid(lambda i:battery(('c98a1e',GRN)[(i*3+i//4)%4==1]),4,2,1.62,1.62,.03)
def F_drop(x,y,z,o,rx,ry):
    for i,(dx,dy,c,t,k) in enumerate(((-.50,.45,'5a2c10','OIL',BLK),(.50,.45,'123a5a','INK',BLK),(-.50,-.45,'1d5a34','WAX',WHT),(.50,-.45,'5a2c10','STAIN',BLK))): at(dropper(c,k,t,10.6-(i//2)*1.0,1.55),x+dx*rx,y+dy*ry,z,0,0,(-8,6,10,-12)[i])
def cans(a,b,c=True,T=('SPRAY PAINT','PRIMER')):   # two cans and a glue bottle only fit when they stand zigzag
    def g(x,y,z,o,rx,ry):
        at(spraycan(a[0],a[1],17.0,title=T[0],base=a[2],ink=a[3]),x-rx+2.72,y-ry+2.75,z,0,0,10); at(spraycan(b[0],b[1],16.2,title=T[1],sub='QUICK DRY  400 ml',base=b[2],ink=b[3]),x-rx+8.05,y+ry-2.75,z,0,0,-6)
        at(gluebottle(14.2),x+rx-2.15,y-ry+2.2,z)
    return g
LT=('ecebe6','1c1c1e')
def F_glue(x,y,z,o,rx,ry): # torch, glue and a can
    at(torch(BLK,15.5,OCH),x-5.2,y+.9,z); at(gluebottle(14.4),x-1.75,y-1.3,z,0,0,15); at(spraycan(TEA,TEA,16.6,title='VARNISH',sub='CLEAR  SATIN  400 ml',base='ecebe6',ink='1c1c1e'),x+2.75,y+.9,z,0,0,-5); at(gluestick(RED,11.0),x+5.8,y-2.2,z,0,0,-10)
def F_drops(x,y,z,o,rx,ry):
    for i in range(6): at(dropper(('5a2c10','123a5a','1d5a34')[i%3],(BLK,WHT)[i%2],('OIL','INK','WAX','STAIN','DYE','SOAP')[i],15.6-(i%2)*1.2,1.75),x+(i%3-1)*rx*.66,y+(.5 if i<3 else -.5)*ry,z,0,0,(i*37)%30-15)
def P(mk,n,seed=3,fr=200):
    """Loose parts, dropped with physics. The result is kept in export/listings/piles/, so checks and renders use the same pile."""
    def g(x,y,z,o,rx,ry):
        global R0; import inspect,hashlib,props
        h=hashlib.md5((o.name+o['key']+repr((n,seed,fr))+''.join(inspect.getsource(f) for f in mk)+inspect.getsource(pile)+repr(o.data.vertices[0].co[:])).encode()).hexdigest()[:12]; p=REPO+f'/export/listings/piles/{h}.npy'
        M=Matrix.Translation(o.location)
        if os.path.exists(p):
            rr=random.Random(seed); pr=[f() for f in mk]
            for t in np.load(p):
                q=pr[int(t[0])].copy(); C.scene.collection.objects.link(q); m=Matrix(t[1:].reshape(4,4).tolist()); q.matrix_world=M@m; B=[m@v.co for v in q.data.vertices]
                if any(abs(v.x)>o['w']/2-.05 or v.y>-.05 or v.y<-o['d']+.05 or (o.name[0]=='r' and v.z>o['h']-.2 and math.hypot(v.x,v.y+o['d']-o['w']/2)>o['w']/2-.05) for v in B): bpy.data.objects.remove(q)   # hangs over the rim
            for q in pr: bpy.data.objects.remove(q)
            return
        obs=pile(o,mk,n,x,y,rx*.72,ry*.6,z+1.2,seed,fr); me=[]; W=[]; I=M.inverted()
        for q in list(obs):
            m=I@q.matrix_world; c=m@(sum((Vector(v) for v in q.bound_box),Vector())/8); inb=abs(c.x)<o['w']/2 and -o['d']<c.y<0 and .2<c.z<o['h']+1.5
            if not inb: bpy.data.objects.remove(q); continue
            if q.data.name not in me: me.append(q.data.name)
            W.append((q,m))
        # leftovers that ended up in a wall go out
        t=tree(o); keep=[]
        for q,m in W:
            b=BVH.FromPolygons([m@v.co for v in q.data.vertices],[f.vertices[:] for f in q.data.polygons]); hit=[i for i,j in t.overlap(b) if t and max((o.data.vertices[v].co.z for v in o.data.polygons[i].vertices))>FL+.02]
            if hit and any((m@v.co).z>FL+.45 for v in q.data.vertices): bpy.data.objects.remove(q); continue
            keep.append((q,m))
        pr=[f() for f in mk]; key=[(len(f.data.vertices),round(max(v.co.z for v in f.data.vertices),3),f.data.materials[0].name) for f in pr]
        for f in pr: bpy.data.objects.remove(f)
        os.makedirs(os.path.dirname(p),exist_ok=True); np.save(p,np.array([[key.index((len(q.data.vertices),round(max(v.co.z for v in q.data.vertices),3),q.data.materials[0].name))]+[v for r in m for v in r] for q,m in keep]))
        print('PILE',o.name,'kept',len(keep),'of',n)
        for q,m in keep: bpy.data.objects.remove(q)
        g(x,y,z,o,rx,ry)
    return g
S_screw=[screw,lambda:screw(2.8,.19),lambda:screw(1.7,.16)]; S_nut=[nut,bolt,lambda:nut(.8,.4,.25),lambda:bolt(1.5,.2,.7)]; S_plug=[lambda:wallplug(RED),lambda:wallplug('8d8d88',2.6,.26),lambda:wallplug(RED,3.2,.32)]; S_plugb=[lambda:wallplug(BLU),lambda:wallplug(OCH,2.6,.27)]
S_marb=[lambda:marble(BLU),lambda:marble(GRN),lambda:marble(RED,.58),lambda:marble(OCH),lambda:marble(WHT,.6)]; S_batt=[lambda:battery1('c98a1e',4.45,.52),lambda:battery1(GRN,4.45,.52)]
# round trays
T_keys=lambda x,y,z,o,rx,ry:K.tray(o); T_tapes=lambda x,y,z,o,rx,ry:K.tapes(o); T_coffee=lambda x,y,z,o,rx,ry:K.coffee(o)
def T_cable(c,R=3.75): return lambda x,y,z,o,rx,ry:at(cable(c,R,18),x,y,z+.02,0,0,25)
def T_tea(n,r,c='efe9da',r0=1.9,layers=1):
    def g(x,y,z,o,rx,ry):
        for l in range(layers):
            for i in range(n): a=2*math.pi*i/n+.35+l*.5; at(tealight(c,r0),x+r*math.cos(a),y+r*math.sin(a),z+l*1.86,0,0,i*40)
        if n>5: at(tealight(c,r0),x,y,z)
    return g
def T_sew(x,y,z,o,rx,ry):
    for i in range(7): a=2*math.pi*i/7+.2; at(spool(SPC[i],4.4,1.25),x+4.9*math.cos(a),y+4.9*math.sin(a),z,0,0,i*50)
    at(tape(2.0,1.2,1.9,OCH),x,y,z)
def T_batt(x,y,z,o,rx,ry):
    q=random.Random(4); n=0
    for i,(dx,dy) in enumerate([(math.cos(a)*5.2,math.sin(a)*5.2) for a in np.linspace(0,2*math.pi,14,endpoint=False)]+[(math.cos(a)*3.0,math.sin(a)*3.0) for a in np.linspace(.2,6.48,8,endpoint=False)]): at(battery((GRN,'c98a1e')[i%5==0]),x+dx,y+dy,z,0,0,q.uniform(-40,40))
def T_drops(x,y,z,o,rx,ry):
    for i in range(6): a=2*math.pi*i/6+.25; at(dropper(('5a2c10','123a5a','1d5a34')[i%3],BLK,('OIL','INK','WAX','STAIN','DYE','SOAP')[i],8.6,1.45),x+3.15*math.cos(a),y+3.15*math.sin(a),z,0,0,(i*47)%40-20)
def T_twotapes(c1,c2): return lambda x,y,z,o,rx,ry:(at(tape(5.0,3.8,2.0,c1),x,y,z),at(tape(4.8,3.8,1.6,c2),x+.1,y-.12,z+2.01,0,0,35),at(gluestick(BLU,3.6,1.2),x+.9,y+1.6,z) if 0 else at(tape(2.6,1.4,2.6,BLK),x,y,z))
R_scis=lambda c,a,b:lambda x,y,z,o,rx,ry:(stand(scissors(c),(x-.3,y+.7,z),(x-.5,y+1.0,z+16),.12),stand(screwdriver(a,13.2,6.6,.85,.2,mark='PH0'),(x+1.0,y-1.3,z),(x+1.2,y-1.45,z+13)),stand(screwdriver(b,12.6,6.4,.8,.2,mark='T10'),(x-1.0,y-1.2,z),(x-1.2,y-1.4,z+13),.6))
R_torch=lambda c:lambda x,y,z,o,rx,ry:at(torch(BLK,15.5,c),x,y,z,0,0,0)
R_brush=lambda a,b:lambda x,y,z,o,rx,ry:(stand(paintbrush(a,2.6,16.0),(x-.9,y+.7,z),(x-1.1,y+1.0,z+14),.15),stand(paintbrush('d2a56c',2.0,14.6,'c9a06a'),(x+1.1,y+.3,z),(x+1.3,y+.3,z+14),-.3),stand(artbrush(b,15.2,.3),(x-.2,y-1.6,z),(x-.2,y-2.0,z+13)))
R_wrench=lambda x,y,z,o,rx,ry:[stand(wrench(a,L),(x+dx,y+dy,z),(x+dx*1.05,y+dy*1.25,z+12),s) for a,L,dx,dy,s in((1.5,16.2,-.5,1.5,.1),(1.25,14.8,.4,.55,-.1),(1.0,13.4,-.4,-.4,.1),(.8,12.2,.3,-1.4,-.1))]
P7=[('p',BLU),('m',RED),('c',OCH),('p',BLK),('m',GRN),('c',BLU)]
# key: rect L,T,M,N,S  -  round 81,141,61,111,51,notch, notch close-up
W='e6e3da'
MIXES={
 'snaps':         ((cans((BLU,BLU)+LT,('b3231b',BLK,'a3231b','efede6')),pens(PA),F_pliers('c22a1c','e0581a','20428c'),F_hex,P(S_screw,190)),(pens(PA),T_keys,R_scis(RED,'e0a012','1f7a4a'),T_tapes,P(S_nut,100,5,170),T_coffee)),
 'pegclicks':     ((F_glue,art(AA),F_brush(RED,TEA,BLU),F_drop,P(S_nut,150,8)),(art(AA),T_sew,R_brush(TEA,RED),T_drops,P(S_screw,75,6,170),T_twotapes('d8bf86','2467b0'))),
 'opengrid':      ((F_drops,pens(PB),F_scis(TEA,RED,BLU),F_batt2,P(S_plug,120)),(pens(PC),T_batt,R_torch(OCH),T_cable(W),P(S_plug,60,5,170),T_tea(5,3.1,r0=1.7,layers=2))),
 'pegboard':      ((cans((GRN,GRN)+LT,(OCH,OCH)+LT,True,('GREEN','YELLOW')),art(AB),F_wrench(RED),F_hex,P(S_nut,150)),(R_wrench,T_keys,art([BLU,RED,BLK,OCH,GRN]),T_tapes,P(S_screw,75,5,170),T_cable(BLK))),
 'multibin':      ((cans(('c9521a','c9521a')+LT,(BLK,BLK)+LT,True,('ORANGE','MATT BLACK')),pens(PC),F_chisel(BLU),F_spool2,P(S_plugb,120)),(pens(PB),T_tea(7,4.8),R_scis(BLU,'c22a1c','20428c'),T_cable(RED),P(S_plugb,60,5,170),T_drops)),
 'multiconnect':  ((F_drops,art(AA[::-1]),F_torch(OCH,GRN),F_batt2,P(S_nut,150,6)),(art(AB),T_batt,R_torch(RED),T_twotapes('9a2a20','d8bf86'),P(S_nut,100,7,170),T_coffee)),
 'screws':        ((F_glue,pens(PB[::-1]),F_wrench('20428c'),F_drop,P(S_plug,120,5)),(pens(PA[::-1]),T_sew,R_brush(BLU,BLK),T_drops,P(S_screw,75,8,170),T_cable(W))),
 'snaps-original':((cans((BLK,'b3231b')+LT,(TEA,TEA)+LT,True,('LACQUER','UNDERCOAT')),pens(PC[::-1]),F_brush(BLU,OCH,RED),F_spool2,P(S_screw,190,9)),(R_wrench,T_keys,R_torch(BLU),T_cable(W),P(S_plugb,60,5,170),T_twotapes('2467b0','d8bf86'))),
 'pegs-original': ((F_drops,pens(PA[::-1]),F_scis(RED,GRN,OCH),F_hex,F_batt42),(pens(PC[::-1]),T_batt,R_scis(GRN,'c22a1c','1b1b1d'),T_tapes,P(S_nut,100,9,170),T_tea(5,3.1,r0=1.7,layers=2))),
 'pushfit':       ((F_glue,art(AB[::-1]),F_pliers('20428c','c22a1c','1f7a4a'),F_wrench(OCH),P(S_plugb,150,7)),(art(AA[::-1]),T_tea(7,4.8,'d98f7a'),R_brush(RED,BLU),T_twotapes('d8bf86',GRN),P(S_plug,60,8,170),T_coffee)),
}
def allowed(o,x,want):
    """Nearest centre (in pitches) to want where every fitting of the bin meets a hole."""
    if SYS[o['key']]['cell'] is None: return want
    p=SYS[o['key']]['pitch']; ok=[u/2 for u in range(-24,25) if all(abs((u/2*p+c)/p-round((u/2*p+c)/p))<.03 for c in o['cx'])]; return min(ok,key=lambda u:abs(u-want))
def dl(side=0):
    if side==1: daylight(side=1)
    else: daylight()
def cam(t,off,k,mm,f,foc): camera(tuple(a+b*k for a,b in zip(t,off)),t,mm,f,foc)
def extent():
    """Lowest and highest point of bins and contents, to frame the group."""
    C.view_layer.update(); Z=[(o.matrix_world@Vector(c)).z for o in C.scene.objects if o.type in('MESH','CURVE') and not o.hide_render and o.name.split('.')[0] not in('wall','side','cell','rail','plug','plugh','wscrew') and not o.name.startswith('ins_') for c in o.bound_box]; return min(Z),max(Z)
def bin_1(key):
    board2(key); p=SYS[key]['pitch']; L,T,M,N,S5=MIXES[key][0]; mir=-1 if CB[key]%2 else 1; f=p/2.5
    if key=='pushfit': row=((-4,4,80,70,M),(0,4,80,70,N),(4,4,40,40,S5)); top=((-3,6,80,100,L),(4,4,80,70,T)); w=30
    else: row=((-3,4,80,70,M),(.5,3,80,70,N),(3.5,3,40,40,S5)); top=((-2,6,80,100,L),(3.5,3,80,70,T)); w=25*f
    for zb,R in((1.2,row),(19.2*(1 if f==1 else 1.03),top)):
        for u,n,d,h,fill in R: o=rb(n,key,d,h); hang2(o,mir*u,zb); fill(*box_in(o))
    lo,hi=extent(); dl(); cam((0,-3,(lo+hi)/2-1.1),(7*mir,-84,18),max(w/25*.96,(hi-lo)/35),54,2.6,(0,-8.4,15))
def bin_2(key):
    board2(key,z0=.75+1.0,h=56) if SYS[key]['cell'] else board2(key); table(0,0); o=rb(4,key,80,70); at(o,1,-31,0,0,0,205)
    dl(); camera((-7,-66,21),(.3,-24.5,4.2),58,2.0,(1.5,-24,4))
def bin_3(key):
    board2(key,side=1); o=rb(4,key,80,70); rail=bool(SYS[key].get('rail')); hang2(o,-1,7,3.6,2.4 if rail else .5)
    x,z=o.location.x,o.location.z-(1.9 if rail else 0); dl(); camera((x-41,-6.6,z+15),(x-1.0,-5.2,z+4.2),57 if rail else 63,4.5,(x-5.0,-3.2,z+4.5))
def bin_4(key):
    board2(key); L,T,M,N,S5=MIXES[key][0]; q=((-4,4,80,70,M),(0,4,80,70,N),(4,4,40,40,S5)) if key=='pushfit' else ((-3,4,80,70,M),(.5,3,80,70,N),(3.5,3,40,40,S5)); mir=-1 if CB[key]%2 else 1; w=30 if key=='pushfit' else 10*SYS[key]['pitch']
    z=7
    for u,n,d,h,fill in q: o=rb(n,key,d,h); hang2(o,mir*u,z); z=o.location.z; fill(*box_in(o))
    dl(); cam((0,-3,z+5.4),(.5*mir,-66,7),w/25.5,55,2.8,(0,-8.6,z+4))
def bin_5(key):
    board2(key,z0=.75+1.0,h=56) if SYS[key]['cell'] else board2(key); table(0,0); s,m,l=rb(3,key,40,40),rb(4,key,80,70),rb(6,key,80,100); f=SYS[key]['pitch']/2.5
    at(s,-14.5*f,-19,0,0,0,-12); at(m,-1.5*f,-19.5,0,0,0,-6); at(l,16.0*f,-18.5,0,0,0,4); dl(); cam((1.8,-22,4.2),(-8.8,-76,30.5),f,56,2.6,(0,-27,5))
def round_1(key,F=None,mir=0):
    board2(key); p=SYS[key]['pitch']; F=F or MIXES[key][1]; mir=mir or (-1 if CB[key]%2 else 1); big=p>2.6
    lay=((('81',-5.1),('141',0),('61',5)),(('111',-4.5 if not big else -3.5),('51',0),('N',4.5 if not big else 3.5))); fill=dict(zip(('81','141','61','111','51','N'),F))
    if key=='screws': lay=(lay[0][:2]+(('81',5.2),),(('111',-4.5),('91',0),('N',4.5))); fill['91']=F[4]
    for zb,R in((15.4,lay[0]),(4.0,lay[1])):
        for j,(n,u) in enumerate(R):
            o=rr(n,key); 
            if key=='screws' and zb>10 and j==2: o.name='r81b'
            hang2(o,allowed(o,p,u*mir) if n in('81','141') else mir*u,zb); (F[2] if o.name=='r81b' else fill[n])(*rnd_in(o))
    lo,hi=extent(); dl(); cam((0,-4,(lo+hi)/2-1.0),(6*mir,-84,23),max(1.0 if not big else 1.05,(hi-lo)/31),59,2.5,(0,-10,13))
def round_6(key):
    """Cover of the listing with all sizes (2726352): the group of round_1 with other contents."""
    round_1(key,(pens(PB),T_sew,R_scis(TEA,'c22a1c','20428c'),T_drops,P(S_screw,75,5,170),T_tea(5,3.1,r0=1.7,layers=2)),1)
def round_2(key):
    board2(key,z0=.75+1.0,h=56) if SYS[key]['cell'] else board2(key); table(0,0); o=rr('111',key); at(o,1.5,-26,0,0,0,203); dl(); camera((-8,-62,19),(.2,-22.5,2.4),58,2.0,(1.8,-24,3))
def round_3(key):
    board2(key,side=1); o=rr('111',key); rail=bool(SYS[key].get('rail')); hang2(o,mid(o),10,3.4,1.9 if rail else .5); x,z=o.location.x,o.location.z-(1.6 if rail else 0); dl(); camera((x-40,-6.2,z+14.5),(x-1.0,-6.0,z+1.8),55 if rail else 59,4.5,(x-2.9,-3.0,z+2.5))
def round_4(key):
    board2(key); o=rr('N',key); hang2(o,.5,11); x,z=o.location.x,o.location.z; MIXES[key][1][5](*rnd_in(o)); dl(); camera((x+8,-44,z+15.6),(x,-6,z+2.6),58,2.2,(x,-12,z+3))
LOW=('opengrid','multibin','snaps-original')   # their lead lies below the rim, invisible from the side
def round_5(key):
    board2(key,side=-1); o=rr('111',key); hang2(o,mid(o),13); x,z=o.location.x,o.location.z; (T_drops if key in LOW else MIXES[key][1][3])(*rnd_in(o)); dl(1); camera((x+48,-15,z+9.4),(x+1,-4.6,z+2.4),62,2.8,(x+5.4,-5,z+2.4))
def build(name):
    """'<system>/<bin|round>_<n>'"""
    key,s=name.split('/'); reset(); globals()[s](key); return key,s
