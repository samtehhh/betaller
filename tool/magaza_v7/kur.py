"""BeTaller mağaza görselleri v7: çekimlerden (test/gokyuzu/magaza_test.dart)
her dil için 8 iPhone (1320x2868) ve 8 iPad (2064x2752) karesi kurar.

py -3 kur.py --ham <çekim klasörü> --cikti <klasör> --dil tr,en_US --cihaz iphone,ipad [--kare 1,2]
"""
import argparse, json, math, os, sys, time
from concurrent.futures import ProcessPoolExecutor

M = os.path.dirname(os.path.abspath(__file__)).replace('\\', '/')
A = os.path.abspath(M + '/../../assets').replace('\\', '/')
CHROME = 'C:/Program Files/Google/Chrome/Application/chrome.exe'
KOPYA = json.load(open(M + '/kopya.json', encoding='utf-8'))
ADLAR = ['boyun-kac-olacak', 'antrenman', 'beslen', 'sabah-olc', 'her-santim',
         'uykunda-uzarsin', 'durus', 'kardes']
# yazı tipi: (dosya, ağırlık, en %, satır aralığı, harf aralığı em, en büyük punto oranı)
YAZI = {
    'ru': ('yazi/Kiril.ttf', 800, 100, .98, -.012, 1.04),
    'ar': ('yazi/Arapca.ttf', 900, 80, 1.16, 0, .92),
    'hi': ('yazi/Hintce.ttf', 900, 72, 1.14, 0, .86),
    'th': ('yazi/Tayca.ttf', 900, 72, 1.24, 0, .84),
    'ja': ('yazi/Japonca.ttf', 900, 100, 1.1, -.03, .82),
    'ko': ('yazi/Korece.ttf', 900, 100, 1.1, -.04, .86),
    'zh': ('yazi/Cince.ttf', 900, 100, 1.1, 0, .88),
    'zh_Hant': ('yazi/CinceG.ttf', 900, 100, 1.1, 0, .88),
    'vi': (None, 800, 76, 1.16, -.018, .94),
}
# İlk karenin puanı: App Store'da bütün ülkelerin ortalaması (29 Aralık 2026:
# 42 puan, 4,81). Uygulamadaki sayıyla aynı kalır: lib/gokyuzu/puan.dart.
PUAN = 4.8
VIRGUL = {'tr', 'de', 'fr', 'es', 'it', 'pt', 'pt_PT', 'nl', 'pl', 'sv', 'ru', 'id', 'vi'}
# App Store Connect, 29 Aralık 2026: 93 ülke ve bölgede indirilmiş.
ULKE = {
    'en_US': 'Downloaded in 90+ countries', 'en': 'Downloaded in 90+ countries', 'tr': "90'dan fazla ülkede indirildi",
    'de': 'In über 90 Ländern geladen', 'fr': 'Téléchargée dans plus de 90 pays', 'es': 'Descargada en más de 90 países',
    'it': 'Scaricata in oltre 90 Paesi', 'pt': 'Baixado em mais de 90 países', 'pt_PT': 'Descarregada em mais de 90 países',
    'nl': 'Gedownload in ruim 90 landen', 'pl': 'Pobierana w ponad 90 krajach', 'sv': 'Nedladdad i över 90 länder',
    'ru': 'Скачали более чем в 90 странах', 'ar': 'تم تنزيله في أكثر من 90 دولة', 'hi': '90+ देशों में डाउनलोड किया गया',
    'id': 'Diunduh di lebih dari 90 negara', 'ms': 'Dimuat turun di lebih 90 negara', 'vi': 'Được tải ở hơn 90 quốc gia',
    'th': 'ดาวน์โหลดแล้วในกว่า 90 ประเทศ', 'ja': '90か国以上でダウンロード', 'ko': '90개국 이상에서 다운로드',
    'zh': '已在90多个国家和地区下载', 'zh_Hant': '已在90多個國家和地區下載',
}
LATIN = (None, 800, 76, .95, -.018, 1)
EN = {'iphone': (1320, 2868), 'ipad': (2064, 2752)}


