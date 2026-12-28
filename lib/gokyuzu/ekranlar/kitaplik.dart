import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../models/routine.dart';
import '../../providers/app_provider.dart';
import '../../utils/daily_targets.dart';
import '../../utils/move_catalog.dart';
import '../eylem.dart';
import '../kilit.dart';
import '../olcek.dart';
import '../parcalar.dart';
import '../tema.dart';
import 'hareket_ortak.dart';
import 'kitaplik_karo.dart';

/// Bütün hareketler: bugünün hareketleri üstte, altında altı grup. Grup
/// süzgeci kaydırınca tepede kalır, arama ada ve anlatıma bakar.
class KitaplikEkrani extends StatefulWidget {
  const KitaplikEkrani({super.key});

  @override
  State<KitaplikEkrani> createState() => _KitaplikEkraniState();
}

class _KitaplikEkraniState extends State<KitaplikEkrani> {
  final _k = ScrollController();
  final _ara = TextEditingController();
  final _odak = FocusNode();
  final _suzgec = GlobalKey();
  final _yapisik = ValueNotifier<bool>(false);
  double? _yer;
  MoveGroup? _grup;
  String _sorgu = '';

  @override
  void initState() {
    super.initState();
    _k.addListener(_bak);
  }

  double get _ust => MediaQuery.viewPaddingOf(context).top + 50;

  /// Süzgeç satırı üst şeridin altına girince sabit kopyası görünür.
  void _bak() => _yapisik.value = _yer != null && _k.offset > _yer! - _ust;

  /// Süzgeç satırının sayfadaki yeri; yerleşimden sonra ölçülür.
  void _olc() => WidgetsBinding.instance.addPostFrameCallback((_) {
    if (!mounted || !_k.hasClients || _k.offset > 60) return;
    final r = _suzgec.currentContext?.findRenderObject();
    if (r is RenderBox && r.attached) {
      _yer = _k.offset + ekranYeri(r).dy + 4;
    }
  });

  @override
  void dispose() {
    _k.dispose();
    _ara.dispose();
    _odak.dispose();
    _yapisik.dispose();
    super.dispose();
  }

