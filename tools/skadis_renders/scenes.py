import sys,os; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from props import *
OUT=REPO+'/export/listings/skadis/renders-raw'
YEL,ORA='FBC400','FF4A00'
W1,W2,W3,W4,W5=BIN+'1-bin-hooks_skadis-medium.3mf',BIN+'2-bin-hooks_skadis-small.3mf',BIN+'3-bin-hooks_skadis-large.3mf',BIN+'4-bin-hooks_skadis-all-widths-d80-h70.3mf',None
def B(n): 
    m=fdm('pla_yellow',YEL)
    return {'M':lambda:printed('M',W1,1,m),'S':lambda:printed('S',W2,1,m),'L':lambda:printed('L',W3,1,m),'34':lambda:printed('34',W4,1,m),'74':lambda:printed('74',W4,2,m)}[n]()
def RB(n):
    m=fdm('pla_orange',ORA); f={'81':('h100',8),'61':('h100',6),'141':('h20',14),'111':('h40',11),'51':('h40',5),'N':('h40-notch',11)}[n]
    return printed(n,RND+f[0]+'_small.3mf',f[1],m)
FL=.3  # floor thickness
def inside(o): # centre of the bin floor in world space
    p=o.location; return p.x,p.y-o['d']/2,p.z+FL
def fill_M(o):
    x,y,z=inside(o)
    stand(pliers('c22a1c',15.2),(x-2.9,y+.8,z),(x-3.0,y+1.6,z+15),.35)
    stand(screwdriver('e0581a',13.6,7.6,1.15,mark='PZ2'),(x+.4,y-1.4,z),(x+.2,y-2.2,z+14))
    stand(screwdriver('20428c',14.6,8.0,1.25,mark='SL6'),(x+2.5,y+1.6,z),(x+2.4,y+2.6,z+15),.5)
    stand(screwdriver('20428c',12.4,7.2,1.0,mark='PH1'),(x+3.9,y-1.6,z),(x+4.4,y-2.3,z+13),.9)
def fill_34(o):
    x,y,z=inside(o)
    stand(ruler(15,2.5),(x,y+3.2,z),(x+.12,y+3.6,z+15))
    for i,(af,L,S) in enumerate(((.8,11.6,3.0),(.6,10.4,2.6),(.5,9.6,2.2),(.4,8.9,1.9),(.3,8.2,1.6))):
        stand(hexkey(af,L,S),(x-.7+.1*i,y+1.6-1.1*i,z),(x-.75+.1*i,y+1.6-1.12*i,z+10),-1.15+.12*i)
def fill_S(o,n=160):
    x,y,z=inside(o); pile(o,[screw,lambda:screw(2.8,.19),lambda:screw(1.7,.16)],n,x,y,2.6,1.0,z+1.2,3,240)
def fill_L(o):
    x,y,z=inside(o)
    at(spraycan('1d5f9a','1d5f9a'),x-4.9,y+.6,z,0,0,12); at(spraycan('b3231b','1d1d1f',16.4,title='PRIMER',sub='QUICK DRY  400 ml',base='a3231b',ink='efede6'),x+.55,y+.9,z,0,0,-6); at(gluebottle(14.2),x+5.4,y+.4,z)
def fill_pens(o,cols,rx,ry,seed=2):
    x,y,z=inside(o); r=random.Random(seed); n=len(cols)
    for i,(k,c) in enumerate(cols):
        a=2*math.pi*i/n+.3; q=1 if i<n-0 else 0
        bx,by=x+rx*.80*math.cos(a+.10),y+ry*.80*math.sin(a+.10); tx,ty=x+rx*1.0*math.cos(a),y+ry*1.0*math.sin(a)
        L=r.uniform(-.5,.6); o2={'p':lambda:pen(c,14.4+L),'m':lambda:marker(c,13.2+L),'c':lambda:pencil(c,16.2+L)}[k]()
        stand(o2,(bx,by,z),(tx,ty,z+10.2),r.uniform(0,6))
MIX=[('m','c5281c'),('p','1f3f94'),('m','1a7a45'),('c','e2a516'),('m','1d5fae'),('p','1b1b1d'),('m','1b1b1d'),('c','b3231b'),('p','c5281c')]
def _finish(name,**k): render(f'{OUT}/{name}.png',**k)

SC={}
def scene(f): SC[f.__name__]=f; return f
def ring_c(o): p=o.location; return p.x,p.y-(o['d']-o['w']/2),p.z+FL
def drop(*names): # physics leftovers that ended up inside a wall
    for n in names: bpy.data.objects.remove(bpy.data.objects[n],do_unlink=True)
@scene
def bin_1_cover():
    board(); b={n:B(n) for n in('M','34','S','L','74')}
    hang(b['M'],-6,1); hang(b['34'],2,1); hang(b['S'],8,1); hang(b['L'],-6,9); hang(b['74'],8,9)
    fill_M(b['M']); fill_34(b['34']); fill_S(b['S']); drop('screw.138'); fill_L(b['L']); fill_pens(b['74'],MIX,3.1,3.3)
    daylight(); camera((8,-80,33),(-1,-3,16),54,2.4,(-1,-8.4,14))
@scene
def bin_2_hooks():
    board(z0=.75+1.0,h=56); table(0,0); o=B('M'); at(o,1,-31,0,0,0,205)
    daylight(); camera((-7,-66,21),(.3,-24.5,4.4),56,2.0,(1.5,-24,4))
