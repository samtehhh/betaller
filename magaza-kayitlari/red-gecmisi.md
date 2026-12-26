# BeTaller – mağaza red ve uyarı geçmişi

Bu dosya 30 Kasım 2026'da açıldı. Ekim ayındaki iki red 26 Aralık 2026'da eklendi.

## Özet: tekrar etmeyeceğimiz şeyler
- Onboarding'de Devam'a hızlı çift dokunma iPad ve telefon boyutunda testle sınanır (`test/onboarding_double_tap_test.dart`) (kaynak: 2026-11-30 red)

- Yeni başlangıç akışı da aynı sınavdan geçer: iPad Air 11 ve iPhone SE'de 16, 60, 180 ve 320 ms arayla çift dokunma (`test/gokyuzu/baslangic_cift_dokunus_test.dart`)

- Satın alma ekranında en büyük fiyat yazısı, gerçekten çekilecek tutardır; haftalık karşılık ya da deneme yazısı ondan büyük olmaz (kaynak: 2026-10-05 red)

- Abonelik ya da ürün metni değiştiyse o metinler de sürümle birlikte incelemeye gönderilir (kaynak: 2026-10-28 red)

- Codemagic'te Xcode ve Flutter sürümü sabit tutulur (`codemagic.yaml`); "latest/stable" değişince build habersiz bozulur (kaynak: 2026-11-30)

## Redler
### 2026-11-30 – App Store – 1.7.7 (141) – production
- **Mağazanın gerekçesi:** Guideline 2.1(a) Performance – App Completeness. İnceleyici iPad Air 11" (M3, iPadOS 27.2.1) cihazında "When were you born" ekranını geçemedi; Devam düğmesi soluk kaldı.
- **Gerçek neden:** Devam'a sayfa geçişi sürerken ikinci kez dokunulunca sayfa sırası ilerliyor, ekran ise geride kalıyordu; düğme ekranda olmayan "Why taller" sorusuna bakıp kilitleniyordu. Kod 1.7.6'da da aynıydı.
- **Ne yaptık:** Geçiş sırasında gelen dokunuşlar yok sayılıyor, geçiş bitince ekran doğru sayfaya oturtuluyor (commit fc746bd). Kalıcı test eklendi.
- **Yeniden gönderim:** 2026-11-30, build 142 (Codemagic #150, commit 35ca18c) → Waiting for Review. Codemagic'te Xcode 27.1/27.2 RevenueCat (purchases-ios SPM) derleme hatası verdi; Xcode 26.6 ve Flutter 3.50.1'e sabitlendi.
- **Kalıcı kural:** Gönderimden önce onboarding'i iPad boyutunda hızlı dokunuşlarla dene.

### 2026-10-28 – App Store – 1.7.3 (132) – production
- **Mağazanın gerekçesi:** Guideline 2.1(b). Haftalık ve aylık satın almalar incelemeye gönderilmemiş.
- **Gerçek neden:** Ürünler onaylıydı ama o sürümde eklenen 26 yeni abonelik, grup ve ömür boyu metni "gönderime hazırlanıyor" durumunda kalmıştı.
- **Ne yaptık:** Üç abonelik ve ömür boyu ürün ayrıca incelemeye gönderildi, sürüm build 133 ile yeniden gönderildi.
- **Kalıcı kural:** Gönderimden önce bütün abonelik ve ürün metinleri "onaylı" ya da "incelemede" mi diye bak.

### 2026-10-05 – App Store – 1.6.3 (35) – production
- **Mağazanın gerekçesi:** Guideline 3.1.2(c). Yıllık satırda haftalık karşılık ("$0.77/week"), çekilecek tutardan daha öndeydi.
- **Ne yaptık:** Her satırda çekilecek tutar ve dönemi en büyük fiyat yazısı oldu, rozetler küçüldü, deneme şeridi kalktı (commit 9d70feb).
- **Kalıcı kural:** Haftalık karşılık ve deneme yazısı, çekilecek tutardan küçük ve onun altında durur.