def yildizlar(b):
    """Uygulamadaki puan levhasının beş yıldızı; sonuncusu puan kadar dolu."""
    r, adim, kes, alt, ust = b / 2, b * 1.1375, '', '', ''
    for i in range(5):
        p = ' '.join(f'{r + i * adim + math.cos(a) * u:.1f},{r + math.sin(a) * u:.1f}' for a, u in
                     ((-math.pi / 2 + k * math.pi / 5, r * .94 * (.46 if k % 2 else 1)) for k in range(10)))
        t = max(0, min(1, PUAN - i))
        cizgi = f'stroke-width="{b * .075:.1f}" stroke-linejoin="round"'
        if t < 1:
            alt += f'<polygon points="{p}" fill="#F4EDE0" fill-opacity=".2" stroke="#F4EDE0" stroke-opacity=".4" {cizgi}/>'
        kes += f'<clipPath id="y{i}"><rect x="{i * adim - 4:.1f}" y="-6" width="{(b + 8) * t:.1f}" height="{b + 12}"/></clipPath>'
        ust += f'<polygon points="{p}" clip-path="url(#y{i})" fill="url(#boya)" stroke="url(#boya)" {cizgi}/>'
    w = b + 4 * adim
    return (f'<svg width="{w:.0f}" height="{b}" viewBox="0 0 {w:.0f} {b}" style="display:block;overflow:visible;'
            'filter:drop-shadow(0 6px 16px rgba(3,6,14,.5))"><defs><linearGradient id="boya" x1=".8" y1="0" x2=".2" y2="1">'
            f'<stop stop-color="#FFFBF2"/><stop offset="1" stop-color="#E2D8C5"/></linearGradient>{kes}</defs>{alt}{ust}</svg>')


