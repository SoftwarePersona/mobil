"""Doku için özgün, ağ bağlantısı gerektirmeyen ürün illüstrasyonları."""
from pathlib import Path
from PIL import Image, ImageDraw, ImageFilter
import math
import random

OUT = Path(__file__).resolve().parents[1] / 'assets' / 'images'
OUT.mkdir(parents=True, exist_ok=True)
S = 900
random.seed(17)

def base(color):
    image = Image.new('RGB', (S, S), color)
    px = image.load()
    for y in range(S):
        for x in range(S):
            noise = random.randint(-2, 2)
            px[x, y] = tuple(max(0, min(255, c + int(9 * (x+y)/(2*S)) + noise)) for c in color)
    shadow = Image.new('RGBA', image.size)
    ImageDraw.Draw(shadow).ellipse((170, 655, 760, 760), fill=(48, 36, 23, 48))
    image = Image.alpha_composite(image.convert('RGBA'), shadow.filter(ImageFilter.GaussianBlur(28)))
    return image

def cup(d, x=240, y=310, scale=1):
    def b(box): return tuple(int((v*(scale))+(x if i%2==0 else y)) for i,v in enumerate(box))
    d.ellipse(b((300,45,455,235)), fill='#B09A7C')
    d.ellipse(b((325,75,422,202)), fill='#E6DFD2')
    d.rounded_rectangle(b((0,0,340,330)), radius=int(65*scale), fill='#C4B092')
    d.rounded_rectangle(b((18,10,317,318)), radius=int(58*scale), fill='#D3C1A3')
    d.ellipse(b((0,-28,340,65)), fill='#AA9475')
    d.ellipse(b((18,-15,322,49)), fill='#725443')
    d.ellipse(b((28,-8,312,44)), fill='#614537')
    d.arc(b((30,60,90,270)), 90, 270, fill='#E2D1B4', width=max(2,int(6*scale)))

for name,bg in [('fincan',(229,222,209)),('vazo',(228,215,203)),('lamba',(218,226,213)),
                ('tepsi',(224,219,208)),('defter',(229,225,215)),('saksi',(225,219,206)),
                ('mum',(225,222,211)),('saat',(221,225,215))]:
    im=base(bg); d=ImageDraw.Draw(im)
    if name=='fincan': cup(d)
    if name=='vazo':
        d.rounded_rectangle((280,310,620,710),radius=110,fill='#AF664A')
        d.polygon([(280,410),(345,260),(345,198),(555,198),(555,260),(620,410)],fill='#AF664A')
        for x in range(310,600,20):
            top=330 if x<345 or x>555 else 220
            d.line((x,top,x,675),fill='#BF7959',width=5)
        d.ellipse((344,175,556,225),fill='#8B4E36'); d.ellipse((361,185,539,212),fill='#593E2F')
    if name=='lamba':
        d.ellipse((280,669,620,722),fill='#233D34')
        d.rounded_rectangle((417,338,483,695),radius=22,fill='#3C5948')
        d.pieslice((170,180,730,690),180,360,fill='#304C3D')
        d.ellipse((170,412,730,476),fill='#1F352D');d.ellipse((190,422,710,455),fill='#C7BE98')
        d.arc((203,202,698,652),190,265,fill='#57715C',width=8)
    if name=='tepsi':
        d.rounded_rectangle((125,330,775,685),radius=105,fill='#9B7147')
        d.rounded_rectangle((140,325,760,650),radius=95,fill='#C79964')
        d.rounded_rectangle((167,349,733,613),radius=75,fill='#B98750')
        for y in range(370,604,14):
            d.arc((180,y-17,720,y+40),0,180,fill='#C69560',width=2)
        d.rounded_rectangle((180,442,204,525),radius=10,fill='#795433')
        d.rounded_rectangle((696,442,720,525),radius=10,fill='#795433')
    if name=='defter':
        d.rounded_rectangle((240,235,635,718),radius=18,fill='#6F8068')
        d.rectangle((257,247,645,695),fill='#DFDACA')
        for y in range(260,690,7): d.line((270,y,640,y),fill='#C8C1AF',width=1)
        d.rounded_rectangle((230,213,630,690),radius=16,fill='#84917A')
        d.line((264,217,264,686),fill='#65765E',width=3)
        d.rectangle((565,213,580,691),fill='#4F6252')
        d.rectangle((339,382,515,478),outline='#C8CFB9',width=2)
        d.line((379,430,475,430),fill='#C8CFB9',width=2)
    if name=='saksi':
        d.line((450,430,468,160),fill='#536549',width=11)
        for box,a in [((310,175,466,320),0),((461,120,610,265),0),((290,290,451,400),0),((460,270,650,380),0)]:
            d.ellipse(box,fill='#647C55');d.arc(box,20,180,fill='#8D9C71',width=4)
        d.polygon([(270,425),(630,425),(590,700),(310,700)],fill='#B17D58')
        d.ellipse((270,397,630,455),fill='#8C5F42');d.ellipse((289,410,611,448),fill='#594B36')
        d.line((312,474,343,664),fill='#C79670',width=7)
    if name=='mum':
        d.rounded_rectangle((285,345,615,710),radius=46,fill='#C9C1AC')
        d.ellipse((285,312,615,387),fill='#E0D9C6'); d.ellipse((305,329,595,377),fill='#EEE5CF')
        d.line((450,345,450,305),fill='#544C3A',width=5)
        d.ellipse((441,261,460,314),fill='#C9924C');d.ellipse((446,279,456,312),fill='#ECCC79')
        d.rounded_rectangle((350,455,550,582),radius=3,fill='#E9E3D4')
        d.line((387,505,513,505),fill='#626B59',width=3);d.line((409,535,491,535),fill='#A9A58C',width=2)
    if name=='saat':
        d.ellipse((203,210,697,704),fill='#9F774D');d.ellipse((214,207,680,680),fill='#C8A475')
        d.ellipse((240,233,654,647),fill='#F2EDDF')
        for i in range(12):
            a=i*math.pi/6
            d.line((447+176*math.sin(a),440-176*math.cos(a),447+185*math.sin(a),440-185*math.cos(a)),fill='#7C7E6A',width=4)
        d.line((447,440,370,341),fill='#354B3D',width=14);d.line((447,440,551,385),fill='#354B3D',width=9)
        d.ellipse((436,429,458,451),fill='#A75C40')
    im.convert('RGB').save(OUT/f'{name}.png',optimize=True)

