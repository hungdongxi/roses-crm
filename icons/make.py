# Tạo biểu tượng app đơn giản (hoa hồng cách điệu) bằng Pillow
from PIL import Image, ImageDraw
for s in (180,192,512):
    im=Image.new("RGB",(s,s),"#9b1b30"); d=ImageDraw.Draw(im)
    c=s/2
    for r,col in ((0.36,"#f4d6dc"),(0.27,"#e58fa0"),(0.18,"#c4344f"),(0.09,"#9b1b30")):
        d.ellipse([c-s*r,c-s*r,c+s*r,c+s*r],fill=col)
    im.save(f"icon-{s}.png")
