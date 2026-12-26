"""lib/gokyuzu içindeki m('TR', 'EN') çağrılarını okur.

  py -3 tool/gokyuzu_dil/ayikla.py sorun     çevrilemeyecek kalıpları listeler
  py -3 tool/gokyuzu_dil/ayikla.py donustur  '$x' -> '{0}' + [x] (bir kez)
  py -3 tool/gokyuzu_dil/ayikla.py cikar     anahtarlar.json yazar
"""
import glob
import json
import re
import sys

sys.stdout.reconfigure(encoding='utf-8')
CAGRI = re.compile(r'(?:\.|(?<![\w.]))(?:m|metinDil)\(')


def dizgi(s, j):
    """s[j] tırnakta; (son, parçalar) döner. Parça: str ya da ('$', ifade)."""
    q = s[j]
    ham = j > 0 and s[j - 1] == 'r' and not (j > 1 and re.match(r'\w', s[j - 2]))
    uc = s[j:j + 3] == q * 3
    j += 3 if uc else 1
    parca, buf = [], ''
    while True:
        c = s[j]
        if c == '\\' and not ham:
            buf += s[j:j + 2]
            j += 2
            continue
        if c == '$' and not ham:
            if s[j + 1] == '{':
                b = j + 2
                j = kapan(s, j + 1)
                ifade = s[b:j]
                j += 1
            else:
                m = re.match(r'[A-Za-z_]\w*', s[j + 1:])
                ifade = m.group(0)
                j += 1 + m.end()
            if buf:
                parca.append(buf)
                buf = ''
            parca.append(('$', ifade.strip()))
            continue
        if (uc and s[j:j + 3] == q * 3) or (not uc and c == q):
            if buf:
                parca.append(buf)
            return j + (3 if uc else 1), parca
        buf += c
        j += 1


def kapan(s, i):
    """s[i] açan parantez; eşi olan kapanışın yerini döner."""
    d = 0
    while True:
        c = s[i]
        if c in '\'"':
            i, _ = dizgi(s, i)
            continue
        if s[i:i + 2] == '//':
            i = s.index('\n', i)
            continue
        if c in '([{':
            d += 1
        elif c in ')]}':
            d -= 1
            if d == 0:
                return i
        i += 1


def argumanlar(s, i):
    """s[i]=='('; argümanların (bas, son) aralıkları."""
    son = kapan(s, i)
    out, st, j = [], i + 1, i + 1
    while j < son:
        c = s[j]
        if c in '\'"':
            j, _ = dizgi(s, j)
            continue
        if s[j:j + 2] == '//':
            j = s.index('\n', j)
            continue
        if c in '([{':
            j = kapan(s, j) + 1
            continue
        if c == ',':
            out.append((st, j))
            st = j + 1
        j += 1
    if s[st:son].strip():
        out.append((st, son))
    return out, son


def dizgiler(s, a, b):
    """[a,b) içindeki üst düzey dizgi yazımları: (bas, son, parçalar)."""
    out, j = [], a
    while j < b:
        if s[j] in '\'"':
            e, p = dizgi(s, j)
            out.append((j, e, p))
            j = e
            continue
        if s[j:j + 2] == '//':
            j = s.index('\n', j)
            continue
        if s[j] in '([{':
            j = kapan(s, j) + 1
            continue
        j += 1
    return out


def dosyalar():
    return sorted(
        f.replace('\\', '/')
        for f in glob.glob('lib/gokyuzu/**/*.dart', recursive=True)
        if '/dil/' not in f.replace('\\', '/')
    )


def cagrilar(s):
    for m in CAGRI.finditer(s):
        if s[max(0, m.start() - 7):m.start()].endswith('String '):
            continue
        a, son = argumanlar(s, m.end() - 1)
        ek = 1 if 'metinDil(' in m.group(0) else 0
        if len(a) >= 2 + ek:
            yield m.start(), a[ek:], son


def coz(t):
    t = t.replace("\\'", "'").replace('\\"', '"').replace('\\n', '\n')
    t = re.sub(r'\\u(?:\{([0-9A-Fa-f]+)\}|([0-9A-Fa-f]{4}))',
               lambda m: chr(int(m.group(1) or m.group(2), 16)), t)
    return t.replace('\\$', '$').replace('\\\\', '\\')


def sorun():
    for f in dosyalar():
        s = open(f, encoding='utf-8').read()
        for b, a, _ in cagrilar(s):
            sat = s.count('\n', 0, b) + 1
            ds = dizgiler(s, *a[1])
            if not ds:
                print(f'DEĞİŞKEN {f}:{sat} {s[a[1][0]:a[1][1]].strip()}')
            for _, _, p in ds:
                for x in p:
                    if not isinstance(x, tuple):
                        continue
                    ic = x[1]
                    kalan = ic
                    for m in CAGRI.finditer(ic):
                        try:
                            _, e = argumanlar(ic, m.end() - 1)
                            kalan = kalan.replace(ic[m.start():e + 1], '')
                        except IndexError:
                            pass
                    sabit = ''.join(
                        y for _, _, q in dizgiler(kalan, 0, len(kalan))
                        for y in q if isinstance(y, str))
                    if re.search(r'[A-Za-z]', sabit) or 'toLowerCase' in ic:
                        print(f'İÇTE     {f}:{sat} {ic}')


