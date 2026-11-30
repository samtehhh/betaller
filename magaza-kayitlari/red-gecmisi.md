# BeTaller – mağaza red ve uyarı geçmişi

Bu dosya 30 Kasım 2026'da açıldı. Önceki redler proje hafızasında kayıtlı; buraya henüz taşınmadı.

## Özet: tekrar etmeyeceğimiz şeyler
- Onboarding'de Devam'a hızlı çift dokunma iPad ve telefon boyutunda testle sınanır (`test/onboarding_double_tap_test.dart`) (kaynak: 2026-11-30 red)

- Codemagic'te Xcode ve Flutter sürümü sabit tutulur (`codemagic.yaml`); "latest/stable" değişince build habersiz bozulur (kaynak: 2026-11-30)

## Redler
### 2026-11-30 – App Store – 1.7.7 (141) – production
- **Mağazanın gerekçesi:** Guideline 2.1(a) Performance – App Completeness. İnceleyici iPad Air 11" (M3, iPadOS 27.2.1) cihazında "When were you born" ekranını geçemedi; Devam düğmesi soluk kaldı.
- **Gerçek neden:** Devam'a sayfa geçişi sürerken ikinci kez dokunulunca sayfa sırası ilerliyor, ekran ise geride kalıyordu; düğme ekranda olmayan "Why taller" sorusuna bakıp kilitleniyordu. Kod 1.7.6'da da aynıydı.
- **Ne yaptık:** Geçiş sırasında gelen dokunuşlar yok sayılıyor, geçiş bitince ekran doğru sayfaya oturtuluyor (commit fc746bd). Kalıcı test eklendi.
- **Yeniden gönderim:** 2026-11-30, build 142 (Codemagic #150, commit 35ca18c) → Waiting for Review. Codemagic'te Xcode 27.1/27.2 RevenueCat (purchases-ios SPM) derleme hatası verdi; Xcode 26.6 ve Flutter 3.50.1'e sabitlendi.
- **Kalıcı kural:** Gönderimden önce onboarding'i iPad boyutunda hızlı dokunuşlarla dene.
