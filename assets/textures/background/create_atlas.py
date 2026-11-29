from PIL import Image
from math import ceil,log2
import os

images=[]
for i in os.listdir("./"):
	if (not i.endswith(".png")): continue
	images.append(Image.open(i))

size=ceil(log2(len(images)))

out=Image.new("RGBA",(size*1000,size*1000))

i=0
for x in range(size):
	for y in range(size):
		out.paste(images[i],(x*1000,y*1000))
		i+=1
		if (i==len(images)): break
	else:
		continue
	break

out.save("atlas.png")