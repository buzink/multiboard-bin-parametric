"""finish.py <prefix> <system>/<bin|round>_<n>...: raw render -> finished, named and checked jpg in the repo of the shape."""
import os,subprocess,sys
from PIL import Image
H=os.path.dirname(os.path.abspath(__file__)); REPO=os.path.abspath(H+'/../..'); ROUND=os.path.dirname(REPO)+'/multiboard-round-tray-parametric'
NAMES={'bin':('cover','mounting-back','before-hanging','grid-fit','sizes'),'holder':('cover','grid-floor','stacking','mounting-back','sizes'),'round':('cover','mounting-back','before-hanging','notch','side','cover-all-sizes')}
for a in sys.argv[2:]:
    key,s=a.split('/'); kind,n=s.split('_'); d=(ROUND if kind=='round' else REPO)+f'/export/listings/{key}/renders/'; os.makedirs(d,exist_ok=True)
    dst=d+f'render-{kind}-{n}-{NAMES[kind][int(n)-1]}.jpg'; subprocess.run([sys.executable,H+'/post.py',f'{REPO}/export/listings/{key}/renders-raw/{sys.argv[1]}{s}.png',dst],check=True)
    im=Image.open(dst); assert im.size==(2400,1800) and '3D render' in im.getexif()[270] and os.path.getsize(dst)<5e6,(dst,im.size)
    print('OK',dst.split('/DEV/')[1],os.path.getsize(dst)//1000,'kB')
