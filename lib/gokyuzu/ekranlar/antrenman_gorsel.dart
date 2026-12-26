import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import '../../utils/exercise_guides.dart';
import '../../utils/move_catalog.dart';
import '../../widgets/exercise_media.dart';
import '../tema.dart';
import 'fotolar.dart';

/// Antrenmanın arkasındaki görüntü. Üç hâli var: bütün ekran video (kapağı
/// hemen görünür), başlangıç ve bitiş kareleri, görseli olmayanlarda gök ve
/// hareketin adımları.
class AntrenmanGorseli extends StatelessWidget {
  final String id;
  final bool oynasin;

  /// Üst çubuğun altı ve alt panelin üstü.
  final double ust, alt;
  const AntrenmanGorseli({
    super.key,
    required this.id,
    required this.oynasin,
    required this.ust,
    required this.alt,
  });

  @override
  Widget build(BuildContext context) => AnimatedSwitcher(
    duration: Hareket.orta,
    layoutBuilder: (simdi, once) =>
        Stack(fit: StackFit.expand, children: [...once, ?simdi]),
    child: KeyedSubtree(
      key: ValueKey(id),
      child: ExerciseMedia.hasClip(id)
          ? _Film(id: id, oynasin: oynasin)
          : ExerciseMedia.hasStills(id)
          ? _IkiKare(id: id, oynasin: oynasin, ust: ust, alt: alt)
          : kHareketFoto.containsKey(id)
          ? _Foto(id: id, ust: ust, alt: alt)
          : _Adimlar(id: id, ust: ust, alt: alt),
    ),
  );
}

class _Film extends StatefulWidget {
  final String id;
  final bool oynasin;
  const _Film({required this.id, required this.oynasin});
  @override
  State<_Film> createState() => _FilmState();
}

class _FilmState extends State<_Film> {
  VideoPlayerController? _v;
  bool _hazir = false;

  @override
  void initState() {
    super.initState();
    unawaited(_ac());
  }

  Future<void> _ac() async {
    final v = VideoPlayerController.asset(
      'assets/exercises/${widget.id}.mp4',
      videoPlayerOptions: VideoPlayerOptions(mixWithOthers: true),
    );
    _v = v;
    try {
      await v.initialize();
      if (!mounted) return;
      await v.setLooping(true);
      await v.setVolume(0);
      if (!mounted) return;
      setState(() => _hazir = v.value.isInitialized);
      _uy();
    } catch (_) {
      // Açılmayan video için kapak durur; antrenman etkilenmez.
      if (mounted) setState(() => _hazir = false);
    }
  }

  void _uy() {
    final v = _v;
    if (v == null || !_hazir) return;
    final sakin = MediaQuery.disableAnimationsOf(context);
    unawaited(
      (widget.oynasin && !sakin ? v.play() : v.pause()).catchError((_) {}),
    );
  }

  @override
  void didUpdateWidget(_Film e) {
    super.didUpdateWidget(e);
    if (e.oynasin != widget.oynasin) _uy();
  }

  @override
  void dispose() {
    unawaited(_v?.dispose().catchError((_) {}));
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final v = _v;
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(
          ExerciseMedia.posterFor(widget.id),
          fit: BoxFit.cover,
          gaplessPlayback: true,
          excludeFromSemantics: true,
        ),
        if (v != null && _hazir)
          FittedBox(
            fit: BoxFit.cover,
            clipBehavior: Clip.hardEdge,
            child: SizedBox(
              width: v.value.size.width,
              height: v.value.size.height,
              child: VideoPlayer(v),
            ),
          ),
      ],
    );
  }
}

/// Başlangıç ve bitiş kareleri alt alta; ışık ağırca birinden ötekine geçer.
class _IkiKare extends StatefulWidget {
  final String id;
  final bool oynasin;
  final double ust, alt;
  const _IkiKare({
    required this.id,
    required this.oynasin,
    required this.ust,
    required this.alt,
  });
  @override
  State<_IkiKare> createState() => _IkiKareState();
}

