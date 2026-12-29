from PIL import Image, ImageDraw, ImageFont, ImageFilter
import math, pathlib
OUT=pathlib.Path(__file__).resolve().parent / "rendered"
(OUT / "frames").mkdir(parents=True, exist_ok=True)
BG=(9,11,15)
GOLD=(255,181,71)
S=3
N=60
FONT='/usr/share/fonts/truetype/artifacts/jost/Jost_500Medium.ttf'
if not pathlib.Path(FONT).exists(): FONT='/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf'

def mark(t=None, color=GOLD):
    W=320*S
    im=Image.new('RGBA',(W,W)); d=ImageDraw.Draw(im)
    def pt(x,y): return (round(x*S),round(y*S))
    def polygon(coords,col): d.polygon([pt(x,y) for x,y in coords],fill=col)
    # four sculpted diagonal rays, each broad at outer edge and sharp near the aperture
    for k in range(4):
        a=math.pi*k/2
        coords=[]
        for x,y in [(-83,-90),(-49,-90),(-13,-26),(-27,-13),(-90,-49),(-90,-83)]:
            coords.append((160+x*math.cos(a)-y*math.sin(a),160+x*math.sin(a)+y*math.cos(a)))
        polygon(coords,(*color,255))
    d.ellipse((pt(149,149),pt(171,171)),fill=(*color,255))
    if t is not None:
        # segmented solar orbit; smooth rotating head and tail, stationary monogram
        box=(pt(24,24),pt(296,296))
        d.arc(box,0,359,fill=(*color,36),width=2*S)
        ang=360*t-90
        for j in range(56):
            alpha=round(22+233*((j+1)/56)**1.7)
            d.arc(box,ang-140+j*2.5,ang-140+(j+1)*2.5+1,fill=(*color,alpha),width=3*S)
        a=math.radians(ang)
        x,y=160+136*math.cos(a),160+136*math.sin(a)
        d.ellipse((pt(x-3.5,y-3.5),pt(x+3.5,y+3.5)),fill=(255,239,195,255))
    return im.resize((320,320),Image.Resampling.LANCZOS)

def wordmark():
    im=Image.new('RGBA',(360*S,76*S))
    d=ImageDraw.Draw(im); font=ImageFont.truetype(FONT,40*S)
    text='XORTEX'; space=8*S
    widths=[d.textlength(c,font=font) for c in text]
    x=(im.width-sum(widths)-space*(len(text)-1))/2
    for c,w in zip(text,widths):
        d.text((round(x),7*S),c,font=font,fill=(234,237,240,255))
        x+=w+space
    return im.resize((360,76),Image.Resampling.LANCZOS)

word=wordmark()
logo=mark()
logo.save(OUT/'xortex-emblem.png')
mark(color=(242,244,248)).save(OUT/'xortex-emblem-mono.png')
word.save(OUT/'xortex-wordmark.png')
frames=[]
for i in range(N):
    tile=mark(i/N)
    tile.save(OUT/'frames'/f'frame-{i:02d}.png')
    canvas=Image.new('RGBA',(960,540),(*BG,255))
    # restrained glow under central emblem
    glow=Image.new('RGBA',canvas.size); gd=ImageDraw.Draw(glow)
    gd.ellipse((400,127,560,287),fill=(255,145,40,17))
    glow=glow.filter(ImageFilter.GaussianBlur(60))
    canvas.alpha_composite(glow)
    canvas.alpha_composite(tile.resize((240,240),Image.Resampling.LANCZOS),(360,112))
    canvas.alpha_composite(word.resize((270,57),Image.Resampling.LANCZOS),(345,350))
    frames.append(canvas.convert('RGB'))
frames[0].save(OUT/'boot-preview.png')
frames[0].save(OUT/'Xortex-Solar-Boot.gif',save_all=True,append_images=frames[1:],duration=50,loop=0,optimize=True,disposal=2)