class Kur:
    def __init__(s, dil, cihaz, ham):
        s.dil, s.c = dil, cihaz
        s.W, s.H = EN[cihaz]
        s.pad = cihaz == 'ipad'
        # Portekiz: başlık kendi Portekizcesi, uygulama ekranı ortak 'pt'.
        s.ham = f'{ham}/{dict(pt_PT="pt").get(dil, dil)}/{cihaz}'
        s.yer = json.load(open(s.ham + '/yer.json', encoding='utf-8'))
        s.CW, s.CH = (3096, 4128) if s.pad else (1320, 2868)
        s.ker = 44 if s.pad else 18
        s.rtl = dil == 'ar'
        s.y = YAZI.get(dil, LATIN)
        s.punto = {}

    def css(s):
        f, ag, en, sat, harf, _ = s.y
        kay = f'{M}/{f}' if f else f'{A}/fonts/Archivo.ttf'
        W, H = s.W, s.H
        r = (96, 52) if s.pad else (128, 112)
        return f'''@font-face{{font-family:Bas;src:url("file:///{kay}");font-weight:100 900;font-stretch:62% 125%}}
@font-face{{font-family:Archivo;src:url("file:///{A}/fonts/Archivo.ttf");font-weight:100 900;font-stretch:62% 125%}}
*{{margin:0;padding:0;box-sizing:border-box}}html,body{{width:{W}px;height:{H}px;overflow:hidden}}
.k{{position:relative;width:{W}px;height:{H}px;overflow:hidden;color:#F4EDE0;background:#0B0F17}}
.k>*,.tel>*{{position:absolute}}.gok{{inset:0;background-repeat:no-repeat}}
h1{{font-family:Bas,Archivo;font-weight:{ag};font-stretch:{en}%;line-height:{sat};letter-spacing:{harf}em;white-space:nowrap;word-spacing:.07em;{'direction:rtl;text-align:right;' if s.rtl else ''}}}
.tel{{border-radius:{r[0]}px;background:#05070B;box-shadow:0 0 0 3px #3b4250,0 60px 120px rgba(3,6,14,.55),0 12px 30px rgba(3,6,14,.4)}}
.ek{{inset:{s.ker}px;border-radius:{r[1]}px;overflow:hidden;background:#0B0F17}}.ek img{{width:100%;display:block}}
.tas{{border-radius:{72 if s.pad else 56}px;overflow:hidden;background:#0F131A;box-shadow:0 0 0 2px rgba(244,237,224,.16),0 70px 130px rgba(3,6,14,.62),0 16px 40px rgba(3,6,14,.5)}}
.tas img{{position:absolute;display:block}}
.no{{font-family:Archivo;font-weight:800;font-stretch:62%;letter-spacing:-.02em;line-height:1}}'''

    # --- parçalar
    def gok(s, no, poz, f='none', buyut=1.0):
        return (f'<div class="gok" style="background-image:url(file:///{M}/gok/{no}.jpg);'
                f'background-position:{poz};background-size:cover;filter:{f};'
                f'transform:scale({buyut});transform-origin:{poz}"></div>')

    def h1(s, n, x, y, en, boy, cap):
        """Yer: sol x, üst y, en çok en x boy; punto ölçülerek dolar."""
        p = s.punto.get(n, cap * s.y[5])
        m = KOPYA[s.dil][n - 1].replace('|', '<br>')
        yer = f'right:{s.W - x - en}px' if s.rtl else f'left:{x}px'
        return (f'<h1 data-en="{en}" data-boy="{boy}" data-cap="{cap * s.y[5]}" '
                f'style="{yer};top:{y}px;font-size:{p:.1f}px">{m}</h1>')

    def puan(s, x, y, en, b, rakam, alt):
        """Başlığın üstünde puan ve yıldızlar, altında ülke satırı."""
        n = str(PUAN).replace('.', ',') if s.dil in VIRGUL else str(PUAN)
        yer = f'right:{s.W - x - en}px;direction:rtl' if s.rtl else f'left:{x}px'
        return (f'<div style="{yer};top:{y}px;display:flex;align-items:center;gap:{b * .36:.0f}px">'
                f'<span style="font-family:Archivo;font-weight:840;font-stretch:64%;font-size:{rakam}px;line-height:.76;'
                f'letter-spacing:-.01em;text-shadow:0 6px 24px rgba(3,6,14,.5)">{n}</span>'
                f'<div{" style=transform:scaleX(-1)" if s.rtl else ""}>{yildizlar(b)}</div></div>'
                f'<div class="ulke" data-en="{en}" style="{yer};top:{y + rakam * .76 + alt * .62:.0f}px;font-family:Bas,Archivo;font-weight:640;'
                f'font-stretch:88%;font-size:{alt}px;line-height:1.1;white-space:nowrap;'
                f'text-shadow:0 3px 14px rgba(3,6,14,.6)">{ULKE[s.dil]}</div>')

    def tel(s, e, x, y, w):
        s.t = (x, y, w)
        ih = (w - 2 * s.ker) * s.CH / s.CW
        return (f'<div class="tel" style="left:{x}px;top:{y}px;width:{w}px;height:{ih + 2 * s.ker:.0f}px">'
                f'<div class="ek"><img src="file:///{s.ham}/{e}.png"></div></div>')

    def kk(s):
        return (s.t[2] - 2 * s.ker) / s.CW

    def tas(s, e, ust, boy, kay=0):
        """Çekimin ust..ust+boy şeridi, telefonun önünde tuval eninde büyür.
        Şerit telefondaki kendi yerinin tam üstünde durur."""
        if s.pad:
            x0, w = s.yer['aile'][0] - 60, s.yer['aile'][2] + 120
        else:
            x0, w = 0, s.CW
        b = s.W / w
        X, Y, _ = s.t
        orta = Y + s.ker + (ust + boy / 2) * s.kk() + kay
        return (f'<div class="tas" style="left:0;top:{orta - boy * b / 2:.0f}px;width:{s.W}px;height:{boy * b:.0f}px">'
                f'<img src="file:///{s.ham}/{e}.png" style="width:{s.CW * b:.1f}px;left:{-x0 * b:.1f}px;top:{-ust * b:.1f}px"></div>')

    def img(s, ad, x, y, w):
        return f'<img src="file:///{A}/gokyuzu/{ad}" style="left:{x}px;top:{y}px;width:{w}px">'

    def tabak(s, ad, x, y, w, don=0):
        if s.rtl:
            x, don = s.W - x - w, -don
        return (f'<img src="file:///{M}/gok/tabak-{ad}.png" style="left:{x}px;top:{y}px;width:{w}px;transform:rotate({don}deg);'
                'filter:drop-shadow(0 50px 60px rgba(2,8,14,.55)) drop-shadow(0 10px 16px rgba(2,8,14,.4))">')

    def direk(s):
        """Ölç ekranındaki direği telefonun üstünden tuvalin tepesine uzatır."""
        d = s.yer['direk']
        k = s.kk()
        X, Y, _ = s.t
        cm, x, en = d['birim'] * k, X + s.ker + d['x'] * k, d['en'] * k
        o = d['s'] * k  # bir tasarım birimi
        yer = lambda v: Y + s.ker + (d['bas'] - (v - d['deger']) * d['birim']) * k
        alt = Y + s.ker + (.105 if s.pad else .15) * s.CH * k
        # boya deseni uygulamadakiyle aynı: çift sayının altı kemik
        sinir = next(v for v in range(int(d['deger']) + 1, 400) if v % 2 == 0)
        h, poz = cm * 6, yer(sinir) - cm
        while poz > 0:
            poz -= cm * 2
        D = A + '/gokyuzu/'
        sol = 70 * k
        ht = (f'<div style="left:{x:.1f}px;top:0;width:{en:.1f}px;height:{alt:.0f}px;'
              f'-webkit-mask-image:linear-gradient(#000 0 {(alt - sol) / alt * 100:.1f}%,transparent)">'
              f'<div style="position:absolute;inset:0;background:url(file:///{D}direk-boya.webp) 0 {poz:.1f}px/{en:.1f}px {h:.1f}px"></div>'
              f'<div style="position:absolute;inset:0;background:url(file:///{D}direk-golge.png) 0 0/100% 100%"></div>'
              f'<div style="position:absolute;inset:0;background:url(file:///{D}direk-parla.png) 0 0/100% 100%"></div>')
        bol = 8 if d['inc'] else 10
        v = int(d['deger']) * bol
        while True:
            v += 1
            yy = yer(v / bol)
            if yy < -20:
                break
            if yy > alt:
                continue
            r = '#F1EADD' if (v // bol) % 2 == 0 else '#1A2230'
            if v % bol:
                u = (32 if v % (bol // 2) == 0 else 19) * o
                ht += f'<div style="position:absolute;right:0;top:{yy - o:.1f}px;width:{u:.1f}px;height:{2 * o:.1f}px;background:{r};opacity:.94"></div>'
            else:
                e = d['etiket'].get(str(v // bol), '')
                ht += f'<div class="no" style="position:absolute;left:{14 * o:.1f}px;top:{yy - 46 * o:.1f}px;font-size:{(30 if d["inc"] else 40) * o:.1f}px;color:{r};opacity:.94">{e}</div>'
        return ht + '</div>'

    def ip(s):
        k = s.kk()
        X, Y, _ = s.t
        x = X + s.ker + s.CW * (.5 if s.pad else 656 / 1320) * k
        w = 6 if s.pad else 5
        return (f'<div style="left:{x - w / 2:.1f}px;top:0;width:{w}px;height:{Y + s.ker + 580 * k:.0f}px;'
                '-webkit-mask-image:linear-gradient(#000 88%,transparent);background:linear-gradient(90deg,#fff,#cfd3d8);'
                'box-shadow:6px 0 10px rgba(3,6,14,.25)"></div>')

    # --- kareler
    def kare(s, n):
        P, y = s.pad, s.yer
        sol = 150 if P else 92
        genis = s.W - 2 * sol + (0 if P else 30)
        cap = 300 if P else 214
        ust = 150
        if n == 1:
            if P:
                # Gövde tabletin arkasında biter.
                return (s.gok('25913476-aysiz', '50% 0', 'saturate(1.05)') + s.img('aksam-kisi.webp', 250, -400, 1800)
                        + s.puan(sol + 8, 128, 942, 112, 206, 68) + s.h1(1, sol, 430, 950, 900, cap) + s.tel('boyum', 212, 1360, 1640))
            # Hilal beşinci yıldıza değiyordu, iki boyda da aysız gök.
            return (s.gok('25913476-aysiz', '50% 0', 'saturate(1.05)') + s.img('aksam-kisi.webp', -110, -12, 1560)
                    + s.puan(sol + 6, 556, 694, 80, 150, 52) + s.h1(1, sol, 808, 700, 630, cap) + s.tel('boyum', 210, 1480, 1130))
        X, Y, w = (212, 830, 1640) if P else (140, 760, 1040)
        boy2 = (Y - ust - 60) if P else 560
        if n == 2:
            _, py, _, ph = y['plan']
            t = s.tel('plan', X, Y, w)
            return (s.gok(14714518, '50% 100%', 'saturate(1.05)') + s.h1(2, sol, ust, genis, boy2, cap) + t
                    + s.tas('plan', py - 24, ph + 30, 90 if P else 70))
        if n == 3:
            _, py, _, ph = y['beslen']
            t = s.tel('beslen', X, Y, w)
            a = 375 if not P else 470
            tb = ((('protein_oatmeal', 1420, 520, 820, 12), ('paneer_spinach', -470, 2020, 820, -8), ('turkey_meatballs', 1560, 2230, 760, 0))
                  if P else (('protein_oatmeal', *((980, 600) if s.rtl else (850, 470)), 660, 12), ('paneer_spinach', -400, 2160, 640, -8), ('turkey_meatballs', 880, 2360, 640, 0)))
            return (s.gok(7055507, '40% 0', 'saturate(1.15)') + s.h1(3, sol, ust, genis, boy2, cap)
                    + s.tabak(*tb[0]) + t + s.tabak(*tb[1]) + s.tabak(*tb[2])
                    + s.tas('beslen', py - a, ph + a + 64))
        if n == 4:
            X, Y, w = (212, 1060, 1640) if P else (110, 960, 1040)
            t = s.tel('olc', X, Y, w)
            d = y['direk']
            sag = X + s.ker + (d['x'] + d['en']) * s.kk()
            bx = sag + (90 if P else 62)
            return (s.gok(11478332, '50% 100%', 'saturate(1.25) brightness(.78)') + s.h1(4, bx, ust, s.W - bx - (110 if P else 50), Y - ust - 70, cap)
                    + t + s.direk())
        if n == 5:
            _, py, _, ph = y['olcumler']
            t = s.tel('olcumler', X, Y, w)
            return (s.gok(38459847, '50% 100%') + s.h1(5, sol, ust, genis, boy2, cap) + t
                    + s.tas('olcumler', py + (50 if P else 38), 1180 if P else 905))
        if n == 6:
            if P:
                a, b = s.tel('gece', 120, 760, 1240), s.tel('sabah', 760, 1420, 1240)
            else:
                a, b = s.tel('gece', 70, 700, 900), s.tel('sabah', 350, 1600, 900)
            return (s.gok(7320430, '50% 0', 'saturate(1.2) brightness(1.05)')
                    + s.h1(6, sol, ust, genis, 540 if P else 500, cap) + a + b)
        if n == 7:
            X, Y, w = (440, 760, 1640) if P else (372, 760, 985)
            t = s.tel('durus', X, Y, w)
            ix = X + s.ker + s.CW * .5 * s.kk()
            return (s.gok(6986348, '50% 60%') + s.h1(7, sol, ust, ix - sol - 50, 560, cap) + t + s.ip())
        X, Y, w = (212, 1120, 1640) if P else (140, 960, 1040)
        _, py, _, ph = y['aile']
        t = s.tel('aile', X, Y, w)
        return (s.gok(4272385, '50% 50%') + s.h1(8, sol, ust, genis, Y - ust - 60, cap) + t
                + s.tas('aile', py - 10, ph + (50 if P else 34)))

    def sayfa(s, n):
        return f'<!doctype html><meta charset=utf-8><style>{s.css()}</style><div class="k">{s.kare(n)}</div>'


OLC = '''()=>{const h=document.querySelector('h1');const cap=+h.dataset.cap;h.style.fontSize='100px';
const r=document.createRange();r.selectNodeContents(h);const b=h.getBoundingClientRect();
const w=Math.max(...[...r.getClientRects()].map(q=>q.width));
return Math.min(cap,100*h.dataset.en/w,100*h.dataset.boy/b.height)}'''


def is_(a):
    dil, cihaz, ham, cikti, kareler = a
    from playwright.sync_api import sync_playwright
    s = Kur(dil, cihaz, ham)
    yol = f'{cikti}/{cihaz}/{dil}'
    os.makedirs(yol, exist_ok=True)
    tmp = f'{cikti}/_html/{cihaz}-{dil}.html'
    os.makedirs(os.path.dirname(tmp), exist_ok=True)
    with sync_playwright() as p:
        br = p.chromium.launch(executable_path=CHROME, args=['--allow-file-access-from-files', '--disable-gpu'])
        pg = br.new_page(viewport={'width': s.W, 'height': s.H}, device_scale_factor=1)

        def ac(n):
            open(tmp, 'w', encoding='utf-8').write(s.sayfa(n))
            pg.goto('file:///' + tmp, wait_until='load')
            pg.evaluate('()=>Promise.all([document.fonts.ready,...[...document.images].map(i=>i.decode())])')
        o = {}
        for n in range(1, 9):
            ac(n)
            o[n] = pg.evaluate(OLC)
        # Takım tek puntoda dursun; dar sütunlu 1 ve 4 yalnız küçülür.
        ortak = min(o[n] for n in (2, 3, 5, 6, 7, 8))
        for n in o:
            s.punto[n] = min(o[n], max(ortak, .82 * max(o.values())))
        for n in kareler:
            ac(n)
            # Uzun dilde ülke satırı başlığın eninde kalacak kadar küçülür.
            pg.evaluate('''()=>{const u=document.querySelector('.ulke');if(!u)return;const w=u.getBoundingClientRect().width;
if(w>+u.dataset.en)u.style.fontSize=parseFloat(u.style.fontSize)*u.dataset.en/w+'px'}''')
            pg.screenshot(path=f'{yol}/{n:02d}-{ADLAR[n - 1]}.png')
        br.close()
    return dil, cihaz, {n: round(v) for n, v in s.punto.items()}


if __name__ == '__main__':
    ap = argparse.ArgumentParser()
    ap.add_argument('--ham', required=True)
    ap.add_argument('--cikti', required=True)
    ap.add_argument('--dil', default=','.join(KOPYA))
    ap.add_argument('--cihaz', default='iphone,ipad')
    ap.add_argument('--kare', default='1,2,3,4,5,6,7,8')
    ap.add_argument('--is', type=int, default=4, dest='isci')
    a = ap.parse_args()
    kr = [int(x) for x in a.kare.split(',')]
    t = time.time()
    isler = [(d, c, a.ham.replace('\\', '/'), a.cikti.replace('\\', '/'), kr) for d in a.dil.split(',') for c in a.cihaz.split(',')]
    with ProcessPoolExecutor(a.isci) as ex:
        for r in ex.map(is_, isler):
            print(*r, flush=True)
    print(f'{time.time() - t:.0f} sn')