@scene
def bin_3_mounting():
    board(side=1); o=B('M'); hang(o,-2,5); o.location.y-=1.7; o.location.z+=.6
    daylight(); camera((-43,-15.5,21),(-3.6,-4.2,12.2),58,3.6,(-7.5,-1.2,13))
@scene
def bin_4_grid_fit():
    board(); b={n:B(n) for n in('M','34','S')}
    hang(b['M'],-6,5); hang(b['34'],2,5); hang(b['S'],8,5); fill_M(b['M']); fill_34(b['34']); fill_S(b['S']); drop('screw.009')
    daylight(); camera((.5,-66,20),(0,-3,14.6),55,2.8,(0,-8.6,12))
@scene
def bin_5_sizes():
    board(z0=.75+1.0,h=56); table(0,0); s,m,l=B('S'),B('M'),B('L')
    at(s,-14.5,-19,0,0,0,-12); at(m,-1.0,-19.5,0,0,0,-6); at(l,17.2,-18.5,0,0,0,4)
    daylight(); camera((-7,-96,34),(2.6,-22,4.2),54,2.6,(0,-27,5))
@scene
def round_1_cover():
    board(); b={n:RB(n) for n in('81','141','61','111','51','N')}
    hang(b['81'],-14,7); hang(b['141'],0,7); hang(b['61'],14,7); hang(b['111'],-10,2); hang(b['51'],0,2); hang(b['N'],10,2)
    x,y,z=ring_c(b['81']); r_pens(b['81'],MIX,3.0)
    x,y,z=ring_c(b['61']); stand(scissors(),(x-.3,y+.7,z),(x-.5,y+1.0,z+16),.12)
    stand(screwdriver('e0a012',13.2,6.6,.85,.2,mark='PH0'),(x+1.0,y-1.3,z),(x+1.2,y-1.45,z+13)); stand(screwdriver('1f7a4a',12.6,6.4,.8,.2,mark='T10'),(x-1.0,y-1.2,z),(x-1.2,y-1.4,z+13),.6)
    tray(b['141']); tapes(b['111']); coffee(b['N'])
    x,y,z=ring_c(b['51']); pile(b['51'],[nut,bolt,lambda:nut(.8,.4,.25),lambda:bolt(1.5,.2,.7)],105,x,y,1.5,1.5,z+1,5,170); drop('nut.026')
    daylight(); camera((6,-86,37),(0,-4,15),61,2.4,(0,-10,12))
def r_pens(o,cols,r):
    x,y,z=ring_c(o); q=random.Random(7); n=len(cols)
    for i,(k,c) in enumerate(cols):
        a=2*math.pi*i/n+.2; L=q.uniform(-.5,.6); t={'p':lambda:pen(c,14.4+L),'m':lambda:marker(c,13.2+L),'c':lambda:pencil(c,16.2+L)}[k]()
        stand(t,(x+r*.72*math.cos(a+.1),y+r*.72*math.sin(a+.1),z),(x+r*1.05*math.cos(a),y+r*1.05*math.sin(a),z+10.2),q.uniform(0,6))
def tray(o):
    x,y,z=ring_c(o)
    at(ring(1.2),x-3.3,y-1.2,z+.12); at(key(),x-3.0,y-3.4,z+.10,0,0,12); at(key(True),x-3.5,y-2.6,z+.29,0,2,-38); at(key(),x-4.4,y-1.6,z+.12,0,0,75)
    br=metal('coinb',(.52,.40,.19),.33); si=metal('coins',(.55,.54,.51),.3); cu=metal('coinc',(.45,.20,.10),.35)
    for (dx,dy,dz,r,h,m,t),mk in zip(((3.0,-2.6,0,1.16,.23,si,0),(4.9,-1.0,0,1.11,.21,br,0),(3.7,-1.6,.235,.99,.19,br,4),(2.4,-4.7,0,.94,.17,cu,0),(4.5,1.6,0,1.21,.24,br,0),(2.6,.3,0,.81,.17,cu,0)),('1','20','10','5','50','2')): at(coin(r,h,m,mk),x+dx,y+dy,z+dz,t,0,r*37-30)
    at(earbud_case(),x-.6,y+5.0,z+1.075,90,0,8)
def tapes(o):
    x,y,z=ring_c(o); at(tape(5.1,3.8,2.4,'d8bf86'),x,y,z); at(tape(4.6,3.1,1.9,'2467b0'),x+.25,y-.2,z+2.41,0,0,30); at(tape(2.7,1.5,1.9,'121214','2a2a2c',.35),x+.1,y+.3,z+.01)
def coffee(o):
    x,y,z=ring_c(o); at(filters(),x,y,z+.02)
@scene
def round_2_hooks():
    board(z0=.75+1.0,h=56); table(0,0); o=RB('111'); at(o,1.5,-26,0,0,0,203)
    daylight(); camera((-8,-62,19),(.2,-22.5,2.6),58,2.0,(1.8,-24,3))
@scene
def round_3_mounting():
    board(side=1); o=RB('111'); hang(o,-2,6); o.location.y-=1.7; o.location.z+=.6
    daylight(); camera((-41,-15,24),(-3.0,-5.4,12.6),60,3.6,(-4.5,-1.2,13))
@scene
def round_4_notch():
    board(); o=RB('N'); hang(o,0,7); coffee(o); daylight(); camera((8,-44,27),(0,-6,14.0),58,2.2,(0,-12,14.4))
@scene
def round_5_side():
    board(side=-1); o=RB('111'); hang(o,-2,8); tapes(o); daylight(side=1); camera((46,-15,23),(-1,-4.6,16.0),62,2.8,(3.4,-5,16))
