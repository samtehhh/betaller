import 'dart:async';

import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import '../../models/routine.dart';
import '../parcalar.dart';
import '../tema.dart';
import 'hareket_ortak.dart';

/// Ayrıntının tepesindeki görüntü: sessiz dönen video, yoksa iki karenin
/// ağır geçişi, o da yoksa gök ve boyalı direk.
class HareketMedya extends StatefulWidget {
  final Routine hareket;

  /// Sayfa kayınca video durur, resim yavaş iner.
  final ValueNotifier<double> y;

  /// İki kareli harekette görünen kare (1 başlangıç, 2 bitiş).
  final ValueNotifier<int> kare;
  const HareketMedya({
    super.key,
    required this.hareket,
    required this.y,
    required this.kare,
  });

  @override
  State<HareketMedya> createState() => _HareketMedyaState();
}

class _HareketMedyaState extends State<HareketMedya> {
  VideoPlayerController? _v;
  bool _hazir = false;
  bool _elle = false; // kullanıcı durdurdu
  Timer? _don;

  String get _id => widget.hareket.id;

  @override
  void initState() {
    super.initState();
    final t = kapakTuru(_id);
    if (t == KapakTuru.video) {
      _ac();
      widget.y.addListener(_gorunur);
    } else if (t == KapakTuru.ikiKare) {
      _don = Timer.periodic(const Duration(milliseconds: 2200), (_) {
        if (!_elle && mounted && widget.y.value < 200) {
          widget.kare.value = 3 - widget.kare.value;
        }
      });
    }
  }

  Future<void> _ac() async {
    final c = VideoPlayerController.asset(
      'assets/exercises/$_id.mp4',
      videoPlayerOptions: VideoPlayerOptions(mixWithOthers: true),
    );
    _v = c;
    try {
      await c.initialize();
      if (!mounted) return;
      await c.setLooping(true);
      await c.setVolume(0);
      if (!mounted) return;
      if (MediaQuery.disableAnimationsOf(context)) {
        _elle = true;
      } else {
        await c.play();
      }
      if (mounted) setState(() => _hazir = true);
    } catch (e) {
      // Video açılmazsa kapak kalır.
      debugPrint('Hareket videosu açılmadı: $e');
    }
  }

  void _gorunur() {
    final v = _v;
    if (v == null || !_hazir || _elle) return;
    final gor = widget.y.value < 360;
    if (gor != v.value.isPlaying) gor ? v.play() : v.pause();
  }

  @override
  void dispose() {
    widget.y.removeListener(_gorunur);
    _don?.cancel();
    _v?.dispose();
    super.dispose();
  }