def donustur():
    n = 0
    for f in dosyalar():
        s = open(f, encoding='utf-8').read()
        yer = []
        for b, a, son in cagrilar(s):
            if len(a) > 2:
                continue
            ds = dizgiler(s, *a[1])
            if any(isinstance(x, tuple) for _, _, p in ds for x in p):
                yer.append((a, son, ds))
        for a, son, ds in reversed(yer):
            ifadeler = []
            yeni = s[a[1][0]:a[1][1]]
            kay = a[1][0]
            for d0, d1, p in reversed(ds):
                pass
            deg = []
            for d0, d1, p in ds:
                t = ''
                for x in p:
                    if isinstance(x, tuple):
                        if x[1] not in ifadeler:
                            ifadeler.append(x[1])
                        t += '{%d}' % ifadeler.index(x[1])
                    else:
                        t += x
                q = s[d0]
                deg.append((d0 - kay, d1 - kay, q + t + q))
            for d0, d1, t in reversed(deg):
                yeni = yeni[:d0] + t + yeni[d1:]
            s = (s[:a[1][0]] + yeni.rstrip() + ', [' + ', '.join(ifadeler) + ']'
                 + s[a[1][1]:])
            n += 1
        if yer:
            open(f, 'w', encoding='utf-8', newline='').write(s)
    print(n, 'çağrı dönüştü')


def cikar():
    ek = json.load(open('tool/gokyuzu_dil/ek.json', encoding='utf-8'))
    out = {}
    for f in dosyalar():
        s = open(f, encoding='utf-8').read()
        for b, a, _ in cagrilar(s):
            ds = dizgiler(s, *a[1])
            # Yan yana dizgiler tek metindir; ?: ile ayrılanlar ayrı metin.
            grup = []
            for d0, d1, p in ds:
                if grup and not s[grup[-1][1]:d0].strip():
                    grup[-1][1] = d1
                    grup[-1][2] += p
                else:
                    grup.append([d0, d1, list(p)])
            tr = ''.join(
                x if isinstance(x, str) else '${' + x[1] + '}'
                for _, _, p in dizgiler(s, *a[0]) for x in p)
            for _, _, p in grup:
                en = coz(''.join(x if isinstance(x, str) else '?' for x in p))
                if not re.search(r'[A-Za-z]', re.sub(r'\{\d\}', '', en)):
                    if not re.search(r'\{1\}', en):
                        continue
                g = out.setdefault(en, {'tr': [], 'yer': [], 'deger': ''})
                if coz(tr) not in g['tr']:
                    g['tr'].append(coz(tr))
                y = f[len('lib/gokyuzu/'):]
                if y not in g['yer']:
                    g['yer'].append(y)
                if len(a) > 2:
                    g['deger'] = ' '.join(s[a[2][0]:a[2][1]].split())
    for en, tr in ek.items():
        out.setdefault(en, {'tr': [tr], 'yer': ['ek'], 'deger': ''})
    veri(out)
    json.dump(out, open('tool/gokyuzu_dil/anahtarlar.json', 'w', encoding='utf-8'),
              ensure_ascii=False, indent=1)
    print(len(out), 'metin,', sum(map(len, out)), 'harf')


ON_DIL = ['ru', 'ar', 'id', 'ms', 'vi', 'th', 'ja', 'ko', 'zh', 'zh_Hant']


def veri(out):
    """Tarif (yalnız TR, EN var), makale ve besin (on dilde yok) metinleri."""
    def blok(f, bas, son):
        s = open(f, encoding='utf-8').read()
        b = s.index(bas) + len(bas)
        return s[b:s.index(son, b)]

    def koy(t, yer, diller):
        t = coz(t)
        if re.search(r'[A-Za-z]', t) and t not in out:
            out[t] = {'tr': [], 'yer': [yer], 'deger': '', 'diller': diller}
        elif t in out and diller is None:
            out[t].pop('diller', None)

    def yazilar(b):
        grup, son = [], -1
        for m in dizi(b):
            if grup and not b[son:m[0]].strip():
                grup[-1] += m[2]
            else:
                grup.append(m[2])
            son = m[1]
        return grup

    def dizi(b):
        j = 0
        while j < len(b):
            if b[j] in '\'"':
                e, p = dizgi(b, j)
                yield j, e, ''.join(p)
                j = e
            elif b[j:j + 2] == '//':
                j = b.index('\n', j)
            else:
                j += 1

    b = blok('lib/data/recipes.dart', "kRecipeCopy = {\n  'en': {", "\n  'tr': {")
    b = re.sub(r"(?m)^    '\w+': RecipeCopy", '', b)
    for t in yazilar(b):
        koy(t, 'tarif', None)
    b = blok('lib/utils/education_data.dart', '_articlesEn = [', '_articlesTr = [')
    b = re.sub(r"'(id|icon|category|image)': '[^']*',", '', b)
    b = re.sub(r"'(title|header|body|sections|readTime)':", '', b)
    for t in yazilar(b):
        koy(t, 'makale', ON_DIL)
    f = 'lib/utils/nutrition_data.dart'
    for ad in ['_nutrientNames = {', '_nutrientRoles = {',
               '_topFoodNames = <String, List<List<String>>>{',
               '_foodNames = <String, List<String>>{']:
        b = blok(f, ad, "'tr': [").replace("'en':", '', 1)
        for t in yazilar(b):
            koy(t, 'besin', ON_DIL)


if __name__ == '__main__':
    {'sorun': sorun, 'donustur': donustur, 'cikar': cikar}[sys.argv[1]]()
