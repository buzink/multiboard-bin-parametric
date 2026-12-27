"""Stop on contents that run through a bin wall, into the board or through each other, and on bins that touch each other.
blender -b --factory-startup -P overlap.py -- <scene>...   (scene names as in run.py)"""
import sys,os; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from scenes import *
from mathutils.bvhtree import BVHTree
import time
SKIP=('wall','side','plug','plugh'); PILE=('screw','nut','bolt','wp','marble','bat1')   # physics keeps loose parts apart
bad=0
def root(o):
    while o.parent: o=o.parent
    return o.name
for k in sys.argv[sys.argv.index('--')+1:]:
    t0=time.time()
    if '/' in k: __import__('gridfinity' if k.startswith('gridfinity/') else 'boards').build(k)
    else: reset(); SC[k]()
    print('BUILT',k,'%.0f s'%(time.time()-t0),flush=True)
    bpy.context.view_layer.update(); dg=bpy.context.evaluated_depsgraph_get(); T={}
    for o in bpy.context.scene.objects:
        n=o.name.split('.')[0]
        if o.type not in('MESH','CURVE') or n in SKIP or n in('board','cell') or o.hide_render: continue
        e=o.evaluated_get(dg); m=e.to_mesh(); V=[o.matrix_world@v.co for v in m.vertices]
        T[o.name]=dict(t=BVHTree.FromPolygons(V,[p.vertices[:] for p in m.polygons]),bin='hook' in o,c=[o.matrix_world@p.center for p in m.polygons],z=o.matrix_world.translation.z,top=[max(V[v].z for v in p.vertices) for p in m.polygons],lo=Vector([min(v[i] for v in V) for i in range(3)]),hi=Vector([max(v[i] for v in V) for i in range(3)]),root=root(o),kind=n); e.to_mesh_clear()
    B=[a for a in T if T[a]['bin']]; msg=[]; near=lambda p,q:all(p['lo'][i]<=q['hi'][i] and q['lo'][i]<=p['hi'][i] for i in range(3))
    for a in B:
        A=T[a]
        for b,Q in T.items():
            if a==b or (Q['bin'] and b<a) or not near(A,Q): continue
            if Q['kind'] in('rail','wscrew') or Q['kind'].startswith('ins_'): continue   # checked by hang2()
            h=A['t'].overlap(Q['t'])
            if Q['bin']:
                if h and min(min(A['hi'][i],Q['hi'][i])-max(A['lo'][i],Q['lo'][i]) for i in range(3))>.005: msg.append(('BINS',a,b,len(h)))   # flush bins share a plane
                continue
            w=[j for i,j in h if Q['top'][j]>A['z']+FL+.5 and min(A['top'][i],99)>A['z']+FL+.05]
            if w: msg.append(('WALL',a,b,len(w),'height above floor %.1f'%max(Q['c'][j].z-A['z']-FL for j in w)))
    L=[x for x in T if not T[x]['bin'] and T[x]['kind'] not in('rail','wscrew') and not T[x]['kind'].startswith('ins_')]
    for i,a in enumerate(L):
        A=T[a]
        if B and '_1' in k or '_4' in k:
            if A['hi'].y>-.01 and A['lo'].y<1: msg.append(('BOARD',a,'%.2f'%A['hi'].y))
        for b in L[i+1:]:
            Q=T[b]
            if Q['root']==A['root'] or {A['root'].split('.')[0],Q['root'].split('.')[0]}<={'kr','key','coing'} or (A['kind'] in PILE and Q['kind'] in PILE) or not near(A,Q): continue
            h=A['t'].overlap(Q['t'])
            if len(h)>3: msg.append(('PROPS',A['root']+':'+a,Q['root']+':'+b,len(h)))
    print('CHECK',k,'bins',len(B),'objects',len(T),'problems',len(msg),flush=True); bad+=len(msg)
    for m in msg[:40]: print('  ',*m,flush=True)
print('TOTAL PROBLEMS',bad)