  void _sec(MoveGroup? g) {
    if (g == _grup) return;
    setState(() => _grup = g);
    if (!_yapisik.value) return;
    // Sabit süzgeçten seçilince grubun başına dön.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _k.jumpTo((_yer! - _ust + 1).clamp(0.0, _k.position.maxScrollExtent));
    });
  }

  void _temizle() {
    _ara.clear();
    _odak.unfocus();
    setState(() => _sorgu = '');
  }

  @override
  Widget build(BuildContext context) {
    _olc();
    final l = AppLocalizations.of(context)!;
    final p = context.watch<AppProvider>();
    final hepsi = {for (final r in p.allRoutines) r.id: r};
    final bugun = {
      for (final m in BugunAntrenman.oku(p).hareketler) m.routineId: m,
    };
    final toplam = kLibraryMoves.where(hepsi.containsKey).length;
    final seviye = currentProgramLevel(p.completedProgramDays);

    KaroBilgi bilgi(String id) {
      final r = hepsi[id]!;
      return KaroBilgi(
        hareket: r,
        ad: hareketAdi(l, r),
        doz: bugun[id] ?? moveDose(id, level: seviye),
        bugun: bugun.containsKey(id),
      );
    }

    final q = sade(_sorgu.trim());
    final arama = q.isNotEmpty;
    final bulunan = !arama
        ? const <KaroBilgi>[]
        : ([
                  for (final id in kLibraryMoves)
                    if (hepsi[id] case final Routine r) (r, _puan(l, r, q)),
                ].where((e) => e.$2 > 0).toList()
                ..sort((a, b) => b.$2.compareTo(a.$2)))
              .map((e) => bilgi(e.$1.id))
              .toList();

    final satirlar = <Widget>[];
    if (arama) {
      if (bulunan.isEmpty) {
        satirlar.add(_Yok(_sorgu.trim(), _temizle));
      } else {
        satirlar
          ..add(
            Padding(
              padding: const EdgeInsets.fromLTRB(Olcu.kenar, 20, Olcu.kenar, 4),
              child: Text(
                context.m(
                  '${bulunan.length} hareket bulundu',
                  bulunan.length == 1 ? '1 move found' : '{0} moves found',
                  [bulunan.length],
                ),
                style: ince(15),
              ),
            ),
          )
          ..addAll(karoSatirlari(bulunan));
      }
    } else {
      if (_grup == null && bugun.isNotEmpty) {
        satirlar.add(
          BolumBasi(context.m('Bugün planında', 'In your plan today')),
        );
        satirlar.add(BugunSeridi([for (final id in bugun.keys) bilgi(id)]));
      }
      for (final g in MoveGroup.values) {
        if (_grup != null && g != _grup) continue;
        final ids = kMoveGroups[g]!.where(hepsi.containsKey).toList();
        satirlar
          ..add(
            BolumBasi(
              grupAdi(l, g),
              alt: g == MoveGroup.weights
                  ? l.libWeightsNote
                  : context.m('${ids.length} hareket', '{0} moves', [
                      ids.length,
                    ]),
            ),
          )
          ..addAll(karoSatirlari([for (final id in ids) bilgi(id)]));
      }
    }

    Widget suzgec() => _Suzgec(secili: _grup, sec: _sec);

    return Stack(
      children: [
        AltSayfa(
          ad: context.m('Hareketler', 'Moves'),
          alt: !acikMi(context, Ozellik.antrenman)
              ? context.m('$toplam hareket', '{0} moves', [toplam])
              : context.m(
                  '$toplam hareket, hepsinin yapılışı içinde',
                  '{0} moves, each with its how-to',
                  [toplam],
                ),
          gorsel: 'assets/gokyuzu/ufuk-saha.webp',
          kaydir: _k,
          ufukAlti: _AramaAlani(
            denetci: _ara,
            odak: _odak,
            degis: (v) => setState(() => _sorgu = v),
            temizle: _temizle,
          ),
          dilimler: [
            if (!arama)
              dilim(
                Padding(
                  key: _suzgec,
                  padding: const EdgeInsets.only(top: 4),
                  child: suzgec(),
                ),
              ),
            SliverList.builder(
              itemCount: satirlar.length,
              itemBuilder: (_, i) => satirlar[i],
            ),
          ],
        ),
        // Üst şeridin solan dibi ile sabit süzgecin arasından içerik sızmasın.
        if (!arama)
          Positioned(
            left: 0,
            right: 0,
            top: MediaQuery.viewPaddingOf(context).top + 40,
            height: 10,
            child: IgnorePointer(
              child: ValueListenableBuilder<bool>(
                valueListenable: _yapisik,
                builder: (_, v, _) => v
                    ? const CustomPaint(painter: _SeritDibi())
                    : const SizedBox(),
              ),
            ),
          ),
        if (!arama)
          Positioned(
            left: 0,
            right: 0,
            top: MediaQuery.viewPaddingOf(context).top + 49,
            child: ValueListenableBuilder<bool>(
              valueListenable: _yapisik,
              builder: (_, v, _) => !v
                  ? const SizedBox()
                  : Material(
                      type: MaterialType.transparency,
                      child: DecoratedBox(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [Renk.zemin, Renk.zemin, Color(0x000F131A)],
                            stops: [0, .8, 1],
                          ),
                        ),
                        child: Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(
                              maxWidth: Olcu.enGenis,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(0, 5, 0, 14),
                              child: suzgec(),
                            ),
                          ),
                        ),
                      ),
                    ),
            ),
          ),
      ],
    );
  }

  /// Ad eşleşmesi önde, sonra grup, sonra anlatım.
  static int _puan(AppLocalizations l, Routine r, String q) {
    final ad = sade(hareketAdi(l, r));
    if (ad.startsWith(q)) return 4;
    if (ad.split(' ').any((k) => k.startsWith(q))) return 3;
    if (ad.contains(q)) return 2;
    final g = moveGroupOf(r.id);
    if (g != null && sade(grupAdi(l, g)).startsWith(q)) return 1;
    return q.length > 2 && sade(hareketAnlati(l, r)).contains(q) ? 1 : 0;
  }
}

/// Aramada büyük/küçük harf ve Türkçe işaret farkı sayılmaz.
String sade(String s) {
  const c = {
    'ı': 'i', 'İ': 'i', 'I': 'i', 'ş': 's', 'Ş': 's', 'ğ': 'g', 'Ğ': 'g', //
    'ü': 'u', 'Ü': 'u', 'ö': 'o', 'Ö': 'o', 'ç': 'c', 'Ç': 'c', '-': ' ',
  };
  final b = StringBuffer();
  for (final h in s.split('')) {
    b.write(c[h] ?? h.toLowerCase());
  }
  return b.toString();
}

String grupAdi(AppLocalizations l, MoveGroup g) => switch (g) {
  MoveGroup.jump => l.libJump,
  MoveGroup.hang => l.libHang,
  MoveGroup.stretch => l.libStretch,
  MoveGroup.strength => l.libStrength,
  MoveGroup.posture => l.libPosture,
  MoveGroup.weights => l.libWeights,
};

