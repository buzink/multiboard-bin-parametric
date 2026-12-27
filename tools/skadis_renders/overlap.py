"""Report intersecting meshes between bins and everything else in the hanging scenes."""
import sys,os; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from scenes import *
from mathutils.bvhtree import BVHTree
for k in sys.argv[sys.argv.index('--')+1:]:
    reset(); SC[k](); dg=bpy.context.evaluated_depsgraph_get(); T={}
    for o in bpy.context.scene.objects:
        if o.type!='MESH' or o.name in('wall','side'): continue
        e=o.evaluated_get(dg); m=e.to_mesh(); T[o.name]=(BVHTree.FromPolygons([o.matrix_world@v.co for v in m.vertices],[p.vertices[:] for p in m.polygons]),'hook' in o,[o.matrix_world@p.center for p in m.polygons],o.matrix_world.translation.z,[max((o.matrix_world@m.vertices[v].co).z for v in p.vertices) for p in m.polygons]); e.to_mesh_clear()
    n=[a for a in T if T[a][1]]; print('CHECK',k,'bins',n)
    for a in n:
        for b in T:
            if a!=b and not(T[b][1] and b<a):
                h=T[a][0].overlap(T[b][0])
                w=[j for i,j in h if T[b][4][j]>T[a][3]+FL+.5 and min(T[a][4][i],99)>T[a][3]+FL+.05]
                if w and not T[b][1]: print('WALL',k,a,b,len(w),'height above floor %.1f'%max(T[b][2][j].z-T[a][3]-FL for j in w))
                if T[b][1] and h: print('BINS',k,a,b,len(h))
