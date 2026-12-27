"""Mild camera look: vignette and grain. Marks every file as a 3D render in its metadata."""
import sys,random
from PIL import Image,ImageChops,ImageFilter,ImageEnhance
src,dst=sys.argv[1:3]
im=Image.open(src).convert('RGB'); W,H=im.size
im=ImageEnhance.Contrast(ImageEnhance.Color(im).enhance(1.28)).enhance(1.08)
v=Image.radial_gradient('L').resize((W,H)).point([255-int(34*(x/255)**2.2) for x in range(256)])
im=ImageChops.multiply(im,Image.merge('RGB',(v,v,v)))
n=Image.effect_noise((W,H),7).filter(ImageFilter.GaussianBlur(.6)); im=ImageChops.overlay(im,Image.merge('RGB',(n,n,n)))
ex=im.getexif(); ex[270]='3D render (Blender Cycles) of the actual print model. Not a photograph.'; ex[305]='Blender 5.1.1'
im.save(dst,quality=93,subsampling=0,exif=ex)