/// Üst şeridin dibi; geri düğmesinin yuvarlağını açıkta bırakır.
class _SeritDibi extends CustomPainter {
  const _SeritDibi();
  @override
  void paint(Canvas canvas, Size size) => canvas.drawPath(
    Path.combine(
      PathOperation.difference,
      Path()..addRect(Offset.zero & size),
      Path()
        ..addOval(Rect.fromCircle(center: const Offset(34, -14), radius: 22)),
    ),
    Paint()..color = Renk.zemin,
  );
  @override
  bool shouldRepaint(_SeritDibi e) => false;
}

class _Suzgec extends StatefulWidget {
  final MoveGroup? secili;
  final ValueChanged<MoveGroup?> sec;
  const _Suzgec({required this.secili, required this.sec});
  @override
  State<_Suzgec> createState() => _SuzgecState();
}

class _SuzgecState extends State<_Suzgec> {
  final _k = {for (final g in MoveGroup.values) g: GlobalKey()};

  @override
  void initState() {
    super.initState();
    _goster(Duration.zero);
  }

  @override
  void didUpdateWidget(_Suzgec e) {
    super.didUpdateWidget(e);
    if (e.secili != widget.secili) _goster(Hareket.orta);
  }

  /// Seçilen grup yarım görünmesin.
  void _goster(Duration sure) =>
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final c = _k[widget.secili]?.currentContext;
        if (!mounted || c == null) return;
        final serit = Scrollable.maybeOf(c);
        final r = c.findRenderObject();
        if (serit == null || r == null) return;
        serit.position.ensureVisible(
          r,
          alignment: .5,
          duration: sure,
          curve: Hareket.agir,
        );
      });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: Olcu.kenar),
      child: Row(
        children: [
          Secenek(
            context.m('Hepsi', 'All'),
            secili: widget.secili == null,
            dokun: () => widget.sec(null),
          ),
          for (final g in MoveGroup.values)
            Padding(
              key: _k[g],
              padding: const EdgeInsetsDirectional.only(start: 8),
              child: Secenek(
                grupAdi(l, g),
                secili: widget.secili == g,
                dokun: () => widget.sec(widget.secili == g ? null : g),
              ),
            ),
        ],
      ),
    );
  }
}

class _AramaAlani extends StatelessWidget {
  final TextEditingController denetci;
  final FocusNode odak;
  final ValueChanged<String> degis;
  final VoidCallback temizle;
  const _AramaAlani({
    required this.denetci,
    required this.odak,
    required this.degis,
    required this.temizle,
  });

  @override
  Widget build(BuildContext context) => CustomPaint(
    painter: const YuzeyBoya(
      renkler: [Color(0xE60F131A), Color(0xD9141A23)],
      duraklar: null,
      kose: Olcu.dugmeKose,
      isik: .26,
      golge: 0,
      altKoyu: 0,
    ),
    child: Row(
      children: [
        const SizedBox(width: 14),
        const Simge(Cizim.ara, boy: 21, renk: Renk.ikinci),
        const SizedBox(width: 10),
        Expanded(
          child: TextField(
            controller: denetci,
            focusNode: odak,
            onChanged: degis,
            textInputAction: TextInputAction.search,
            cursorColor: Renk.lila,
            style: yazi(17, k: 560),
            decoration: InputDecoration(
              hintText: context.m('Hareket ara', 'Search moves'),
              hintStyle: yazi(17, renk: Renk.ikinci),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(vertical: 15),
            ),
          ),
        ),
        ValueListenableBuilder<TextEditingValue>(
          valueListenable: denetci,
          builder: (context, v, _) => v.text.isEmpty
              ? const SizedBox(width: 14, height: 50)
              : Basilir(
                  etiket: context.m('Aramayı temizle', 'Clear search'),
                  dokun: temizle,
                  child: const SizedBox(
                    width: 48,
                    height: 50,
                    child: Center(
                      child: Simge(Cizim.kapat, boy: 18, renk: Renk.ikinci),
                    ),
                  ),
                ),
        ),
      ],
    ),
  );
}

class _Yok extends StatelessWidget {
  final String sorgu;
  final VoidCallback temizle;
  const _Yok(this.sorgu, this.temizle);
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(Olcu.kenar, 26, Olcu.kenar, 0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.m('"$sorgu" diye bir hareket yok', 'No move called "{0}"', [
            sorgu,
          ]),
          style: baslik(24),
        ),
        const SizedBox(height: 6),
        Text(
          context.m(
            'Daha kısa yaz ya da gruplardan seç.',
            'Try a shorter word or pick a group.',
          ),
          style: ince(16),
        ),
        const SizedBox(height: 18),
        IkinciDugme(
          context.m('Aramayı temizle', 'Clear search'),
          yuk: 48,
          punto: 15,
          dokun: temizle,
        ),
      ],
    ),
  );
}
