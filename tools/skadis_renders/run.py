import sys,os; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from scenes import *
a=sys.argv[sys.argv.index('--')+1:]; pre,w,n=a[0],int(a[1]),int(a[2])
for k in a[3:]:
    reset(); SC[k](); render(f'{OUT}/{pre}{k}.png',w,w*3//4,n); print('DONE',k)