class _IkiKareState extends State<_IkiKare> {
  Timer? _t;
  int _n = 0;

  @override
  void initState() {
    super.initState();
    _t = Timer.periodic(const Duration(milliseconds: 2400), (_) {
      if (mounted && widget.oynasin) setState(() => _n = 1 - _n);
    });
  }

  @override
  void dispose() {
    _t?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: Renk.zemin,
    child: LayoutBuilder(
      builder: (context, c) {
        final h = (widget.alt - widget.ust - 4) / 2;
        final dpr = MediaQuery.devicePixelRatioOf(context);
        return Stack(
          children: [
            for (var i = 0; i < 2; i++)
              Positioned(
                left: 0,
                right: 0,
                top: widget.ust + i * (h + 4),
                height: h,
                child: AnimatedOpacity(
                  opacity: _n == i ? 1 : .34,
                  duration: const Duration(milliseconds: 700),
                  curve: Curves.easeInOut,
                  child: Image.asset(
                    ExerciseMedia.stillFor(widget.id, i + 1),
                    fit: BoxFit.cover,
                    cacheWidth: (c.maxWidth * dpr).ceil().clamp(1, 850),
                    gaplessPlayback: true,
                    excludeFromSemantics: true,
                  ),
                ),
              ),
          ],
        );
      },
    ),
  );
}

/// Tek fotoğraflı hareket: üst çubuğun altından panele iner, kişi ortada
/// kalacak biçimde kırpılır. Adım panelde sırayla yazar.
class _Foto extends StatelessWidget {
  final String id;
  final double ust, alt;
  const _Foto({required this.id, required this.ust, required this.alt});

  @override
  Widget build(BuildContext context) {
    final en = MediaQuery.sizeOf(context).width;
    final boy = math.min(alt - ust, en / 1.08);
    return ColoredBox(
      color: Renk.zemin,
      child: Stack(
        children: [
          Positioned(
            left: 0,
            right: 0,
            top: ust + (alt - ust - boy) * .45,
            height: boy,
            child: ShaderMask(
              shaderCallback: (r) => const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0x00FFFFFF),
                  Colors.white,
                  Colors.white,
                  Color(0x00FFFFFF),
                ],
                stops: [0, .12, .84, 1],
              ).createShader(r),
              blendMode: BlendMode.dstIn,
              child: Image.asset(
                hareketFoto(id),
                fit: BoxFit.cover,
                alignment: fotoHiza(kHareketFoto[id]!, en / boy, 1.5),
                gaplessPlayback: true,
                excludeFromSemantics: true,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Görseli olmayan hareket: gök ve okunacak büyüklükte adımlar.
class _Adimlar extends StatelessWidget {
  final String id;
  final double ust, alt;
  const _Adimlar({required this.id, required this.ust, required this.alt});

  @override
  Widget build(BuildContext context) {
    final g = exerciseGuide(id, moveTextKey(Localizations.localeOf(context)));
    final adim = g?.steps ?? const <String>[];
    final pota = moveGroupOf(id) == MoveGroup.jump;
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(
          'assets/gokyuzu/gok-ikindi.webp',
          fit: BoxFit.cover,
          alignment: Alignment.topCenter,
          gaplessPlayback: true,
          excludeFromSemantics: true,
        ),
        ColoredBox(color: Color.fromRGBO(15, 19, 26, pota ? .5 : .46)),
        PositionedDirectional(
          start: Olcu.kenar,
          end: 96,
          top: ust + 6,
          height: alt - ust - 12,
          child: Align(
            alignment: AlignmentDirectional.topStart,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.topStart,
              child: SizedBox(
                width: MediaQuery.sizeOf(context).width - Olcu.kenar - 96,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (var i = 0; i < adim.length; i++)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: 32,
                              child: Text(
                                context.sayi('${i + 1}'),
                                style: dar(30, g: 70),
                              ),
                            ),
                            Expanded(
                              child: Text(
                                context.sayi(adim[i]),
                                style: yazi(17, k: 560, sat: 1.32),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
