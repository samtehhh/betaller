# BeTaller – mağaza red ve uyarı geçmişi

Bu dosya 30 Kasım 2026'da açıldı. Önceki redler proje hafızasında kayıtlı; buraya henüz taşınmadı.

## Özet: tekrar etmeyeceğimiz şeyler
- Onboarding'de Devam'a hızlı çift dokunma iPad ve telefon boyutunda testle sınanır (`test/onboarding_double_tap_test.dart`) (kaynak: 2026-11-30 red)

## Redler
### 2026-11-30 – App Store – 1.7.7 (141) – production
- **Mağazanın gerekçesi:** Guideline 2.1(a) Performance – App Completeness. İnceleyici iPad Air 11" (M3, iPadOS 27.2.1) cihazında "When were you born" ekranını geçemedi; Devam düğmesi soluk kaldı.
- **Gerçek neden:** Devam'a sayfa geçişi sürerken ikinci kez dokunulunca sayfa sırası ilerliyor, ekran ise geride kalıyordu; düğme ekranda olmayan "Why taller" sorusuna bakıp kilitleniyordu. Kod 1.7.6'da da aynıydı.
- **Ne yaptık:** Geçiş sırasında gelen dokunuşlar yok sayılıyor, geçiş bitince ekran doğru sayfaya oturtuluyor (commit fc746bd). Kalıcı test eklendi.
- **Yeniden gönderim:** 2026-11-30, Codemagic #146 → sonuç bekleniyor
- **Kalıcı kural:** Gönderimden önce onboarding'i iPad boyutunda hızlı dokunuşlarla dene.
