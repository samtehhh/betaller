# Çevirmen brifi: BeTaller yeni arayüzü

BeTaller, boyunu ve büyümesini takip eden bir iPhone uygulaması (12-24 yaş ağırlıklı). Kullanıcı sabah boyunu
duvarda ölçer, günlük antrenman, su, öğün ve uyku takip eder, büyüme grafiğini görür. "Reading" = bir boy ölçümü.
"Move" = antrenman hareketi. "Pro" = ücretli sürüm (çevrilmez). "BeTaller", "App Store" çevrilmez.

## Dosyalar (çalışma ağacının kökünden)
- `tool/gokyuzu_dil/liste_<dil>.txt`: satır başına `numara <TAB> İngilizce <TAB> [değerler] <TAB> TR: Türkçesi <TAB> @ekran`.
  İngilizce ve Türkçe anlamca eştir; Türkçe, İngilizcenin belirsiz kaldığı yerde neyin kastedildiğini söyler.
  `[değerler]` {0}, {1} yerine ne girdiğini kod ifadesiyle gösterir (ör. `gun` gün sayısı, `cm(f)` "3 cm" gibi).
- `lib/l10n/app_<dil>.arb`: uygulamanın bugün yayında olan çevirisi. Terimleri (boy, ölçüm, seri, antrenman,
  duruş, hatırlatıcı, sekme adları) ve hitap biçimini (sen/siz) buradan al; aynı terim iki türlü yazılmaz.
- Çıktı: scratchpad altında kendi klasörüne `<dil>_1.json`, `<dil>_2.json` … biçim `{"12": "çeviri", "13": "…"}`.
  Yaklaşık 250-300 metinlik parçalarla yaz. Sonra birleştir ve denetle:
  `py -3 tool/gokyuzu_dil/uret.py al <dil> <parça1> <parça2> …`  (sonunda denetimi de basar)
  Yalnız denetim: `py -3 tool/gokyuzu_dil/uret.py denetle <dil>`
  `uret.py yaz` komutunu ÇALIŞTIRMA; Dart dosyalarına ve listelere dokunma. git komutu çalıştırma.

## Nasıl çevrilir
1. Ana dili o olan 20 yaşında birinin iyi bir uygulamada okuyacağı cümle. Kelime kelime çeviri değil; kısa, sade, gündelik.
   Satış dili, ünlem yığını, uzun tire (— ya da –), "X değil Y" kalıbı yok. Kaynaktaki sakin ton korunur.
2. Yer dar: düğme, sekme, etiket ve başlıklar İngilizcesinden en çok ~1,4 kat uzun olsun. Denetimdeki "UZUN" uyarılarını
   kısalt; gerçekten kısalmıyorsa ve cümle/paragrafsa kalabilir.
3. {0}, {1} aynen kalır, sırası dile göre değişebilir, hepsi kullanılır. Değer çekim eki istemeyecek biçimde cümle kur
   (değer nominatif girer: ad, sayı+birim, ay adı, saat).
4. Sayıya göre değişen kelime: `{0|one=день|few=дня|many=дней|other=дня}` yazılabilir; `other` şart; # sayının kendisidir,
   ör. `{0|one=# день|few=# дня|many=# дней|other=# дня}`. İngilizcede tekil hâl ayrı metin olarak durur ("1 day to go"), {0}
   geçen çoğul metin 2 ve üstüdür ama birçok dilde (ru, pl, ar) yine de ayrım ister. Ayrım istemeyen dilde yazma.
   Sayısı ekranda ayrı duran çıplak birimde ("day", "days") her sayıya uyan kısa biçimi seç (ru "дн.").
5. Boşlukla ya da noktayla başlayan/biten metinler (' of 3 steps', 'Tomorrow ', '. Reminder at {0}.') yan yana eklenir:
   baştaki ve sondaki boşluk aynen kalır (Çince, Japonca, Tayca gibi boşluksuz dillerde kaldırılabilir).
6. `§` işaretinden sonrası çevirmene nottur ("Back§body part" = sırt/omuz bölgesi): çeviriye yazılmaz.
7. Kaynaktaki bölünmez boşluk (\xa0) sayı ile birim arasında korunur; Çince/Japonca/Korecede gerek yoksa kaldırılır.
8. Satır sonu (\n) sayısı aynı kalır.
9. Tırnak ve noktalama o dilin alışkanlığında (« », „ “, 。、, İspanyolca ¿ ¡).
10. İnç/feet yazan metinler olduğu gibi çevrilir. "h", "min", "s" kısaltmaları o dilde kullanılan kısaltmayla.
11. @ekran `ek` olan ilk kişi ağızlı cümleler gerçek kullanıcı yorumlarıdır: gündelik, kusurlu ağızla çevir, güzelleştirme.
12. Makale, besin ve tarif metinleri tam ve doğru çevrilir; sayılar, dereceler ve ölçüler değişmez (cup/tbsp o dilde
    bilinen karşılığı; gram olanlar aynen).

## Bitince
Kendi çevirini baştan sona bir kez yeniden oku: aynı terim tutarlı mı, sen/siz karışmış mı, İngilizce kalan var mı.
Denetim `eksik 0` ve yer tutucu/bozuk ayraç sorunu 0 olmalı.
