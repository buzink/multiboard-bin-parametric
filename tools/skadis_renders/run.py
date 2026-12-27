"""blender -b --factory-startup -P run.py -- <prefix> <width> <samples> <scene>...
Scene: a SKADIS scene of scenes.py (bin_1_cover) or <system>/<bin|round>_<1..5> of boards.py. The raw image goes to export/listings/<system>/renders-raw/."""
import sys,os; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from scenes import *
a=sys.argv[sys.argv.index('--')+1:]; pre,w,n=a[0],int(a[1]),int(a[2])
for k in a[3:]:
    if '/' in k: B=__import__('gridfinity' if k.startswith('gridfinity/') else 'boards'); key,s=B.build(k); p=f'{REPO}/export/listings/{key}/renders-raw/{pre}{s}.png'
    else: reset(); SC[k](); p=f'{OUT}/{pre}{k}.png'
    os.makedirs(os.path.dirname(p),exist_ok=True); render(p,w,w*3//4,n); print('DONE',k,flush=True)
