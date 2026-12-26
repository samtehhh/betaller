# py -3 pano.py cikti/pano.png a.png b.png ...   (yan yana, 380 px genişlikte)
import sys
from PIL import Image
o,*f=sys.argv[1:]; W=380; I=[]
for p in f:
    m=Image.open(p).convert('RGB'); I.append(m.resize((W,int(m.height*W/m.width)),Image.LANCZOS))
n=min(5,len(I)); H=max(i.height for i in I); r=(len(I)+n-1)//n
B=Image.new('RGB',(n*(W+10),r*(H+10)),(70,70,70))
for k,m in enumerate(I): B.paste(m,(k%n*(W+10),k//n*(H+10)))
B.save(o); print(o,B.size)
