from pathlib import Path
import math
from fontTools.ttLib import TTFont
from fontTools.pens.svgPathPen import SVGPathPen
ROOT=Path(__file__).resolve().parent
coords=[(-83,-90),(-49,-90),(-13,-26),(-27,-13),(-90,-49),(-90,-83)]
shapes=[]
for k in range(4):
    a=math.pi*k/2
    xy=[(round(160+x*math.cos(a)-y*math.sin(a)),round(160+x*math.sin(a)+y*math.cos(a))) for x,y in coords]
    shapes.append('<polygon points="'+ ' '.join(f'{x},{y}' for x,y in xy)+'"/>')
shapes.append('<circle cx="160" cy="160" r="11"/>')
def svg(w,h,body):
    return f'<svg xmlns="http://www.w3.org/2000/svg" width="{w}" height="{h}" viewBox="0 0 {w} {h}">{body}</svg>\n'
def emblem(color): return '<g fill="'+color+'">'+''.join(shapes)+'</g>'
for name,color in [('gold','#FFB547'),('white','#EAEDF0'),('black','#090B0F')]:
    (ROOT/f'xortex-emblem-{name}.svg').write_text(svg(320,320,emblem(color)))
# Convert the same DejaVu Sans fallback used in the original raster wordmark to fixed paths.
font=TTFont('/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf')
gs=font.getGlyphSet(); cmap=font.getBestCmap(); metric=font['hmtx'].metrics
scale=40/font['head'].unitsPerEm; tracking=8
chars='XORTEX'
total=sum(metric[cmap[ord(c)]][0]*scale for c in chars)+tracking*(len(chars)-1)
x=(360-total)/2
paths=[]
for char in chars:
    name=cmap[ord(char)]
    p=SVGPathPen(gs);gs[name].draw(p)
    paths.append(f'<path d="{p.getCommands()}" transform="translate({x:.4f} 45) scale({scale:.8f} {-scale:.8f})"/>')
    x+=metric[name][0]*scale+tracking
def word(color): return '<g fill="'+color+'">'+''.join(paths)+'</g>'
for name,color in [('light','#EAEDF0'),('dark','#090B0F')]:
    (ROOT/f'xortex-wordmark-{name}.svg').write_text(svg(360,76,word(color)))
    (ROOT/f'xortex-lockup-stacked-{name}.svg').write_text(svg(360,340,'<g transform="translate(52,-12) scale(.8)">'+emblem('#FFB547')+'</g><g transform="translate(0 235)">'+word(color)+'</g>'))
    (ROOT/f'xortex-lockup-horizontal-{name}.svg').write_text(svg(500,120,'<g transform="translate(-5,-4) scale(.4)">'+emblem('#FFB547')+'</g><g transform="translate(100 22)">'+word(color)+'</g>'))
(ROOT/'xortex-app-icon.svg').write_text(svg(320,320,'<rect width="320" height="320" rx="64" fill="#090B0F"/>'+emblem('#FFB547')))
