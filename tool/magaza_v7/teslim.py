"""v7 karelerini App Store yerellerine göre teslim klasörüne JPEG olarak yazar.

py -3 teslim.py <kur.py çıktısı> <teslim klasörü> [yerel,...]
"""
import os
import sys
from concurrent.futures import ThreadPoolExecutor

from PIL import Image

YEREL = {
    'en-US': 'en_US', 'en-GB': 'en', 'en-CA': 'en', 'en-AU': 'en', 'tr': 'tr', 'de-DE': 'de',
    'fr-FR': 'fr', 'fr-CA': 'fr', 'es-ES': 'es', 'es-MX': 'es', 'it': 'it', 'pt-BR': 'pt',
    'pt-PT': 'pt_PT', 'nl-NL': 'nl', 'pl': 'pl', 'sv': 'sv', 'ru': 'ru', 'ar-SA': 'ar', 'hi': 'hi',
    'id': 'id', 'ms': 'ms', 'ja': 'ja', 'ko': 'ko', 'zh-Hans': 'zh', 'zh-Hant': 'zh_Hant',
    'th': 'th', 'vi': 'vi',
}
BOY = {'iphone': ('iphone-6.9', (1320, 2868)), 'ipad': ('ipad-13', (2064, 2752))}


def yaz(a):
    k, h, boy = a
    i = Image.open(k).convert('RGB')
    assert i.size == boy, (k, i.size)
    os.makedirs(os.path.dirname(h), exist_ok=True)
    i.save(h, quality=94, subsampling=0, optimize=True)
    return os.path.getsize(h)


if __name__ == '__main__':
    kay, hed = sys.argv[1:3]
    sec = sys.argv[3].split(',') if len(sys.argv) > 3 else list(YEREL)
    isler = []
    for y in sec:
        for c, (ad, boy) in BOY.items():
            d = f'{kay}/{c}/{YEREL[y]}'
            kl = sorted(os.listdir(d))
            assert len(kl) == 8, (d, len(kl))
            isler += [(f'{d}/{f}', f'{hed}/{y}/{ad}/{f[:-4]}.jpg', boy) for f in kl]
    with ThreadPoolExecutor(6) as ex:
        b = list(ex.map(yaz, isler))
    print(len(b), 'dosya', sum(b) // 1048576, 'MB, en büyük', max(b) // 1024, 'KB')