im=base((220,226,211));d=ImageDraw.Draw(im)
d.ellipse((85,620,865,811),fill='#B8B7A0');d.ellipse((85,585,865,746),fill='#C5C1A6')
cup(d,205,430,.9)
d.rounded_rectangle((579,360,740,634),radius=48,fill='#AA694D')
d.rectangle((610,286,710,420),fill='#AA694D');d.ellipse((609,273,711,307),fill='#754A36')
d.line((660,293,709,92),fill='#596A48',width=5)
for box in [(665,144,752,196),(625,190,701,240),(697,92,778,143)]:d.ellipse(box,fill='#6F7F59')
im.convert('RGB').save(OUT/'collection.png',optimize=True)

# Aynı sade işaret, tüm Android yoğunluklarında uygulama simgesidir.
for density,size in [('mdpi',48),('hdpi',72),('xhdpi',96),('xxhdpi',144),('xxxhdpi',192)]:
    icon=Image.new('RGB',(192,192),'#243D35');q=ImageDraw.Draw(icon)
    q.rounded_rectangle((47,48,126,145),radius=33,outline='#FAF8F4',width=12)
    q.line((126,30,126,145),fill='#FAF8F4',width=12);q.ellipse((144,128,159,143),fill='#CA8D6E')
    icon.resize((size,size),Image.Resampling.LANCZOS).save(OUT.parents[1]/f'android/app/src/main/res/mipmap-{density}/ic_launcher.png')

# iOS ve web hedeflerinde aynı marka simgesi.
for folder in ['ios/Runner/Assets.xcassets/AppIcon.appiconset', 'web/icons']:
    for path in (OUT.parents[1]/folder).glob('*.png'):
        with Image.open(path) as old: size = old.size
        icon.resize(size, Image.Resampling.LANCZOS).save(path)
icon.resize((32,32),Image.Resampling.LANCZOS).save(OUT.parents[1]/'web/favicon.png')
