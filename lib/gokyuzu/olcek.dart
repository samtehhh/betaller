import 'package:flutter/material.dart';

/// Büyük iPad'de arayüzün büyüme oranı; telefonda ve küçük tablette 1.
double ekranOlcek = 1;

/// Kutunun ekrandaki yeri, arayüzün kendi ölçüsünde.
Offset ekranYeri(RenderBox b, [Offset o = Offset.zero]) =>
    b.localToGlobal(o) / ekranOlcek;

/// Arayüzü büyük ekranda orantılı büyütür: 13 inç iPad'de sayfa telefon
/// eninde bir şerit gibi kalmaz, yazı ve düğmeler elde tutulan uzaklığa göre
/// irileşir. Bütün ölçüler MediaQuery ile birlikte küçülür, yerleşim bozulmaz.
class EkranOlcegi extends StatelessWidget {
  final Widget child;
  const EkranOlcegi({super.key, required this.child});

  static double oran(Size e) => (e.shortestSide / 780).clamp(1.0, 1.3);

  @override
  Widget build(BuildContext context) {
    final m = MediaQuery.of(context);
    final k = ekranOlcek = oran(m.size);
    return MediaQuery(
      data: k == 1
          ? m
          : m.copyWith(
              size: m.size / k,
              devicePixelRatio: m.devicePixelRatio * k,
              padding: m.padding / k,
              viewPadding: m.viewPadding / k,
              viewInsets: m.viewInsets / k,
              systemGestureInsets: m.systemGestureInsets / k,
            ),
      child: FittedBox(
        fit: BoxFit.fill,
        child: SizedBox(
          width: m.size.width / k,
          height: m.size.height / k,
          child: child,
        ),
      ),
    );
  }
}
