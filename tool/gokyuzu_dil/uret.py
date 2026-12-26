"""Çevirileri birleştirir, denetler, Dart'a yazar.

  py -3 tool/gokyuzu_dil/uret.py liste            liste.txt: numara, metin, Türkçesi
  py -3 tool/gokyuzu_dil/uret.py al ru parca.json {"12": "..."} -> ru.json
  py -3 tool/gokyuzu_dil/uret.py denetle ru       eksik, fazla, {0} uyuşmazlığı
  py -3 tool/gokyuzu_dil/uret.py yaz              lib/gokyuzu/dil/*.dart
"""
import json
import os
import re
import sys

sys.stdout.reconfigure(encoding='utf-8')
K = 'tool/gokyuzu_dil/'
DILLER = ['de', 'fr', 'es', 'it', 'pt', 'nl', 'pl', 'sv', 'ru', 'ar', 'hi',
          'id', 'ms', 'vi', 'th', 'ja', 'ko', 'zh', 'zh_Hant']


def oku(y, yok=None):
    if not os.path.exists(y):
        return yok
    return json.load(open(y, encoding='utf-8'))


def anahtarlar(dil=None):
    a = oku(K + 'anahtarlar.json')
    return {k: v for k, v in a.items() if not dil or dil in (v.get('diller') or DILLER)}


def noolar():
    """Numaralar kalıcıdır: yeni metin sona eklenir, eskisi yerini korur."""
    n = oku(K + 'numara.json', [])
    for k in anahtarlar():
        if k not in n:
            n.append(k)
    json.dump(n, open(K + 'numara.json', 'w', encoding='utf-8'), ensure_ascii=False, indent=0)
    return n


def liste(dil=None):
    a, n = anahtarlar(dil), noolar()
    var = oku(f'{K}{dil}.json', {}) if dil else {}
    sat = []
    for i, k in enumerate(n):
        if k not in a or k in var:
            continue
        v = a[k]
        s = f'{i}\t{k!r}'
        if v['deger']:
            s += f"\t{v['deger']}"
        if v['tr']:
            s += '\tTR: ' + ' / '.join(repr(t) for t in v['tr'][:3])
        s += '\t@' + ','.join(y.split('/')[-1].replace('.dart', '') for y in v['yer'][:3])
        sat.append(s)
    y = K + (f'liste_{dil}.txt' if dil else 'liste.txt')
    open(y, 'w', encoding='utf-8').write('\n'.join(sat) + '\n')
    print(y, len(sat))


def al(dil, *dosyalar):
    n, m = noolar(), oku(f'{K}{dil}.json', {})
    for d in dosyalar:
        for i, t in oku(d).items():
            m[n[int(i)]] = t
    json.dump(m, open(f'{K}{dil}.json', 'w', encoding='utf-8'), ensure_ascii=False, indent=2)
    denetle(dil)


def yerler(s):
    return sorted(set(re.findall(r'\{(\d)(?:\|[^{}]*)?\}', s)))


def denetle(*diller):
    n = noolar()
    top = 0
    for dil in diller or DILLER:
        a = anahtarlar(dil)
        m = oku(f'{K}{dil}.json', {})
        eksik = [k for k in a if k not in m]
        sor = []
        for k, t in m.items():
            if k not in a:
                continue
            i = n.index(k)
            if yerler(k) != yerler(t):
                sor.append(f'{i} yer tutucu: {k!r} -> {t!r}')
            if '—' in t or '–' in t and '–' not in k:
                sor.append(f'{i} uzun tire: {t!r}')
            if '§' in t:
                sor.append(f'{i} § kaldı: {t!r}')
            if not t.strip():
                sor.append(f'{i} boş: {k!r}')
            if k.count('\n') != t.count('\n'):
                sor.append(f'{i} satır sayısı: {k!r} -> {t!r}')
            if re.sub(r'\{\d(?:\|[^{}]*)?\}', '', t).count('{'):
                sor.append(f'{i} bozuk ayraç: {t!r}')
            if (dil not in ('ja', 'ko', 'zh', 'zh_Hant', 'th') and len(k) > 3
                    and not {'makale', 'besin', 'tarif'} & set(a[k]['yer'])):
                kl = len(k.split('§')[0])
                if len(re.sub(r'\{(\d)\|[^{}]*\}', r'{\1}', t)) > max(kl * 1.75, kl + 9):
                    sor.append(f'{i} UZUN {kl}->{len(t)}: {k!r} -> {t!r}')
        print(f'{dil}: {len(a) - len(eksik)}/{len(a)}, sorun {len(sor)}')
        if len(diller) == 1:
            print('eksik numaralar:', [n.index(k) for k in eksik][:60])
            print('\n'.join(sor))
        top += len(sor) + len(eksik)
    return top


def dart(s):
    s = (s.replace('\\', '\\\\').replace("'", "\\'").replace('$', '\\$')
         .replace('\n', '\\n').replace('\u00a0', '\\u00A0'))
    s = re.sub('[\u200b-\u200f\u202a-\u202e\u2060-\u2069]', lambda m: '\\u%04X' % ord(m[0]), s)
    return f"'{s}'"


def yaz():
    a, var = anahtarlar(), []
    for dil in DILLER:
        m = oku(f'{K}{dil}.json')
        if not m:
            continue
        var.append(dil)
        ad = dil.lower().replace('_', '')
        # Notlu anahtarın ("Back§body part") çevirisi yoksa notsuzunkine düşmez.
        with open(f'lib/gokyuzu/dil/{dil.lower()}.dart', 'w', encoding='utf-8', newline='\n') as f:
            f.write('// tool/gokyuzu_dil/uret.py yazar, elle değiştirme.\n')
            f.write(f'const {ad}Metin = <String, String>{{\n')
            for k in a:
                if k in m:
                    f.write(f'  {dart(k)}: {dart(m[k])},\n')
            f.write('};\n')
    with open('lib/gokyuzu/dil/metinler.dart', 'w', encoding='utf-8', newline='\n') as f:
        for d in sorted(var, key=str.lower):
            f.write(f"import '{d.lower()}.dart';\n")
        f.write('\n// tool/gokyuzu_dil/uret.py yazar, elle değiştirme.\n')
        f.write('const Map<String, Map<String, String>> metinler = {\n')
        for d in var:
            f.write(f"  '{d}': {d.lower().replace('_', '')}Metin,\n")
        f.write('};\n')
    print('yazıldı:', var)


if __name__ == '__main__':
    {'liste': liste, 'al': al, 'denetle': denetle, 'yaz': yaz}[sys.argv[1]](*sys.argv[2:])