  void _dokun() {
    if (kapakTuru(_id) == KapakTuru.ikiKare) {
      _elle = true;
      widget.kare.value = 3 - widget.kare.value;
      return;
    }
    final v = _v;
    if (v == null || !_hazir) return;
    setState(() => _elle = v.value.isPlaying);
    _elle ? v.pause() : v.play();
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, c) {
      final en = c.maxWidth, boy = c.maxHeight;
      final tur = kapakTuru(_id);
      final v = _v;
      final Widget resim = switch (tur) {
        KapakTuru.video => Stack(
          fit: StackFit.expand,
          children: [
            HareketKapagi(_id),
            if (v != null && _hazir)
              FittedBox(
                fit: BoxFit.cover,
                clipBehavior: Clip.hardEdge,
                alignment: kapakHiza(_id, en, boy),
                child: SizedBox(
                  width: v.value.size.width,
                  height: v.value.size.height,
                  child: VideoPlayer(v),
                ),
              ),
          ],
        ),
        KapakTuru.ikiKare => Stack(
          fit: StackFit.expand,
          children: [
            HareketKapagi(_id, kare: 1),
            ValueListenableBuilder<int>(
              valueListenable: widget.kare,
              builder: (_, k, resim) => AnimatedOpacity(
                opacity: k == 2 ? 1 : 0,
                duration: const Duration(milliseconds: 700),
                curve: Curves.easeInOut,
                child: resim,
              ),
              child: HareketKapagi(_id, kare: 2),
            ),
          ],
        ),
        KapakTuru.foto => HareketKapagi(_id),
        KapakTuru.yok => _Yedek(widget.hareket),
      };
      return Semantics(
        button: tur == KapakTuru.video || tur == KapakTuru.ikiKare,
        label: tur == KapakTuru.ikiKare
            ? context.m('Öteki kareyi göster', 'Show the other frame')
            : tur == KapakTuru.video
            ? context.m('Videoyu durdur ya da oynat', 'Pause or play the video')
            : null,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: tur == KapakTuru.video || tur == KapakTuru.ikiKare
              ? _dokun
              : null,
          child: ClipRect(
            child: Stack(
              fit: StackFit.expand,
              children: [
                ValueListenableBuilder<double>(
                  valueListenable: widget.y,
                  builder: (_, y, k) => Transform.translate(
                    offset: Offset(0, y.clamp(-60.0, boy) * .35),
                    child: k,
                  ),
                  child: RepaintBoundary(child: resim),
                ),
                if (tur == KapakTuru.video && _elle && _hazir)
                  const Center(
                    child: Simge(Cizim.oynat, boy: 62, renk: Renk.kemik),
                  ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

/// İki karenin hangisi: başlangıç ve bitiş.
class KareAdi extends StatelessWidget {
  final ValueNotifier<int> kare;
  const KareAdi(this.kare, {super.key});
  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: ValueListenableBuilder<int>(
      valueListenable: kare,
      builder: (context, kare, _) => Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (final (n, ad) in [
            (1, context.m('Başlangıç', 'Start§starting point')),
            (2, context.m('Bitiş', 'End')),
          ])
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: AnimatedDefaultTextStyle(
                duration: Hareket.orta,
                style:
                    yazi(
                      14.5,
                      k: 680,
                      sat: 1.1,
                      renk: Renk.kemik.withValues(alpha: n == kare ? 1 : .45),
                    ).copyWith(
                      shadows: const [
                        Shadow(color: Color(0x99000000), blurRadius: 6),
                      ],
                    ),
                child: Text(context.sayi(ad)),
              ),
            ),
        ],
      ),
    ),
  );
}

/// Görseli olmayan harekette sahne: gök ve sağda boyalı direk.
class _Yedek extends StatelessWidget {
  final Routine r;
  const _Yedek(this.r);
  @override
  Widget build(BuildContext context) => Stack(
    fit: StackFit.expand,
    children: [
      Image.asset(
        yedekGorsel(r),
        fit: BoxFit.cover,
        alignment: const Alignment(.2, -.2),
        cacheWidth: 900,
        excludeFromSemantics: true,
      ),
      if (r.category == 'exercise' || r.category == 'posture')
        PositionedDirectional(
          end: 0,
          top: 0,
          bottom: 0,
          width: 34,
          child: Image.asset(
            'assets/gokyuzu/direk-boya.webp',
            fit: BoxFit.cover,
            alignment: Alignment.topCenter,
            cacheWidth: 140,
            excludeFromSemantics: true,
          ),
        ),
    ],
  );
}

/// Kapağın altını sayfaya, üstünü saate bağlayan örtü.
class MedyaOrtusu extends StatelessWidget {
  final bool sagKoyu;
  const MedyaOrtusu({super.key, this.sagKoyu = false});
  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: Stack(
      fit: StackFit.expand,
      children: [
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0x9E0F131A),
                Color(0x000F131A),
                Color(0x000F131A),
                Color(0x8C0F131A),
                Color(0xE60F131A),
                Renk.zemin,
              ],
              stops: [0, .24, .5, .74, .9, .985],
            ),
          ),
        ),
        if (sagKoyu)
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: AlignmentDirectional.centerEnd,
                end: AlignmentDirectional.centerStart,
                colors: [Color(0xB30F131A), Color(0x000F131A)],
                stops: [0, .34],
              ),
            ),
          ),
      ],
    ),
  );
}
