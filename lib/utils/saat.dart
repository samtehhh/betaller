/// Saatin ekrandaki yazılışı. Kayıtta saat hep "22:30" biçimindedir
/// (saatYaz); burada yalnız gösterilir.
library;

/// İngilizce arayüzde ve telefon 12 saat kullanıyorsa açılır.
bool saat12 = false;

String _iki(int n) => n.toString().padLeft(2, '0');

/// "22:30" ya da "10:30 PM".
String saatGoster(int dk) {
  final s = dk ~/ 60 % 24, d = _iki(dk % 60);
  return saat12
      ? '${(s + 11) % 12 + 1}:$d\u00A0${s < 12 ? 'AM' : 'PM'}'
      : '${_iki(s)}:$d';
}

/// Kayıttaki "22:30" metninin gösterimi.
String saatGosterMetin(String t) {
  final p = t.split(':');
  final s = int.tryParse(p.first), d = p.length < 2 ? 0 : int.tryParse(p[1]);
  return s == null || d == null ? t : saatGoster(s * 60 + d);
}

/// Cetvelin altındaki saat başı: "18" ya da "6 PM".
String saatBasi(int saat) {
  final s = saat % 24;
  return saat12 ? '${(s + 11) % 12 + 1}\u00A0${s < 12 ? 'AM' : 'PM'}' : _iki(s);
}
