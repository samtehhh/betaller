// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get navHome => 'Ana Sayfa';

  @override
  String get navAnalysis => 'Analiz';

  @override
  String get navRoutines => 'Planım';

  @override
  String get disciplineTitle => 'Disiplin';

  @override
  String get disciplineProgramTitle => 'Disiplin programı';

  @override
  String disciplineJourneyDay(int done, int total) {
    return '$done/$total gün';
  }

  @override
  String get disciplineCompleteDay => 'Günü tamamla';

  @override
  String disciplineDayN(int n) {
    return '$n. gün';
  }

  @override
  String get disciplineLevels => 'Seviyeler';

  @override
  String get disciplineLevelDone => 'Tamamlandı';

  @override
  String get disciplineLocked => 'Kilitli';

  @override
  String get disciplineTodayIs => 'Bugün';

  @override
  String get disciplineToday => 'Bugün';

  @override
  String get disciplineTodayPlan => 'Bugünün planı';

  @override
  String get disciplineWeek => 'Bu hafta';

  @override
  String get disciplineMonth => 'Bu ay';

  @override
  String get disciplineLevel => 'Disiplin Seviyesi';

  @override
  String disciplineStreakDays(int days) {
    return '$days gün seri';
  }

  @override
  String disciplineToNext(int days) {
    return 'Sonraki seviyeye $days gün';
  }

  @override
  String get disciplineMaxTier => 'En üst seviyedesin';

  @override
  String get disciplineTierSpark => 'Kıvılcım';

  @override
  String get disciplineTierSteady => 'İstikrar';

  @override
  String get disciplineTierSharp => 'Keskin';

  @override
  String get disciplineTierSolid => 'Sağlam';

  @override
  String get disciplineTierRelentless => 'Amansız';

  @override
  String get disciplineTierUnbroken => 'Kırılmaz';

  @override
  String get disciplineTierLegend => 'Efsane';

  @override
  String get goalPerfectDays => 'Planı tam bitirdiğin gün';

  @override
  String get goalWorkouts => 'Antrenman';

  @override
  String get goalMeasurement => 'Boy ölçümü';

  @override
  String get goalPhoto => 'İlerleme fotoğrafı';

  @override
  String get goalPostureCheck => 'Postür analizi';

  @override
  String get disciplineAllDone => 'Bugünü tamamladın';

  @override
  String disciplineDayProgress(int done, int total) {
    return '$done/$total tamamlandı';
  }

  @override
  String get navProgress => 'İlerleme';

  @override
  String get trackingSection => 'Takip araçların';

  @override
  String get photosBenefit =>
      'Öncesi ve sonrası yan yana. Değişimini rakamla değil gözünle gör.';

  @override
  String get postureBenefit =>
      'Baş, omuzlar ve bel. Dik durmak gerçek boyunun 2-3 cm\'ye kadar daha fazlasını gösterir.';

  @override
  String get reportBenefit => 'Haftanı gün gün puanla, nerede aksadığını gör.';

  @override
  String get photosCta => 'Fotoğraf ekle';

  @override
  String get postureCta => 'Analiz et';

  @override
  String get reportCta => 'Raporu aç';

  @override
  String get toolStateReady => 'Hazır';

  @override
  String get photosSummaryEmpty => 'İlk fotoğrafını ekle';

  @override
  String photosSummaryCount(int count) {
    return '$count fotoğraf';
  }

  @override
  String get postureSummaryEmpty => 'Henüz analiz yok';

  @override
  String postureSummaryScore(int score) {
    return '$score/100 duruş';
  }

  @override
  String get navProfile => 'Profil';

  @override
  String greeting(String name) {
    return 'Merhaba, $name';
  }

  @override
  String get currentHeight => 'Mevcut Boy';

  @override
  String get target => 'Hedef';

  @override
  String completed(String pct) {
    return '%$pct tamamlandı';
  }

  @override
  String remaining(String cm, String unit) {
    return '+$cm $unit kaldı';
  }

  @override
  String get updateAnalysis => 'Analizi Güncelle';

  @override
  String get analysisSubtitle => 'Geçmiş boy ve alışkanlıklardan tahmin al';

  @override
  String get dailyRoutines => 'Günlük Rutinler';

  @override
  String get allRoutinesDone => 'Tüm rutinler tamamlandı!';

  @override
  String get water => 'Su';

  @override
  String get sleep => 'Uyku';

  @override
  String get growthSummary => 'Büyüme Özeti';

  @override
  String get total => 'TOPLAM';

  @override
  String get last => 'SON';

  @override
  String get measurement => 'ÖLÇÜM';

  @override
  String get dailyTip => 'Günün İpucu';

  @override
  String get waterTracking => 'Su Takibi';

  @override
  String get waterGoalReached => 'Günlük hedef doldu';

  @override
  String waterRemaining(String amount) {
    return '$amount kaldı';
  }

  @override
  String get undo => 'Geri al';

  @override
  String waterToday(String amount) {
    return 'Bugün: $amount L';
  }

  @override
  String get sleepTracking => 'Uyku Takibi';

  @override
  String sleepTarget(String hours) {
    return 'Hedef: $hours saat';
  }

  @override
  String get hours => 'saat';

  @override
  String get save => 'Kaydet';

  @override
  String get cancel => 'İptal';

  @override
  String get analysis => 'Analiz';

  @override
  String get betallerScore => 'BeTaller Puanı';

  @override
  String get genetic => 'Genetik';

  @override
  String get growth => 'Büyüme';

  @override
  String get nutrition => 'Beslenme';

  @override
  String get sleepLabel => 'Uyku';

  @override
  String get discipline => 'Disiplin';

  @override
  String get improveScore => 'Puanını Yükselt';

  @override
  String gradeProgress(String current, String next) {
    return '$current → $next';
  }

  @override
  String get nutritionCritical => 'Beslenme Kritik!';

  @override
  String get nutritionStrengthen => 'Beslenmeyi Güçlendir';

  @override
  String get sleepRecordAdd => 'Uyku Kaydı Ekle';

  @override
  String get sleepPoor => 'Kötü Uyku Düzeni';

  @override
  String get sleepImprove => 'Uykuyu İyileştir';

  @override
  String get startToday => 'Bugün Başla!';

  @override
  String routinesRemaining(int count) {
    return '$count Rutin Kaldı';
  }

  @override
  String get keepStreak => 'Seriyi Koru';

  @override
  String get addFirstMeasurement => 'İlk Ölçümü Ekle';

  @override
  String get addMeasurement => 'Ölçüm Ekle';

  @override
  String waterHalfNotReached(String amount) {
    return 'Bugün su hedefinizin yarısına ulaşamadınız. ${amount}L daha için.';
  }

  @override
  String waterAlmostDone(String amount) {
    return 'Su hedefinize ${amount}L kaldı. Neredeyse tamam!';
  }

  @override
  String bmiLow(String bmi) {
    return 'BMI değeriniz $bmi — biraz düşük. Protein ve kalori alımını artırın.';
  }

  @override
  String get bodyFactsTitle => 'Vücut Bilgilerin';

  @override
  String get dailyNeedsTitle => 'Günlük Alman Gerekenler';

  @override
  String bmiHigh(String bmi) {
    return 'BMI değeriniz $bmi — biraz yüksek. Sağlıklı beslenmeye odaklanın.';
  }

  @override
  String get nutritionDefault =>
      'Su hedefini tamamla ve dengeli beslenmeyi sürdür.';

  @override
  String sleepNoRecord(String hours) {
    return 'Bugün uyku kaydı yok. $hours saat hedefleyin ve kaydedin.';
  }

  @override
  String sleepInsufficient(String current, String missing) {
    return 'Bugün $current saat uyudunuz — $missing saat eksik. Daha erken yatın!';
  }

  @override
  String sleepAlmost(String hours) {
    return 'Neredeyse tamam. $hours saate ulaşmak büyüme hormonunu en üst düzeye çıkaracak.';
  }

  @override
  String get sleepGood => 'Harika uyku düzeni! Böyle devam edin.';

  @override
  String noRoutinesDone(int total) {
    return 'Bugün hiç rutin tamamlanmadı. $total rutinden birine başlayın!';
  }

  @override
  String routinesPartial(int done, int total, int left) {
    return 'Bugün $done/$total rutin tamamlandı. $left tane daha!';
  }

  @override
  String streakBuilding(int needed) {
    return 'Bugün harika gidiyorsun! Seri başlatmak için $needed gün daha.';
  }

  @override
  String streakContinue(int days) {
    return '$days günlük seri! Devam ettikçe puanın yükselir.';
  }

  @override
  String get noMeasurements =>
      'Henüz boy ölçümü yok. Doğru tahminler için ilk ölçümünüzü ekleyin.';

  @override
  String fewMeasurements(int count) {
    return 'Büyüme hızını hesaplamak için $count ölçüm daha ekleyin.';
  }

  @override
  String goodMeasurements(int count) {
    return '$count ölçümünüz var. 5\'e ulaşmak doğruluğu büyük ölçüde artıracak.';
  }

  @override
  String get keepMeasuring =>
      'Ölçüm eklemeye devam edin. Her yeni veri tahminleri iyileştirir.';

  @override
  String get heightPrediction => 'Boy Tahmini';

  @override
  String get predictedHeightAt21 => '21 yaşında tahmini boy';

  @override
  String get predictionMethod =>
      'Genetik (anne-baba), büyüme hızı, BMI ve yaş verileri birleştirilerek hesaplandı.';

  @override
  String get growthStatus => 'Büyüme Durumu';

  @override
  String get growthRemaining => 'Önündeki potansiyel';

  @override
  String get growthBreakdown => 'Bu santimler nereden geliyor';

  @override
  String get geneticGainLabel => 'Genetik Kazanım';

  @override
  String get lifestyleLabel => 'Yaşam Tarzı';

  @override
  String get geneticCeilingLabel => 'Tavan';

  @override
  String get reachableTargetHeight => 'Ulaşabileceğin hedef boy';

  @override
  String get geneticCeilingProgress => 'Genetik tavana ilerleme';

  @override
  String get completionLabel => 'TAMAMLANMA';

  @override
  String get growthVelocity => 'BÜYÜME HIZI';

  @override
  String get noData => 'VERİ YOK';

  @override
  String growthRate(String rating) {
    return 'Büyüme hızı: $rating';
  }

  @override
  String get bmi => 'BMI';

  @override
  String get calories => 'Kalori';

  @override
  String get kcalDay => 'kcal/gün';

  @override
  String get daily => 'günlük';

  @override
  String get protein => 'Protein';

  @override
  String get minimum => 'minimum';

  @override
  String get age => 'Yaş';

  @override
  String get male => 'Erkek';

  @override
  String get female => 'Kadın';

  @override
  String get yearlyPrediction => 'YILLIK TAHMİN';

  @override
  String ageYear(int age) {
    return '$age yaş';
  }

  @override
  String get progressTitle => 'İlerleme Takibi';

  @override
  String get totalGrowth => 'Toplam';

  @override
  String get lastDiff => 'Son Fark';

  @override
  String get measurementCount => 'Ölçüm';

  @override
  String get heightChart => 'Boy Grafiği';

  @override
  String get chartMinData => 'Grafik için en az 2 ölçüm gerekli';

  @override
  String get chartInstruction => 'İlerleme grafiğini görmek için ölçüm ekle!';

  @override
  String get addMeasurementButton => 'YENİ ÖLÇÜM EKLE';

  @override
  String get measurementHistory => 'ÖLÇÜM GEÇMİŞİ';

  @override
  String get deleteTitle => 'Ölçümü Sil';

  @override
  String get deleteMessage => 'Bu ölçümü silmek istediğine emin misin?';

  @override
  String get dismiss => 'İptal';

  @override
  String get delete => 'Sil';

  @override
  String get newMeasurement => 'Yeni Boy Ölçümü';

  @override
  String get routines => 'Rutinler';

  @override
  String streakDays(int days) {
    return '$days Gün';
  }

  @override
  String get progressStatus => 'İlerleme Durumu';

  @override
  String get completedLabel => 'Tamamlandı!';

  @override
  String get all => 'Tümü';

  @override
  String get exercise => 'Egzersiz';

  @override
  String get posture => 'Duruş';

  @override
  String bestStreak(int days) {
    return 'En iyi: $days gün';
  }

  @override
  String get editProfile => 'Profili Düzenle';

  @override
  String get editProfileSubtitle => 'Boy, kilo, yaş bilgilerini güncelle';

  @override
  String get name => 'İsim';

  @override
  String birthDate(String date) {
    return 'Doğum: $date';
  }

  @override
  String get heightCm => 'Boy (cm)';

  @override
  String get weightKg => 'Kilo (kg)';

  @override
  String get fatherHeight => 'Baba Boyu (cm)';

  @override
  String get motherHeight => 'Anne Boyu (cm)';

  @override
  String get notifications => 'Bildirimler';

  @override
  String get reminderNextLabel => 'Sıradaki hatırlatıcı';

  @override
  String get reminderManageHint => 'Hatırlatıcılarını düzenle';

  @override
  String get reminderOffCta => 'Bildirimleri aç';

  @override
  String get stateOn => 'Açık';

  @override
  String get stateOff => 'Kapalı';

  @override
  String get reminderMasterTitle => 'Bildirimler';

  @override
  String reminderActiveCount(int count) {
    return '$count hatırlatıcı açık';
  }

  @override
  String get reminderBuiltIn => 'Hazır hatırlatıcılar';

  @override
  String get reminderYourOwn => 'Kendi hatırlatıcıların';

  @override
  String get reminderAdd => 'Hatırlatıcı ekle';

  @override
  String get reminderDays => 'Günler';

  @override
  String get reminderEveryDay => 'Her gün';

  @override
  String get reminderLabelHint => 'Ne hatırlatalım?';

  @override
  String get reminderEmptyHint =>
      'Kendi hatırlatıcını ekle: antrenman, vitamin, esneme, ne istersen.';

  @override
  String get reminderCustom => 'Hatırlatıcı';

  @override
  String get reminderCustomBody => 'Planladığın zaman geldi.';

  @override
  String get reminderExercise => 'Egzersiz';

  @override
  String get reminderNutrition => 'Beslenme';

  @override
  String get reminderWater => 'Su';

  @override
  String get reminderPosture => 'Duruş';

  @override
  String get reminderRoutine => 'Günlük rutin';

  @override
  String get reminderSleep => 'Uyku';

  @override
  String get reminderMeasurement => 'Boy ölçümü';

  @override
  String get notificationsOn => 'Hatırlatmalar açık';

  @override
  String get notificationsOff => 'Hatırlatmalar kapalı';

  @override
  String get premium => 'Premium\'a Yükselt';

  @override
  String get premiumSubtitle => 'Tüm özelliklerin kilidini aç';

  @override
  String get rateUs => 'Bizi Değerlendir';

  @override
  String get rateSubtitle => 'Uygulamayı beğendin mi? 5 yıldız ver!';

  @override
  String get share => 'Uygulamayı Paylaş';

  @override
  String get shareSubtitle => 'Arkadaşlarına BeTaller\'ı anlat';

  @override
  String get shareText =>
      'BeTaller ile büyüme potansiyelimi keşfettim! Sen de dene: https://apps.apple.com/app/id6761445065';

  @override
  String get feedback => 'Geri Bildirim';

  @override
  String get feedbackSubtitle => 'Bize ulaşın';

  @override
  String get resetData => 'Tüm Verileri Sıfırla';

  @override
  String get resetSubtitle => 'Tüm veriler silinecek';

  @override
  String get resetTitle => 'Verileri Sıfırla';

  @override
  String get resetMessage =>
      'Tüm veriler silinecek ve giriş ekranına döneceksin. Bu işlem geri alınamaz!';

  @override
  String get reset => 'Sıfırla';

  @override
  String get premiumSoon => 'Premium yakında geliyor!';

  @override
  String get brandingSubtitle => 'Boy potansiyelini keşfet';

  @override
  String get statistics => 'İstatistikler';

  @override
  String get profileGroupSupport => 'Destek';

  @override
  String get profileGroupAccount => 'Hesap';

  @override
  String get profileGroupApp => 'Uygulama';

  @override
  String get profileGroupDanger => 'Tehlikeli bölge';

  @override
  String profileMemberSince(String date) {
    return '$date tarihinden beri';
  }

  @override
  String get profileYourJourney => 'Yolculuğun';

  @override
  String get profileTotalGrowth => 'Toplam';

  @override
  String get currentStreak => 'Mevcut Seri';

  @override
  String get bestStreakLabel => 'En İyi Seri';

  @override
  String get achievementLabel => 'Başarım';

  @override
  String get achievements => 'Başarımlar';

  @override
  String get achievementUnlockedTitle => '🏆 Başarım kazandın!';

  @override
  String get reminderTapHint =>
      'Saatini ve günlerini değiştirmek için üzerine dokun';

  @override
  String get earned => 'Kazanıldı!';

  @override
  String get notEarned => 'Henüz kazanılmadı';

  @override
  String get ok => 'Tamam';

  @override
  String get language => 'Dil';

  @override
  String get languageSubtitle => 'Uygulama dilini değiştir';

  @override
  String get onboardingTitle => 'BeTaller';

  @override
  String get onboardingSubtitle => 'Boy potansiyelini keşfet';

  @override
  String get onboardingMeetYou => 'Seni Tanıyalım';

  @override
  String get onboardingInfoNeeded => 'Analiz için temel bilgiler gerekli.';

  @override
  String get gender => 'CİNSİYET';

  @override
  String get birthDateLabel => 'DOĞUM TARİHİ';

  @override
  String get bodyMeasurements => 'Vücut Ölçüleri';

  @override
  String get bodyInfo => 'Analiz için mevcut boy ve kilonuz gerekli.';

  @override
  String get geneticData => 'Genetik Veriler';

  @override
  String get geneticInfo =>
      'Anne-baba boyları genetik potansiyelinizi belirler.';

  @override
  String get pastHeights => 'Geçmiş Boylar';

  @override
  String get pastHeightsInfo =>
      'Farklı yaşlarda hatırladığın boyları gir. Boş bırakabilirsin.';

  @override
  String get heightHint => 'Boy gir...';

  @override
  String get ageLabel => 'yaş';

  @override
  String get habits => 'Alışkanlıkların';

  @override
  String get habitsInfo => 'Yaşam tarzınız tahminleri doğrudan etkiler.';

  @override
  String get weeklyExercise => 'Haftalık Egzersiz';

  @override
  String get dailySleep => 'Günlük Uyku';

  @override
  String get nutritionQuality => 'BESLENME KALİTESİ';

  @override
  String get nutritionDesc => 'Protein, süt ürünleri, sebze, meyve tüketimi';

  @override
  String get nutritionBad => 'Kötü';

  @override
  String get nutritionPoor => 'Zayıf';

  @override
  String get nutritionMedium => 'Orta';

  @override
  String get nutritionGood => 'İyi';

  @override
  String get nutritionGreat => 'Harika';

  @override
  String get startAnalysis => 'Analizi Başlat';

  @override
  String get continueBtn => 'Devam';

  @override
  String get analyzeBtn => 'Analiz Et';

  @override
  String get analyzing => 'Analiz Ediliyor';

  @override
  String get analysisComplete => 'Tamamlandı!';

  @override
  String get analysisDataReceivedTitle => 'Verilerin Alındı';

  @override
  String get analysisDataReceivedSubtitle => 'Analiz başlıyor...';

  @override
  String get yourScore => 'BeTaller Puanın';

  @override
  String get letsStart => 'Hadi Başlayalım';

  @override
  String get splashJourneySubtitle => 'Yolculuğun başlıyor. 🚀';

  @override
  String get splashPlanSubtitle =>
      'Sana özel plan hazır.\nBoy potansiyelini keşfetmeye hazır mısın?';

  @override
  String get doneBtn => 'Tamam';

  @override
  String get analysisStep1 => 'Genetik veriler analiz ediliyor...';

  @override
  String get analysisStep2 => 'Büyüme hızı hesaplanıyor...';

  @override
  String get analysisStep3 => 'Beslenme ve uyku verileri işleniyor...';

  @override
  String get analysisStep4 => 'Boy tahmini oluşturuluyor...';

  @override
  String get analysisStep5 => 'BeTaller puanı hesaplanıyor...';

  @override
  String growthPotential(String cm, String unit) {
    return '+$cm $unit büyüme potansiyeli';
  }

  @override
  String get heightAt21 => '21 yaşında';

  @override
  String confidenceLevel(String pct) {
    return '%$pct güven düzeyi';
  }

  @override
  String heightRange(String min, String max, String unit) {
    return '$min - $max $unit aralığı';
  }

  @override
  String get currentLabel => 'MEVCUT';

  @override
  String get predictedLabel => 'TAHMİNİ';

  @override
  String get yearlyPredictions => 'Yıllık Tahminler';

  @override
  String get tipMorningMeasure =>
      'Boyunu sabah ölç. Gün içinde disklere binen basınç boyu biraz kısaltır, en doğru ölçüm sabah yapılır.';

  @override
  String get tipProteinSpread =>
      'Protein alımını öğünlere yay. Hepsini bir seferde yeme, her öğünde protein al.';

  @override
  String get tipGrowthHormone =>
      'Büyüme hormonu uyku sırasında zirve yapar. Gece 22:00-02:00 arası uykuda ol!';

  @override
  String get tipVitaminD =>
      'Günde 15 dakika güneşlenmek D vitamini üretimini artırır. D vitamini kalsiyum emilimi için gereklidir.';

  @override
  String get tipBarHanging =>
      'Barfiks çubuğunda asılmak omuzlarını ve sırtını esnetir. Günde 3x30 saniye dene.';

  @override
  String get tipSwimming =>
      'Yüzme, tüm vücut çalıştıran ve boy uzamayı destekleyen en iyi spordur.';

  @override
  String get tipStress =>
      'Stres büyüme hormonunu baskılar. Meditasyon ve yoga ile stresini azalt.';

  @override
  String get routineMorningStretch => 'Sabah Esneme';

  @override
  String get routineMorningStretchDesc =>
      'Uyanır uyanmaz 10 dakika esneme yap. Omurga ve bacak kaslarını esnet.';

  @override
  String get routineBarHanging => 'Barfiks Çubuğunda Asılma';

  @override
  String get routineBarHangingDesc =>
      'Omuzlarını ve sırtını esnetmek için barfiks çubuğuna asıl. 3 set x 30 saniye.';

  @override
  String get routineCobraStretch => 'Kobra Esneme';

  @override
  String get routineCobraStretchDesc =>
      'Yüzüstü yat ve üst gövdeni kaldır. Omurganı esnet. 3 set x 15 saniye.';

  @override
  String get routineJumping => 'Zıplama Egzersizleri';

  @override
  String get routineJumpingDesc =>
      'İp atla ya da squat jump yap. Kemiklerinin güçlenmesine yardım eder. 3 set x 20 tekrar.';

  @override
  String get routineSwimming => 'Yüzme veya Basketbol';

  @override
  String get routineSwimmingDesc =>
      'Kondisyonunu ve gücünü artırmak için sevdiğin bir sporu yap. En az 30 dakika.';

  @override
  String get routineYoga => 'Akşam Yoga ve Esneme';

  @override
  String get routineYogaDesc =>
      'Yatmadan önce yoga ve esneme rutini. Stresi at, kaslarını gevşet.';

  @override
  String get routineProtein => 'Protein Alımı';

  @override
  String get routineProteinDesc =>
      'Yumurta, tavuk, balık, süt ürünleri. Günde en az 1.5g/kg protein.';

  @override
  String get routineCalcium => 'Kalsiyum ve D Vitamini';

  @override
  String get routineCalciumDesc =>
      'Süt, peynir, yoğurt tüket. 15 dk güneşlen. Kemik gelişimi için kritik.';

  @override
  String get routineWater => 'Su İçme Hedefi';

  @override
  String get routineWaterDesc =>
      'Günde en az 2-3 litre su iç. Metabolizma ve büyüme için şart.';

  @override
  String get routineAvoidJunk => 'Abur Cuburdan Uzak Dur';

  @override
  String get routineAvoidJunkDesc =>
      'Fast food, şekerli içecekler ve işlenmiş gıdalardan uzak dur.';

  @override
  String get routineSleep => 'Kaliteli Uyku (8-10 saat)';

  @override
  String get routineSleepDesc =>
      'Büyüme hormonu uyku sırasında salgılanır. 22:00-06:00 arası altın saatlerdir.';

  @override
  String get routineNoScreen => 'Yatmadan Önce Ekran Molası';

  @override
  String get routineNoScreenDesc =>
      'Yatmadan 1 saat önce telefonu ve bilgisayarı bırak. Melatonin üretimini engelleme.';

  @override
  String get routinePosture => 'Duruş Kontrolü';

  @override
  String get routinePostureDesc =>
      'Sırtını dik, omuzlarını geride tut. Her saat kontrol et. İyi duruş = 2-3 cm fark.';

  @override
  String get routineWallStand => 'Duvara Yaslanma Egzersizi';

  @override
  String get routineWallStandDesc =>
      'Sırtını duvara yasla: topuklar, kalça, omuzlar ve baş duvara değsin. 5 dk tut.';

  @override
  String get routineSprintIntervals => 'Sprint Aralıkları';

  @override
  String get routineSprintIntervalsDesc =>
      'Kısa sprintler ve dinlenme yürüyüşleri kondisyonunu ve bacak gücünü artırır.';

  @override
  String get routineHiitWorkout => 'HIIT Antrenmanı';

  @override
  String get routineHiitWorkoutDesc =>
      'Yüksek yoğunluklu aralıklı antrenman kondisyonunu ve gücünü artırır.';

  @override
  String get routineSquats => 'Vücut Ağırlığı Squatları';

  @override
  String get routineSquatsDesc =>
      'Vücut ağırlığı squatları bacaklarını ve duruşu destekleyen kasları güçlendirir.';

  @override
  String get routineDeadliftStretch => 'Deadlift Esneme';

  @override
  String get routineDeadliftStretchDesc =>
      'Esnek arka bacak kasları ve daha güçlü bir sırt için deadlift esneme hareketi.';

  @override
  String get routineOverheadPress => 'Baş Üstü Press';

  @override
  String get routineOverheadPressDesc =>
      'Baş üstü itiş omuzlarını ve duruş kaslarını güçlendirir.';

  @override
  String get routineSkippingRope => 'İp Atlama';

  @override
  String get routineSkippingRopeDesc =>
      'İple tekrarlayan zıplama bacak kemiklerine yük bindirir ve onları güçlendirmeye yardım eder.';

  @override
  String get routinePilatesCore => 'Pilates Core';

  @override
  String get routinePilatesCoreDesc =>
      'Pilates core egzersizleri omurga hizalamasını ve duruşu destekler.';

  @override
  String get routineInversionHang => 'Ters Asılma';

  @override
  String get routineInversionHangDesc =>
      'Ters asılma sırt kaslarını gevşetebilir. Boydaki değişiklik geçicidir.';

  @override
  String get routineZincIntake => 'Çinko Açısından Zengin Gıdalar';

  @override
  String get routineZincIntakeDesc =>
      'Büyüme hormonu üretimi için gün boyunca çinko açısından zengin gıdalar tüket.';

  @override
  String get routineVitaminDSunlight => 'D Vitamini ve Güneş Işığı';

  @override
  String get routineVitaminDSunlightDesc =>
      'D vitamini sentezi ve kemik büyümesi için en az 15 dakika doğrudan güneş ışığı al.';

  @override
  String get routineArginineFoods => 'Arjinin Açısından Zengin Gıdalar';

  @override
  String get routineArginineFoodsDesc =>
      'Büyüme hormonu salgısını uyarmak için arjinin açısından zengin gıdalar ye.';

  @override
  String get routineDailyCalories => 'Günlük Kalori Hedefi';

  @override
  String get routineDailyCaloriesDesc =>
      'Günlük kalori hedefine ulaş. Yetersiz kalori büyümeyi yavaşlatır.';

  @override
  String get routineSleepEnvironment => 'Uyku Ortamını Optimize Et';

  @override
  String get routineSleepEnvironmentDesc =>
      'Melatonin ve büyüme hormonu salgısını en üst düzeye çıkarmak için karanlık, serin bir uyku ortamı oluştur.';

  @override
  String get routinePreSleepRoutine => 'Uyku Öncesi Gevşeme';

  @override
  String get routinePreSleepRoutineDesc =>
      'Düzenli bir uyku öncesi rutin, derin uyku kalitesini %23 artırır.';

  @override
  String get routineNeckStretches => 'Boyun Esnemeleri';

  @override
  String get routineNeckStretchesDesc =>
      'Boyun esnemeleri baskıyı azaltır ve servikal hizalamayı iyileştirir.';

  @override
  String get routineShoulderRolls => 'Omuz Açma Hareketleri';

  @override
  String get routineShoulderRollsDesc =>
      'Omuzları açmak öne eğik duruşu düzeltir, görünümde 1-2 cm fark yaratabilir.';

  @override
  String get achieveCommitment => 'Kararlılık';

  @override
  String get achieveCommitmentDesc =>
      'Tüm verileri gir ve uygulamayı tamamen keşfet, kullanıma başla';

  @override
  String get achieveFirstDay => 'İlk Adım';

  @override
  String get achieveFirstDayDesc => 'İlk gününü tamamla';

  @override
  String get achieveThreeStreak => '3 Günlük Seri';

  @override
  String get achieveThreeStreakDesc => 'Rutinleri 3 gün üst üste tamamla';

  @override
  String get achieveWeekStreak => '7 Günlük Seri';

  @override
  String get achieveWeekStreakDesc => 'Rutinleri 7 gün üst üste tamamla';

  @override
  String get achieveTwoWeekStreak => '14 Günlük Seri';

  @override
  String get achieveTwoWeekStreakDesc => '14 gün boyunca devam et';

  @override
  String get achieveMonthStreak => '30 Günlük Seri';

  @override
  String get achieveMonthStreakDesc => '30 gün üst üste tamamla';

  @override
  String get achieveTwoMonthStreak => '60 Günlük Seri';

  @override
  String get achieveTwoMonthStreakDesc => '60 gün üst üste tamamla';

  @override
  String get achieveHundredStreak => '100 Günlük Seri';

  @override
  String get achieveHundredStreakDesc => '100 gün üst üste tamamla';

  @override
  String get achieveFirstMeasure => 'İlk Ölçüm';

  @override
  String get achieveFirstMeasureDesc => 'İlk boy ölçümünü kaydet';

  @override
  String get achieveThreeMeasures => 'Takipçi';

  @override
  String get achieveThreeMeasuresDesc => '3 boy ölçümü kaydet';

  @override
  String get achieveFiveMeasures => 'Düzenli Takip';

  @override
  String get achieveFiveMeasuresDesc => '5 boy ölçümü kaydet';

  @override
  String get achieveTenMeasures => 'Veri Avcısı';

  @override
  String get achieveTenMeasuresDesc => '10 boy ölçümü kaydet';

  @override
  String get achieveFirstCm => 'İlk Santimetre';

  @override
  String get achieveFirstCmDesc => 'Toplam 1 cm büyüme kaydet';

  @override
  String get achieveThreeCm => '3 cm Büyüme';

  @override
  String get achieveThreeCmDesc => 'Toplam 3 cm büyüme kaydet';

  @override
  String get achieveFiveCm => '5 cm Büyüme';

  @override
  String get achieveFiveCmDesc => 'Toplam 5 cm büyüme kaydet';

  @override
  String get achieveTenCm => '10 cm Büyüme';

  @override
  String get achieveTenCmDesc => 'Toplam 10 cm büyüme kaydet';

  @override
  String get quote1 => 'Her gün dünden daha iyi ol.';

  @override
  String get quote2 =>
      'Büyüme bir gecede olmaz ama her gece seni hedefe yaklaştırır.';

  @override
  String get quote3 => 'Büyüme sabır ister, devam et!';

  @override
  String get quote4 => 'Bugün attığın adım yarının temelini kurar.';

  @override
  String get quote5 => 'Disiplin, motivasyonun bittiği yerde başlar.';

  @override
  String get quote6 => 'Vücudun sana teşekkür edecek, devam et!';

  @override
  String get quote7 => 'Potansiyelinin sınırlarını sen belirlersin.';

  @override
  String get quote8 => 'Küçük adımlar büyük değişimler yaratır.';

  @override
  String get quote9 => 'En iyi yatırım kendine yapılandır.';

  @override
  String get quote10 => 'Her gün hedefine biraz daha yaklaşıyorsun.';

  @override
  String get quote11 => 'Değişim zordur ama pişmanlık daha zordur.';

  @override
  String get quote12 => 'Vücudun bir tapınak, ona iyi bak.';

  @override
  String get quote13 => 'Rakibin dünkü sensin. Bugün onu yen!';

  @override
  String get quote14 => 'BeTaller = Sabır + Disiplin + İnanç';

  @override
  String get quote15 => 'Kendine inan, süreç seni şekillendirecek.';

  @override
  String get quote16 => 'Bugün yapamam deme, yarın pişman olma.';

  @override
  String get quote17 => 'Her gün ilerleme göster, %1 bile olsa.';

  @override
  String get quote18 => 'Ayna ilerlemeni gösterecek, sabırlı ol.';

  @override
  String get bmiNormal => 'Normal';

  @override
  String get bmiUnderweight => 'Zayıf';

  @override
  String get bmiOverweight => 'Fazla Kilolu';

  @override
  String get bmiObese => 'Obez';

  @override
  String get velocityExcellent => 'Mükemmel';

  @override
  String get velocityNormal => 'Normal';

  @override
  String get velocitySlow => 'Yavaş';

  @override
  String get velocityVeryLow => 'Çok Düşük';

  @override
  String durationMinutes(String min) {
    return '$min dk';
  }

  @override
  String get durationAllDay => 'Tüm gün';

  @override
  String get durationNight => 'Gece';

  @override
  String durationHours(String hours) {
    return '$hours saat';
  }

  @override
  String get onboardingStep1 => 'Kişisel bilgilerini gir';

  @override
  String get onboardingStep2 => 'Geçmiş boylarını paylaş';

  @override
  String get onboardingStep3 => 'Alışkanlıklarını değerlendir';

  @override
  String get onboardingStep4 => 'Tahminini ve skorunu gör';

  @override
  String get hoursShort => 'sa';

  @override
  String get selectLanguage => 'Dil Seç';

  @override
  String get systemLanguage => 'Sistem Dili';

  @override
  String get emailSubject => 'BeTaller Geri Bildirim';

  @override
  String get pastHeightsTip =>
      'Hatırlamadığın yaşları boş bırakabilirsin. En az 1-2 geçmiş boy girmen yeterli.';

  @override
  String get obPastHeightsTitle => 'Geçmiş Boylar';

  @override
  String get obPastHeightsSubPart1 =>
      'Geçmiş boyların tahminini daha isabetli yapar.';

  @override
  String get obPastHeightsSubPart2 => ' ';

  @override
  String obHowTallAtAge(String age) {
    return '$age yaşında kaç cm\'din?';
  }

  @override
  String get obSkip => 'Atla';

  @override
  String get obNext => 'İleri';

  @override
  String get obSkipAll => 'Tümünü Atla';

  @override
  String get currentSuffix => '(mevcut)';

  @override
  String personalizedProtein(String amount) {
    return 'Yumurta, tavuk, balık, süt ürünleri. Günde en az ${amount}g protein al.';
  }

  @override
  String personalizedWater(String amount) {
    return 'Günde en az ${amount}L su iç. Metabolizma ve büyüme için şart.';
  }

  @override
  String personalizedSleep(String hours) {
    return 'Büyüme hormonu uyku sırasında salgılanır. En az $hours saat uyu. 22:00-06:00 arası altın saatler.';
  }

  @override
  String personalizedCalcium(String calories) {
    return 'Süt, peynir, yoğurt tüket. 15 dk güneşlen. Günlük kalori hedefin: $calories kcal.';
  }

  @override
  String get scoreS => 'Mükemmel! Potansiyelinin zirvesine ulaşıyorsun.';

  @override
  String get scoreA => 'Harika gidiyorsun! Küçük iyileştirmelerle zirveye çık.';

  @override
  String get scoreB => 'İyi yoldasın. Rutin ve beslenmeye biraz daha odaklan.';

  @override
  String get scoreC =>
      'Gelişim alanların var. Düzenli rutinler fark yaratacak.';

  @override
  String get scoreD => 'Potansiyelin yüksek ama aksiyona geçmen lazım.';

  @override
  String get scoreF =>
      'Şimdi başla! Her gün küçük bir adım büyük fark yaratır.';

  @override
  String get cmPerYear => 'cm/yıl';

  @override
  String get howToDoIt => 'Nasıl Yapılır';

  @override
  String get musclesTargeted => 'Hedeflenen Kaslar ve Kemikler';

  @override
  String get scientificBasis => 'Bilimsel Temel';

  @override
  String setXofY(String current, String total) {
    return 'Set $current / $total';
  }

  @override
  String restBeforeSet(String set) {
    return 'Set $set öncesi dinlenme';
  }

  @override
  String get allSetsComplete => 'Tüm Setler Tamamlandı!';

  @override
  String get setTimer => 'Set Zamanlayıcı';

  @override
  String get setTracker => 'Set Takibi';

  @override
  String get builtInTimer => 'Yerleşik Zamanlayıcı';

  @override
  String get markComplete => 'Tamamlandı İşaretle';

  @override
  String get markIncomplete => 'Tamamlanmadı İşaretle';

  @override
  String get done => 'Bitti';

  @override
  String get doneExclamation => 'Bitti!';

  @override
  String get start => 'Başla';

  @override
  String get pause => 'Duraklat';

  @override
  String get resetTimer => 'Sıfırla';

  @override
  String get skipRest => 'Dinlenmeyi Atla';

  @override
  String get restart => 'Yeniden Başla';

  @override
  String get perSet => 'set başına';

  @override
  String get rest => 'DİNLENME';

  @override
  String get reps => 'tekrar';

  @override
  String get difficultyBeginner => 'Başlangıç';

  @override
  String get difficultyIntermediate => 'Orta';

  @override
  String get difficultyAdvanced => 'İleri';

  @override
  String get learnTitle => 'Öğren';

  @override
  String get learnSubtitle => 'Büyüme için bilimsel bilgi';

  @override
  String get categoryAll => 'Tümü';

  @override
  String get categoryScience => 'Bilim';

  @override
  String get categoryNutrition => 'Beslenme';

  @override
  String get categoryExercise => 'Egzersiz';

  @override
  String get categorySleep => 'Uyku';

  @override
  String get categoryMyths => 'Mitler';

  @override
  String get scientificReferences => 'Bilimsel Kaynaklar';

  @override
  String get relatedRoutines => 'İlgili Rutinler';

  @override
  String get nutritionTitle => 'Beslenme';

  @override
  String get sectionMealPlan => 'Öğün Planı';

  @override
  String get sectionNutrients => 'Besinler';

  @override
  String get sectionFoods => 'Yiyecekler';

  @override
  String get sectionSupplements => 'Takviyeler';

  @override
  String todaysPlan(String day) {
    return 'Bugünün Planı — $day';
  }

  @override
  String get breakfast => 'Kahvaltı';

  @override
  String get lunch => 'Öğle Yemeği';

  @override
  String get dinner => 'Akşam Yemeği';

  @override
  String get snacks => 'Atıştırmalıklar';

  @override
  String get searchFoods => 'Yiyecek ara...';

  @override
  String nFoods(String count) {
    return '$count yiyecek';
  }

  @override
  String dailyLabel(String amount) {
    return 'Günlük: $amount';
  }

  @override
  String get dailyNeedByAge => 'YAŞA GÖRE GÜNLÜK İHTİYAÇ';

  @override
  String agePrefix(String range) {
    return 'Yaş $range';
  }

  @override
  String get topFoodSources => 'EN İYİ GIDA KAYNAKLARI';

  @override
  String get categoryDairy => 'Süt Ürünleri';

  @override
  String get categoryMeatFish => 'Et ve Balık';

  @override
  String get categoryVegetables => 'Sebzeler';

  @override
  String get categoryFruits => 'Meyveler';

  @override
  String get categoryGrains => 'Tahıllar ve Baklagiller';

  @override
  String get categoryNutsSeeds => 'Kuruyemişler ve Tohumlar';

  @override
  String get weeklyReportTitle => 'Haftalık Rapor';

  @override
  String get weeklyScoreLabel => 'Hafta puanı';

  @override
  String get weeklyDailyCompletion => 'Gün gün tamamlama';

  @override
  String get weeklyHabits => 'Alışkanlıklar';

  @override
  String get overview => 'Genel Bakış';

  @override
  String get routinesLabel => 'Rutinler';

  @override
  String get streakLabel => 'Seri';

  @override
  String get heightLabel => 'Boy';

  @override
  String get weightLabel => 'Kilo';

  @override
  String get dadLabel => 'Baba';

  @override
  String get motherLabel => 'Anne';

  @override
  String get metricShort => 'Metrik';

  @override
  String get imperialShort => 'İngiliz';

  @override
  String get dailyScores => 'Günlük Puanlar';

  @override
  String get waterToday2 => 'Bugün Su';

  @override
  String get sleepToday => 'Bugün Uyku';

  @override
  String get routineCompletion => 'Rutin Tamamlama';

  @override
  String get xpAndLevel => 'XP ve Seviye';

  @override
  String xpToNextLevel(String xp) {
    return 'Sonraki seviyeye $xp XP';
  }

  @override
  String get activeChallenges => 'Aktif Görevler';

  @override
  String nOfMCompleted(String n, String m) {
    return '$n/$m tamamlandı';
  }

  @override
  String get shareYourProgress => 'İlerlemenizi Paylaşın';

  @override
  String get shareComingSoon => 'Paylaşım özelliği yakında geliyor!';

  @override
  String get premiumTest => 'Premium (Test)';

  @override
  String get premiumActive => 'Aktif';

  @override
  String get premiumFree => 'Ücretsiz';

  @override
  String get weeklyReportMenu => 'Haftalık Rapor';

  @override
  String get weeklyReportMenuSubtitle => 'İlerleme özetin';

  @override
  String get unlockGrowthPotential => 'Tam büyüme potansiyelini aç';

  @override
  String get featureGrowthAnalysis => 'Büyüme analizi ve puan';

  @override
  String get featureHeightPrediction => 'Boy tahmini ve öngörü';

  @override
  String get featureAllRoutines => 'Tüm 14 günlük rutin';

  @override
  String get featureWaterSleep => 'Su ve uyku takibi';

  @override
  String get featureProgress => 'İlerleme ve ölçümler';

  @override
  String get featureAchievements => 'Başarımlar ve seriler';

  @override
  String get planMonthly => 'Aylık';

  @override
  String get planYearly => 'Yıllık';

  @override
  String get bestValue => 'EN İYİ FİYAT';

  @override
  String get premiumLabel => 'Premium';

  @override
  String lvl(String level) {
    return 'SEVİYE $level';
  }

  @override
  String get levelBeginner => 'Başlangıç';

  @override
  String get levelStarter => 'Yeni Başlayan';

  @override
  String get levelCommitted => 'Kararlı';

  @override
  String get levelDedicated => 'Adanmış';

  @override
  String get levelConsistent => 'Tutarlı';

  @override
  String get levelFocused => 'Odaklı';

  @override
  String get levelDetermined => 'Azimli';

  @override
  String get levelDisciplined => 'Disiplinli';

  @override
  String get levelStrong => 'Güçlü';

  @override
  String get levelAdvanced => 'İleri';

  @override
  String get levelExpert => 'Uzman';

  @override
  String get levelMaster => 'Usta';

  @override
  String get levelElite => 'Elit';

  @override
  String get levelChampion => 'Şampiyon';

  @override
  String get levelLegend => 'Efsane';

  @override
  String get levelTitan => 'Titan';

  @override
  String get levelMythic => 'Mitik';

  @override
  String get levelImmortal => 'Ölümsüz';

  @override
  String get levelTranscendent => 'Aşkın';

  @override
  String get levelUltimate => 'Nihai';

  @override
  String get challengeCompleteAllRoutines => 'Tüm Rutinleri Tamamla';

  @override
  String get challengeCompleteAllRoutinesDesc => 'Bugün tüm rutinleri bitir';

  @override
  String get challengeHydrationHero => 'Hidrasyon Kahramanı';

  @override
  String get challengeHydrationHeroDesc => 'Günlük su hedefine ulaş';

  @override
  String get challengeEarlySleeper => 'Erken Uyuyan';

  @override
  String get challengeEarlySleeperDesc => '8+ saat uyku kaydet';

  @override
  String get challengeExerciseTrio => 'Egzersiz Üçlüsü';

  @override
  String get challengeExerciseTrioDesc => '3 egzersiz rutini tamamla';

  @override
  String get challengeMorningStretch => 'Sabah Esneme';

  @override
  String get challengeMorningStretchDesc => 'Sabah 9\'dan önce esneme yap';

  @override
  String get challenge7DayWarrior => '7 Günlük Savaşçı';

  @override
  String get challenge7DayWarriorDesc => '7 gün üst üste tüm rutinleri tamamla';

  @override
  String get challengeGrowthTracker => 'Büyüme Takipçisi';

  @override
  String get challengeGrowthTrackerDesc => 'Bu hafta bir boy ölçümü kaydet';

  @override
  String get challengeHydrationWeek => 'Hidrasyon Haftası';

  @override
  String get challengeHydrationWeekDesc => 'Bu hafta 5 gün su hedefine ulaş';

  @override
  String get challengeFitnessChampion => 'Fitness Şampiyonu';

  @override
  String get challengeFitnessChampionDesc =>
      'Bu hafta 15 egzersiz rutini tamamla';

  @override
  String get challengeSleepMaster => 'Uyku Ustası';

  @override
  String get challengeSleepMasterDesc => '5 gün boyunca 8+ saat uyku kaydet';

  @override
  String get performanceDashboard => 'PERFORMANS PANELİ';

  @override
  String get tierA => 'SEVİYE A';

  @override
  String get tierB => 'SEVİYE B';

  @override
  String get tierC => 'SEVİYE C';

  @override
  String get tierD => 'SEVİYE D';

  @override
  String get tierE => 'SEVİYE E';

  @override
  String get maxTierReached => 'MAKSİMUM SEVİYE';

  @override
  String nextTierHint(String tier, String pts) {
    return 'Sonraki: $tier · +$pts puan gerekli';
  }

  @override
  String get premiumBadge => 'Premium';

  @override
  String get manageRoutines => 'Rutinleri Yönet';

  @override
  String get manageRoutinesSubtitle =>
      'Günlük listenden rutin göster veya gizle';

  @override
  String nVisibleOfTotal(String visible, String total) {
    return '$visible / $total aktif';
  }

  @override
  String get showAll => 'Hepsini göster';

  @override
  String get hideAll => 'Hepsini gizle';

  @override
  String get heightAnalysis => 'Boy Analizi';

  @override
  String get heightVsPopulation => 'CDC Büyüme Eğrisindeki Konumun';

  @override
  String get globalAveragesTable => 'Yaşa Göre Ortalama Boy (CDC)';

  @override
  String get standingTall => 'Dimdik Duruş';

  @override
  String get standingAboveAverage => 'Ortalamanın Üstünde';

  @override
  String get standingBelowAverage => 'Ortalamanın Altında';

  @override
  String get standingShort => 'Yaşıtlarının Gerisinde';

  @override
  String get yourHeightStanding => 'BOY DURUMUN';

  @override
  String get bellCurveCaption => 'Yaşındaki herkesin boy dağılımı';

  @override
  String get bellShorterThanYou => 'senden kısa';

  @override
  String get yourHeight => 'Sen';

  @override
  String peerAvg(int age) {
    return '$age yaş ort.';
  }

  @override
  String get aboveAvg => 'Ort. üstü';

  @override
  String get belowAvg => 'Ort. altı';

  @override
  String get whoDataSource => 'ABD CDC Büyüme Eğrileri';

  @override
  String get percentileShort5 => '5.';

  @override
  String get percentileShort50 => '50.';

  @override
  String get percentileShort95 => '95.';

  @override
  String get youLabel => 'Sen';

  @override
  String get avgHeightLabel => 'ORT';

  @override
  String get percentileLabel => '%';

  @override
  String get diffLabel => 'FARK';

  @override
  String get whoSourceNote =>
      'Veri kaynağı: ABD CDC 2000 büyüme eğrileri (yaşa göre boy, 2 ila 20 yaş). Yüzdelikler seni ABD nüfusuyla karşılaştırır, ülkeye göre farklılık gösterebilir.';

  @override
  String get quickPhotos => 'Fotoğraflar';

  @override
  String get quickPosture => 'Postür';

  @override
  String get quickWellness => 'Sağlık';

  @override
  String get quickRecipes => 'Tarifler';

  @override
  String get wellnessTitle => 'Sağlık Takibi';

  @override
  String get wellnessHeader => 'SAĞLIK';

  @override
  String get wellnessSubtitle => 'Büyümeni etkileyen faktörleri takip et';

  @override
  String get caffeineToday => 'Bugünkü Kafein';

  @override
  String get withinLimits => 'Sağlıklı sınırlar içinde';

  @override
  String get approachingLimit => 'Limite yaklaşıyor';

  @override
  String get overLimit => 'Limit aşıldı, HGH\'yi etkiler';

  @override
  String get resetToday => 'Bugünü sıfırla';

  @override
  String get stressToday => 'Bugünkü Stres';

  @override
  String get stressVeryCalmLabel => 'Çok sakin, büyüme için ideal';

  @override
  String get stressCalmLabel => 'Sakin';

  @override
  String get stressNeutralLabel => 'Nötr';

  @override
  String get stressStressedLabel => 'Stresli';

  @override
  String get stressVeryStressedLabel =>
      'Çok stresli, kortizol HGH\'yi engeller';

  @override
  String get stressTapToLog => 'Bugün nasıl hissettiğini kaydet';

  @override
  String get todaysJournal => 'Günlük';

  @override
  String get journalNoNote => '(not yok)';

  @override
  String get journalEdit => 'Düzenle';

  @override
  String get journalHowWasToday => 'Bugün nasıldı?';

  @override
  String get journalSaved => 'Günlük kaydedildi · +5 XP';

  @override
  String get journalSaveEntry => 'Kaydet';

  @override
  String get weeklyInsight => 'Haftalık Analiz';

  @override
  String get weeklyInsightCaffeine => 'KAFEİN';

  @override
  String get weeklyInsightStress => 'STRES';

  @override
  String get weeklyInsightMood => 'RUH HALİ';

  @override
  String get wellnessInfoTitle => 'Sağlık neden önemli';

  @override
  String get wellnessInfoBody =>
      'Kafein derin uykuyu bozar; büyüme hormonu (HGH) en çok bu dönemde salgılanır. Kronik stres kortizolü yükseltir ve HGH\'yi doğrudan baskılar. Günlük tutmak büyümeyi destekleyen alışkanlıklarınızı sürdürmenize yardımcı olur.';

  @override
  String get wellnessInfoGotIt => 'Anladım';

  @override
  String get insightCaffeineHigh =>
      'Bu hafta kafein tüketimin yüksek. Daha iyi uyku ve HGH için azaltmayı dene.';

  @override
  String get insightStressHigh =>
      'Bu hafta stres seviyen yüksek. Nefes egzersizlerini dene: kortizol büyümeyi engeller.';

  @override
  String get insightMoodLow =>
      'Son günlerde ruh halin düşük. Güneş ışığı, uyku ve hafif egzersiz iyi gelir.';

  @override
  String get insightGreat =>
      'Bu hafta harika bir denge! Sağlığın büyümeni destekliyor.';

  @override
  String get insightDefault =>
      'Sağlığın iyi yolda. Daha derin analizler için kayıt tutmaya devam et.';

  @override
  String get insightNeedMoreData => 'Analiz için birkaç gün daha kayıt yap.';

  @override
  String get progressPhotosTitle => 'İlerleme Fotoğrafları';

  @override
  String get progressPhotosHeader => 'İLERLEME FOTOĞRAFLARI';

  @override
  String get progressPhotosSubtitle => 'Görsel yolculuğunuzu takip edin';

  @override
  String get addProgressPhoto => 'Fotoğraf Ekle';

  @override
  String get captureJourney => 'Görsel yolculuğunuzu kaydedin';

  @override
  String get takePhoto => 'Fotoğraf Çek';

  @override
  String get chooseFromLibrary => 'Galeriden Seç';

  @override
  String get deletePhotoTitle => 'Fotoğrafı Sil?';

  @override
  String get deletePhotoBody =>
      'Bu fotoğraf ilerleme zaman çizelgenizden kaldırılacak.';

  @override
  String get timelineTab => 'Zaman Çizelgesi';

  @override
  String photoLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'fotoğraf',
      one: 'fotoğraf',
    );
    return '$_temp0';
  }

  @override
  String photoGainInDays(String cm, int days, String unit) {
    return '$days günde $cm $unit';
  }

  @override
  String dayLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'gün',
      one: 'gün',
    );
    return '$_temp0';
  }

  @override
  String cmGained(String unit) {
    return '$unit kazanç';
  }

  @override
  String get firstPhotoMessage =>
      'Görsel ilerlemenizi takip etmek için ilk fotoğrafınızı çekin.';

  @override
  String get takeFirstPhoto => 'İlk Fotoğrafı Çek';

  @override
  String get beforeAfter => 'ÖNCE / SONRA';

  @override
  String get beforeLabel => 'ÖNCE';

  @override
  String get afterLabel => 'SONRA';

  @override
  String get yourHeightDialog => 'Boyun';

  @override
  String get heightDialogMessage => 'Bu fotoğraf için güncel boyunu gir';

  @override
  String get postureAnalysisTitle => 'Postür Analizi';

  @override
  String get postureCoachHeader => 'POSTÜR KOÇU';

  @override
  String get postureCoachSubtitle =>
      'Yan fotoğrafınla duruş öz-değerlendirmesi';

  @override
  String get latestScore => 'SON PUAN';

  @override
  String get latestAnalysis => 'SON ANALİZ';

  @override
  String get headPosition => 'Baş Pozisyonu';

  @override
  String get progressLabel => 'İLERLEME';

  @override
  String get choosePhotoSource => 'Fotoğraf Kaynağı Seç';

  @override
  String get sideProfileHint => 'Yan profil, tüm vücut karede';

  @override
  String get howToTakePhoto => 'FOTOĞRAF NASIL ÇEKİLİR';

  @override
  String get takePosturePhoto => 'Postür Fotoğrafı Çek';

  @override
  String get postureExcellent => 'Mükemmel';

  @override
  String get postureGood => 'İyi';

  @override
  String get postureNeedsWork => 'Geliştirilmeli';

  @override
  String get posturePoor => 'Zayıf';

  @override
  String get recommendedExercises => 'ÖNERİLEN EGZERSİZLER';

  @override
  String get postureWallStand => 'Duvar Duruşu';

  @override
  String get postureWallStandDesc =>
      'Sırtını duvara dayayarak günde 2 dakika dur.';

  @override
  String get postureChestOpener => 'Göğüs Açıcı';

  @override
  String get postureChestOpenerDesc =>
      'Omuzları öne çeken sıkı göğüs kaslarını açar.';

  @override
  String get postureChinTucks => 'Çene Çekme';

  @override
  String get postureChinTucksDesc =>
      'İleri baş postürünü düzeltir — 3×10 tekrar.';

  @override
  String get postureDeadbug => 'Deadbug';

  @override
  String get postureDeadbugDesc =>
      'Lordoz kontrolü için derin karnı güçlendirir.';

  @override
  String get recipesTitle => 'Tarifler';

  @override
  String get recipesHeader => 'TARİFLER';

  @override
  String get recipesSubtitle => 'Büyümeni besle';

  @override
  String get recipesCategoryAll => 'Tümü';

  @override
  String get recipesCategoryBreakfast => 'Kahvaltı';

  @override
  String get recipesCategoryLunch => 'Öğle';

  @override
  String get recipesCategoryDinner => 'Akşam';

  @override
  String get recipesCategorySnack => 'Atıştırmalık';

  @override
  String get recipesGoalAll => 'Tümü';

  @override
  String get recipeDiffEasy => 'Kolay';

  @override
  String get recipeDiffMedium => 'Orta';

  @override
  String get recipeDiffHard => 'Zor';

  @override
  String get recipesFilterType => 'TÜR';

  @override
  String get recipesFilterNutrient => 'ÖZELLİK';

  @override
  String get recipesGoalVitaminD => 'D Vitamini';

  @override
  String get recipesGoalZinc => 'Çinko';

  @override
  String get recipesGoalMagnesium => 'Magnezyum';

  @override
  String recipesCountLabel(int count) {
    return '$count tarif';
  }

  @override
  String get recipeIngredients => 'Malzemeler';

  @override
  String get recipeSteps => 'Hazırlanışı';

  @override
  String get recipesGoalProtein => 'Yüksek Protein';

  @override
  String get recipesGoalCalcium => 'Kalsiyum';

  @override
  String get recipesGoalOmega3 => 'Omega-3';

  @override
  String get recipesGoalIron => 'Demir';

  @override
  String get recipesNoMatch => 'Bu filtrelere uygun tarif bulunamadı';

  @override
  String get recipesIngredients => 'Malzemeler';

  @override
  String get recipesInstructions => 'Hazırlanışı';

  @override
  String get recipesClose => 'KAPAT';

  @override
  String get recipesAboutTitle => 'Tarifler Hakkında';

  @override
  String get recipesAboutBody =>
      'Büyümeni desteklemek için özenle seçilmiş tarifler. Öğün türüne veya besin hedefine göre filtreleyerek planına en uygun tarifi bul.';

  @override
  String get animHintSpinalDecomp => 'Omuz ve sırt esnetme';

  @override
  String get animHintGravityReversal => 'Sırt gevşetme';

  @override
  String get animHintImpactBones => 'Kemiklere darbe yüklemesi';

  @override
  String get animHintHighImpact => 'Yüksek etkili kemik yüklemesi';

  @override
  String get animHintMetabolicBurst => 'Metabolik patlama antrenmanı';

  @override
  String get animHintFullBodyStretch => 'Tüm vücut uyanış esneme';

  @override
  String get animHintSpinalExtension => 'Omurga uzantısı';

  @override
  String get animHintCervicalDecomp => 'Boyun gevşetme';

  @override
  String get animHintShoulderMobility => 'Omuz hareketliliği';

  @override
  String get animHintFullBodyMotion => 'Tüm vücut hareketi';

  @override
  String get animHintPosteriorChain => 'Arka zincir esneme';

  @override
  String get animHintMuscleGrowth => 'Kas büyüme yakıtı';

  @override
  String get animHintBoneDensity => 'Kemik yoğunluğu desteği';

  @override
  String get animHintSpinalDisc => 'Omurga diski hidrasyonu';

  @override
  String get animHintCleanNutrition => 'Temiz beslenme';

  @override
  String get animHintIgf1 => 'IGF-1 optimizasyonu';

  @override
  String get animHintHghAmino => 'HGH amino öncüsü';

  @override
  String get animHintCalciumAbsorption => 'Kalsiyum emilimi';

  @override
  String get animHintSpinalAlignment => 'Omurga hizalaması';

  @override
  String get animHintPostureCorrection => 'Postür düzeltme';

  @override
  String get animHintMindBody => 'Zihin-beden dengesi';

  @override
  String get animHintCoreStability => 'Kor stabilite';

  @override
  String get animHintLegPower => 'Bacak gücü';

  @override
  String get animHintVerticalPower => 'Dikey güç';

  @override
  String get animHintHghSurge => 'Yüksek yoğunluklu antrenman';

  @override
  String get animHintPeakHgh => 'Tepe HGH salınım penceresi';

  @override
  String get animHintMelatonin => 'Melatonin optimizasyonu';

  @override
  String get animHintDeepSleep => 'Derin uyku düzeni';

  @override
  String get animHintSleepOpt => 'Uyku optimizasyonu';

  @override
  String get animHintExercise => 'Egzersiz';

  @override
  String get formMorningStretch =>
      'Boyun rotasyonlarıyla başla, sonra tüm vücut esneme hareketlerine geç. Her esnemeyi 20-30 saniye sekme yapmadan tut.';

  @override
  String get formBarHanging =>
      'Bara omuz genişliğinde tut, vücudunu gevşet ve esnemeyi omuzlarında ve sırtında hisset. Sallanmaktan kaçın.';

  @override
  String get formCobraStretch =>
      'Yüzüstü yat, elleri omuzların altına koy, kalçayı yerde tutarak üst vücudu yavaşça yukarı it. Yukarı bak.';

  @override
  String get formJumping =>
      'Squat jump veya ip atlama yap. Ayağının parmak uçlarına yumuşak bir şekilde in. Setler arasında 30 saniye dinlen.';

  @override
  String get formSwimmingBasketball =>
      'Yüzme (serbest/sırt üstü) veya basketbol seç. Zıplama, uzanma ve tam hareket aralığına odaklan.';

  @override
  String get formEveningYoga =>
      'Kedi-inek, çocuk pozu, aşağı bakan köpek, öne eğilme gibi nazik pozlar yap. Derin nefes al ve her pozu 30-60 saniye tut.';

  @override
  String get formSprintIntervals =>
      '5 dakika ısın, sonra 30 saniye maksimum eforla sprint yap. 90 saniye yürü veya hafif koş. Tekrarla.';

  @override
  String get formHiitWorkout =>
      'Burpees, dağ tırmanıcısı, squat jump gibi egzersizleri 45 saniye maksimum yoğunlukta yap, 15 saniye dinlen.';

  @override
  String get formSquats =>
      'Ayaklarını omuz genişliğinde aç. Uyluklar yere paralel olana kadar in. Sırtını düz tut, dizlerin ayak parmaklarını geçmesin.';

  @override
  String get formDeadliftStretch =>
      'Ayaklarını kalça genişliğinde aç, sırtını düz tutarak kalçadan eğil. Ayak parmaklarına uzanarak hamstring ve sırt esnekliğini hisset.';

  @override
  String get formOverheadPress =>
      'Dik dur, kollarını tamamen uzatarak yukarı it. Hafif ağırlık veya vücut ağırlığı kullan. Karın kaslarını sık, sırtı bükmekten kaçın.';

  @override
  String get formSkippingRope =>
      'İki ayakla zıpla, ayak parmak uçlarına yumuşak in. Zıplamaları alçak ve tutarlı tut. Setler arasında dinlen.';

  @override
  String get formPilatesCore =>
      'Plank, dead bug, bird dog, köprü ve bacak kaldırma yap. Kontrollü hareket ve nefes almaya odaklan.';

  @override
  String get formInversionHang =>
      'İnversiyon masası veya yerçekimi botları kullan. Hafif bir eğimle başla ve yavaşça artır. Seansları kısa tut.';

  @override
  String get formProtein =>
      'Protein alımını 3-4 öğüne yay. Yumurta, tavuk, balık, süt ürünleri ve baklagilleri dahil et.';

  @override
  String get formCalciumVitaminD =>
      'Günde 3 porsiyon süt ürünü tüket ve doğal D vitamini sentezi için 15 dakika güneşlen.';

  @override
  String get formWater =>
      'Gün boyunca düzenli su iç. Yanında su şişesi taşı ve saatlik hatırlatıcılar kur.';

  @override
  String get formAvoidJunk =>
      'Fast food yerine doğal gıdalar tercih et. Şekerli içecekleri suyla değiştir. Etiketleri oku ve işlenmiş gıdalardan kaçın.';

  @override
  String get formZincIntake =>
      'Kırmızı et, kabak çekirdeği, nohut, kaju ve istiridye diyetine dahil et. Günde 8-11 mg hedefle.';

  @override
  String get formVitaminDSunlight =>
      'Kollarını ve yüzünü 15 dakika doğrudan güneş ışığına maruz bırak, tercihen öğleden önce. Bu süre için güneş kremi gerekmez.';

  @override
  String get formArginineFoods =>
      'Fındık, tohumlar, hindi, tavuk, soya fasulyesi ve süt ürünlerini öğünlerine dahil et. Uyku öncesi tüketilmesi en iyisidir.';

  @override
  String get formDailyCalories =>
      'Kalorini 3-5 öğüne yay ve kahvaltıyı atlama. Boş kalori yerine gerçek besinleri tercih et.';

  @override
  String get formQualitySleep =>
      'Saat 22:00\'ye kadar yat. Odayı karanlık ve serin tut. Öğleden sonra 14:00\'ten sonra kafein tüketmekten kaçın.';

  @override
  String get formNoScreen =>
      'Yatmadan 1 saat önce alarm kur. Tüm ekranları kaldır. Bunun yerine kitap oku veya hafif esneme yap.';

  @override
  String get formSleepEnvironment =>
      'Karartma perdeleri kullan, odayı 18-20°C\'de tut, tüm ışık kaynaklarını kaldır. Rahat bir yatak ve yastık kullan.';

  @override
  String get formPreSleepRoutine =>
      'Yatmadan 30 dakika önce başla: ışıkları kıs, kitap oku, nefes egzersizleri yap, uyarıcı aktivitelerden kaçın.';

  @override
  String get formPostureCheck =>
      'Omuzlarını geri ve aşağı çekerek dik dur. Karın kaslarını hafifçe sık. Başının tepesinden seni yukarı çeken bir ip hayal et.';

  @override
  String get formWallStand =>
      'Topuklar, kalça, kürek kemikleri ve başın duvara değecek şekilde dur. 5 dakika tut. Normal nefes al.';

  @override
  String get formNeckStretches =>
      'Başını yavaşça her iki tarafa, öne ve arkaya eğ. Her yönü 30 saniye tut. Esnemeyi zorlama.';

  @override
  String get formShoulderRolls =>
      'Omuzları 15 kez öne, sonra 15 kez arkaya döndür. Ardından 20 saniye tutarak göğüs açma esnemeleri yap.';

  @override
  String get sciMorningStretch =>
      'Sabah esnemesi gece oluşan tutukluğu azaltır ve kaslarını harekete hazırlar';

  @override
  String get sciBarHanging =>
      'Asılma omuzlarını ve sırtını esnetir, kavrama gücünü çalıştırır. Boydaki değişiklik geçicidir';

  @override
  String get sciCobraStretch =>
      'Kobra esneme göğsü açar ve uzun süre oturmanın yaptığı tutukluğu azaltır';

  @override
  String get sciJumping =>
      'Yüksek etkili zıplama kemiklere yük bindirir ve ergenlikte onları güçlendirmeye yardım eder';

  @override
  String get sciSwimmingBasketball =>
      'Yüzme ve basketbol kondisyon, koordinasyon ve güç kazandırır; basketboldaki zıplamalar da kemikleri güçlendirmeye yardım eder';

  @override
  String get sciEveningYoga =>
      'Akşam yogası gevşemene yardım eder ve uykudan önce kaslarını rahatlatır';

  @override
  String get sciSprintIntervals =>
      'Kısa sprintler ve dinlenme yürüyüşleri kondisyonunu ve bacak gücünü artırır';

  @override
  String get sciHiitWorkout =>
      'Yüksek yoğunluklu aralıklı antrenman kondisyonunu ve gücünü artırır';

  @override
  String get sciSquats =>
      'Vücut ağırlığı squatları bacaklarını ve duruşu destekleyen kasları güçlendirir';

  @override
  String get sciDeadliftStretch =>
      'Esnek arka bacak kasları ve daha güçlü bir sırt için deadlift esneme hareketi';

  @override
  String get sciOverheadPress =>
      'Baş üstü itiş omuzlarını ve duruş kaslarını güçlendirir';

  @override
  String get sciSkippingRope =>
      'İple tekrarlayan zıplama bacak kemiklerine yük bindirir ve onları güçlendirmeye yardım eder';

  @override
  String get sciPilatesCore =>
      'Karın gücü, omurga hizalamasını ve duruşu destekler';

  @override
  String get sciInversionHang =>
      'Ters asılma sırt kaslarını gevşetebilir. Boydaki değişiklik geçicidir';

  @override
  String get sciProtein =>
      'Protein, kemik ve kas büyümesi için gerekli amino asitleri sağlar, özellikle büyüme atılımları sırasında';

  @override
  String get sciCalciumVitaminD =>
      'Kalsiyum ve D Vitamini, kemik yoğunluğu ve doğrusal kemik büyümesinin temel yapı taşlarıdır';

  @override
  String get sciWater =>
      'Hidrasyon, büyüme plaklarına besin taşınması ve eklem kıkırdak sağlığı için gereklidir';

  @override
  String get sciAvoidJunk =>
      'İşlenmiş gıdalar ve şeker, büyüme hormonu salgılanmasını baskılayan iltihap ve insülin artışlarına neden olur';

  @override
  String get sciZincIntake => 'Çinko, büyüme hormonu üretimi için gereklidir';

  @override
  String get sciVitaminDSunlight =>
      'D Vitamini, kalsiyum emilimi ve kemik büyümesi için çok önemlidir';

  @override
  String get sciArginineFoods =>
      'L-Arjinin, büyüme hormonu salgılanmasını uyarır';

  @override
  String get sciDailyCalories =>
      'Sürekli kalori açığı IGF-1 seviyesini düşürür ve büyüme hormonu atımlarını zayıflatarak ergenlikte doğrusal büyümeyi doğrudan yavaşlatır';

  @override
  String get sciQualitySleep =>
      'Günlük büyüme hormonunun %70-80\'i derin uyku evrelerinde, özellikle 22:00-02:00 arasında salınır';

  @override
  String get sciNoScreen =>
      'Ekranlardan gelen mavi ışık, melatonin üretimini baskılar, uykuya dalmayı geciktirir ve derin uyku kalitesini düşürür';

  @override
  String get sciSleepEnvironment =>
      'Karanlık, serin ortam melatonin ve büyüme hormonunu maksimize eder';

  @override
  String get sciPreSleepRoutine =>
      'Tutarlı uyku öncesi rutin, derin uyku kalitesini %23 artırır';

  @override
  String get sciPostureCheck =>
      'Doğru duruş hizalaması, görünen boya anında 2-3 cm ekleyebilir ve omurga sıkışmasını önler';

  @override
  String get sciWallStand =>
      'Duvar duruşu, postüral kas hafızasını eğitir ve gün boyunca doğru omurga hizalamasını korumaya yardımcı olur';

  @override
  String get sciNeckStretches =>
      'Boyun esnemeleri, sıkışmayı giderir ve servikal hizalamayı iyileştirir';

  @override
  String get sciShoulderRolls =>
      'Omuzları açmak, öne doğru duruşu düzeltir, görünüşte 1-2 cm ekleyebilir';

  @override
  String get muscleSpine => 'Omurga';

  @override
  String get muscleLegs => 'Bacaklar';

  @override
  String get muscleBack => 'Sırt';

  @override
  String get muscleShoulders => 'Omuzlar';

  @override
  String get muscleArms => 'Kollar';

  @override
  String get muscleCore => 'Karın';

  @override
  String get muscleChest => 'Göğüs';

  @override
  String get muscleCalves => 'Baldırlar';

  @override
  String get muscleFullBody => 'Tüm Vücut';

  @override
  String get muscleHips => 'Kalça';

  @override
  String get muscleBones => 'Kemikler';

  @override
  String get muscleMuscles => 'Kaslar';

  @override
  String get muscleNeck => 'Boyun';

  @override
  String get muscleUpperSpine => 'Üst Omurga';

  @override
  String get muscleUpperBack => 'Üst Sırt';

  @override
  String get createRoutine => 'Rutin Oluştur';

  @override
  String get createRoutineTitle => 'Özel Rutin Oluştur';

  @override
  String get createRoutineSubtitle => 'Kendi günlük rutinini oluştur';

  @override
  String get routineIcon => 'İkon';

  @override
  String get routineTitleField => 'Başlık';

  @override
  String get routineDescField => 'Açıklama';

  @override
  String get routineDescHint => 'Rutinin kısa özeti';

  @override
  String get routineCategoryField => 'Kategori';

  @override
  String get routineDifficultyField => 'Zorluk';

  @override
  String get routineDurationField => 'Süre';

  @override
  String get routineSetsRepsField => 'Set x Tekrar';

  @override
  String get routineFormField => 'Yapılışı ve Talimatlar';

  @override
  String get routineFormHint => 'İsteğe bağlı: rutinin nasıl yapılacağı';

  @override
  String get diffBeginner => 'Başlangıç';

  @override
  String get diffIntermediate => 'Orta';

  @override
  String get diffAdvanced => 'İleri';

  @override
  String get catExercise => 'Egzersiz';

  @override
  String get catNutrition => 'Beslenme';

  @override
  String get catSleep => 'Uyku';

  @override
  String get catPosture => 'Postür';

  @override
  String get postureTip1 => 'Kameraya yan durun (yan profil).';

  @override
  String get postureTip2 => 'Objektiften ~2 metre uzakta durun.';

  @override
  String get postureTip3 => 'Kollarınız rahat olsun, dümdüz bakın.';

  @override
  String get postureTip4 => 'Doğru puanlama için dar kıyafet giyin.';

  @override
  String get postureTip5 => 'İyi aydınlatma ve düz arka plan kullanın.';

  @override
  String get kyphosisLabel => 'Kifoz (üst sırt)';

  @override
  String get lordosisLabel => 'Lordoz (alt sırt)';

  @override
  String get analyzingPosture => 'POSTÜR ANALİZ EDİLİYOR';

  @override
  String get privacyPolicy => 'Gizlilik Politikası';

  @override
  String get termsOfService => 'Kullanım Şartları';

  @override
  String version(String ver) {
    return 'Versiyon $ver';
  }

  @override
  String get rateApp => 'BeTaller\'ı Değerlendir';

  @override
  String get rateAppSubtitle => 'Değerlendirmeniz bize güç veriyor!';

  @override
  String get unitSystem => 'Ölçü Birimi';

  @override
  String get unitMetric => 'Metrik (cm, kg)';

  @override
  String get unitImperial => 'İngiliz (ft-in, lbs)';

  @override
  String get healthDisclaimer => 'Sağlık Uyarısı';

  @override
  String get healthDisclaimerBody =>
      'BeTaller genel sağlık ve fitness rehberliği sunar. Sonuçlar yaşa, genetiğe ve bireysel faktörlere göre değişir. Bu uygulama tıbbi tavsiye vermez. Egzersizler postür optimizasyonu, omurga sağlığı ve doğal alışkanlıklarla büyüme hormonu desteğine odaklanır. Yeni bir egzersiz veya beslenme programına başlamadan önce bir sağlık uzmanına danışın. Büyüme plakları kapandıktan sonra (genellikle 18-25 yaş) boy değişiklikleri ağırlıklı olarak postür iyileştirmesinden kaynaklanır.';

  @override
  String routineProteinAmountDesc(int grams) {
    return 'Bugün en az ${grams}g protein al — kilona göre hesaplandı.';
  }

  @override
  String routineWaterAmountDesc(String liters) {
    return 'Bugün en az ${liters}L su iç — kilona göre hesaplandı.';
  }

  @override
  String routineCalorieAmountDesc(int kcal) {
    return 'Büyümeyi desteklemek için bugün yaklaşık $kcal kalori al.';
  }

  @override
  String routineVitaminDAmountDesc(int iu) {
    return 'Bugün $iu IU D Vitamini al — güneş, besin veya takviyeyle.';
  }

  @override
  String routineZincAmountDesc(int mg) {
    return 'Büyüme hormonu üretimi için bugün ${mg}mg Çinko al.';
  }

  @override
  String get nutritionSupplementsTitle => 'TAKVİYELER';

  @override
  String get nutritionSupplementsDisclaimer =>
      'İsteğe bağlı destektir, besinin yerini tutmaz. Herhangi bir takviyeye başlamadan önce, özellikle 18 yaş altındaysan, bir doktora danış.';

  @override
  String get supplementVitaminDName => 'D3 Vitamini';

  @override
  String get supplementVitaminDDose => '3.000 IU';

  @override
  String get supplementVitaminDBenefit =>
      'Kemik yoğunluğu ve büyüme plağı sağlığı için kalsiyum emilimini artırır';

  @override
  String get supplementZincName => 'Çinko';

  @override
  String get supplementZincDose => '8-11mg';

  @override
  String get supplementZincBenefit =>
      'Büyüme hormonu üretimi için kritik bir mineral';

  @override
  String get supplementMagnesiumName => 'Magnezyum';

  @override
  String get supplementMagnesiumDose => '300-400mg';

  @override
  String get supplementMagnesiumBenefit =>
      'Büyüme hormonunun en çok salgılandığı derin uyku evresini destekler';

  @override
  String get supplementCalciumName => 'Kalsiyum';

  @override
  String get supplementCalciumDose => '1.000-1.300mg';

  @override
  String get supplementCalciumBenefit =>
      'Kemik yoğunluğu ve büyüme plaklarının temel yapı taşı';

  @override
  String get supplementOmega3Name => 'Omega-3';

  @override
  String get supplementOmega3Dose => '1.000mg';

  @override
  String get supplementOmega3Benefit =>
      'İltihabı azaltır, büyüme plağı fonksiyonunu destekler';

  @override
  String get supplementCollagenName => 'Kolajen + C Vitamini';

  @override
  String get supplementCollagenDose => '10g + 500mg';

  @override
  String get supplementCollagenBenefit =>
      'C Vitamini, vücudunun kolajeni kıkırdak ve kemik matrisi oluşturmakta kullanmasına yardımcı olur';

  @override
  String get sciSourcePrefix => 'Kaynak: ';

  @override
  String get program => 'Program';

  @override
  String get todaysExercises => 'BUGÜNKÜ EGZERSİZLER';

  @override
  String get dailyNutritionPlan => 'GÜNLÜK BESLENME PLANI';

  @override
  String get nutritionGoalsComplete => '🎉 Tüm beslenme hedefleri tamamlandı!';

  @override
  String get nutritionGoalsIncomplete =>
      'En iyi büyüme için beslenme hedeflerini tamamla';

  @override
  String get postureDetectingAlignment => 'Omurga hizası tespit ediliyor...';

  @override
  String get testimonial1 =>
      'Yaşım büyük olduğu için umudum yoktu ama BeTaller ile uzadım. Özgüvenim hiç bu kadar yüksek olmamıştı.';

  @override
  String get testimonialDuration1 => '4 ay';

  @override
  String get testimonial2 =>
      'Herkes \"artık büyüyemezsin\" dedi. BeTaller\'ı kullandım ve herkesi şaşırttım.';

  @override
  String get testimonialDuration2 => '3 ay';

  @override
  String get testimonial3 =>
      'Rutinlere başladıktan sonra hem boyum uzadı hem duruşum düzeldi. Çevremdekiler farkı hemen fark etti.';

  @override
  String get testimonialDuration3 => '6 ay';

  @override
  String get testimonial4 =>
      'Hâlâ büyüme çağındayım ama BeTaller\'ın etkisi inanılmaz. Hem daha uzun hem daha güçlü hissediyorum.';

  @override
  String get testimonialDuration4 => '3 ay';

  @override
  String get testimonial5 =>
      'BeTaller\'ı denemedim desem yalan olur. Kısa sürede ciddi fark hissettim, kesinlikle tavsiye ederim.';

  @override
  String get testimonialDuration5 => '4 ay';

  @override
  String get designedForYou => 'Senin için tasarlandı';

  @override
  String get designedForYouDesc =>
      'BeTaller, genetik limitine ulaşman, hatta onu aşman için sana özel kuruldu. Her özellik, senin için.';

  @override
  String get greetingAllDone => 'Harika iş! 🎯';

  @override
  String get greetingAllDoneSub => 'Bugünkü görevlerini tamamladın.';

  @override
  String greetingStreak30(int streak) {
    return '$streak günlük seri. Efsane seviyedesin.';
  }

  @override
  String greetingStreak7(int streak) {
    return '$streak günlük seri. Yoluna devam et.';
  }

  @override
  String greetingStreak3(int streak) {
    return '$streak gün art arda. Çoğu kişi bıraktı. Sen bırakmadın.';
  }

  @override
  String get greetingMorning => 'Günaydın. Yeni bir gün, yeni bir fırsat.';

  @override
  String get greetingAfternoon => 'Serine başlamak için bugün harika bir gün.';

  @override
  String get greetingEvening => 'Görevleri tamamla, serine başla.';

  @override
  String get todayCompleted => 'Bugün tamamlandı ✓';

  @override
  String get todayGoals => 'Bugünkü hedefler';

  @override
  String get challengesLabel => 'Görevler';

  @override
  String get dailyChallengesLabel => 'GÜNLÜK GÖREVLER';

  @override
  String get expiresTonight => 'Bu gece bitiyor';

  @override
  String get allChallengesCompleted => 'Hepsi tamamlandı ✓';

  @override
  String get challengesLoading => 'Yeni görevler yakında yükleniyor.';

  @override
  String get challengesLoadingTitle => 'Günlük görevler';

  @override
  String get behindPace => 'Geride kalıyorsun';

  @override
  String get growthTracking => 'Büyüme takibi';

  @override
  String get growthEmptyFirst => 'İlk boyunu kaydet, büyümeni takip et.';

  @override
  String get growthEmptySecond => 'İkinci ölçümünü kaydet, grafiğini gör.';

  @override
  String get growthSectionLabel => 'BÜYÜME';

  @override
  String get generalPerformance => 'GENEL PERFORMANS';

  @override
  String get analysisBalance => 'Denge haritan';

  @override
  String get analysisWeakest => 'En zayıf halkan';

  @override
  String get analysisPrediction => 'Boy tahmini';

  @override
  String get analysisComparison => 'Karşılaştırma';

  @override
  String get analysisGrowth => 'Büyüme durumu';

  @override
  String get analysisWeakestHint => 'Puanını en hızlı buradan yükseltirsin.';

  @override
  String get exploreLabel => 'KEŞFET';

  @override
  String get explorePosture => 'Postür Analizi';

  @override
  String get explorePostureSub => 'Duruş analizi ve düzeltme önerileri';

  @override
  String get explorePhotos => 'İlerleme Fotoğrafları';

  @override
  String get explorePhotosSub => 'Değişimi fotoğraflarla takip et';

  @override
  String get exploreNutrition => 'Beslenme';

  @override
  String get exploreNutritionSub => 'Protein, kalsiyum ve vitamin rehberi';

  @override
  String get exploreHealth => 'Sağlık Takibi';

  @override
  String get exploreHealthSub => 'Stres, kafein ve wellness takibi';

  @override
  String get exploreRecipes => 'Büyüme Tarifleri';

  @override
  String get exploreRecipesSub => 'Büyümeyi destekleyen yemek tarifleri';

  @override
  String get educationLabel => 'EĞİTİM';

  @override
  String get educationTitle => 'Boy uzatma\nbilimi';

  @override
  String get educationSubtitle => 'Uzman içerikler, araştırmalar ve rehberler';

  @override
  String get aiAnalysisLabel => 'BÜYÜME ANALİZİ';

  @override
  String get peerCompareLabel => 'AKRANLARLA KARŞILAŞTIR';

  @override
  String peerCompareText(int topPct) {
    return 'Akranlarının en üst %$topPct dilimindesin';
  }

  @override
  String get notifWaterTitle => '💧 Su İçmeyi Unutma!';

  @override
  String get notifWaterBody =>
      'Günlük su hedefine ulaştın mı? Bir bardak daha iç!';

  @override
  String get notifMorningTitle => '🌅 Günaydın! Egzersiz Vakti';

  @override
  String get notifMorningBody =>
      'Sabah germe egzersizini yap! 10 dakika omurga ve bacak kaslarını esnet.';

  @override
  String get notifRoutineTitle => '🔥 Rutinlerini Tamamla!';

  @override
  String get notifRoutineBody =>
      'Gün bitmeden rutinlerini kontrol et. Seri yapmak = disiplin!';

  @override
  String get notifProteinTitle => '🥚 Protein Günü!';

  @override
  String get notifProteinBody => 'Haftaya güçlü başla! Her öğünde protein al.';

  @override
  String get notifNewWeekTitle => '✨ Yeni Hafta, Yeni Hedefler!';

  @override
  String get notifNewWeekBody =>
      'Bu hafta rutinlerini aksatma. Küçük adımlar büyük farklar yaratır!';

  @override
  String get notifSleepTitle => '😴 Uyku Zamanı!';

  @override
  String get notifSleepBody =>
      'Büyüme hormonu 22:00-02:00 arası en yüksek. Telefonunu bırak ve uyu!';

  @override
  String get notifPostureTitle => '🧍 Duruş Kontrolü!';

  @override
  String get notifPostureBody =>
      'Sırtını dik tut, omuzlarını geri çek. Doğru duruş = 2-3 cm fark!';

  @override
  String get notifVitaminDTitle => '☀️ D Vitamini Zamanı!';

  @override
  String get notifVitaminDBody =>
      '15 dakika güneşlen! D vitamini kalsiyum emilimini artırır.';

  @override
  String get notifMidweekTitle => '✨ Yarı Yoldayız!';

  @override
  String get notifMidweekBody =>
      'Haftanın ortası. Büyüme sabır ister ama düzenli olan kazanır!';

  @override
  String get notifScreenTitle => '📵 Ekranları Kapat!';

  @override
  String get notifScreenBody =>
      'Yatmadan 1 saat önce ekranlardan uzaklaş. Mavi ışık melatonin üretimini engeller!';

  @override
  String get notifJumpTitle => '🦘 Zıplama Vakti!';

  @override
  String get notifJumpBody =>
      'Zıplama kemiklerini güçlendirmeye yardım eder. 3 set x 20 tekrar dene!';

  @override
  String get notifCalciumTitle => '🥛 Kalsiyum Zamanı!';

  @override
  String get notifCalciumBody =>
      'Bir bardak süt veya yoğurt tüket. Kalsiyum kemik gelişimi için kritik!';

  @override
  String get notifPostureCheckTitle => '🧍 Duruş Kontrolü!';

  @override
  String get notifPostureCheckBody =>
      'Telefona bakarken boynunu eğme! Dik otur dik yürü.';

  @override
  String get notifWeekendTitle => '✨ Hafta Sonu Motivasyonu';

  @override
  String get notifWeekendBody =>
      'Hafta sonu da rutinlerini aksatma! Disiplin her gün geçerli.';

  @override
  String get notifWeeklyProgressTitle => '📊 Haftalık İlerleme';

  @override
  String get notifWeeklyProgressBody =>
      'Bu haftayı nasıl geçirdin? Büyüme grafiğini kontrol et!';

  @override
  String get notifMeasureTitle => '📏 Haftalık Boy Ölçümü!';

  @override
  String get notifMeasureBody =>
      'Boyunu ölç ve kaydet! Sabah ölçümü en doğru sonucu verir.';

  @override
  String get notifEarlySleepTitle => '😴 Erken Yat, Erken Kalk!';

  @override
  String get notifEarlySleepBody =>
      'Yarın pazartesi! İyi bir uykuyla haftaya güçlü başla.';

  @override
  String get notifStreak3Title => '🔥 3 Gün Serisi!';

  @override
  String get notifStreak3Body =>
      'Harika başlangıç! 3 gün üst üste tamamladın. Devam et!';

  @override
  String get notifStreak7Title => '🏆 1 Hafta Serisi!';

  @override
  String get notifStreak7Body =>
      'İnanılmaz! 7 gün üst üste tüm rutinleri tamamladın!';

  @override
  String get notifStreak14Title => '⭐ 2 Hafta Serisi!';

  @override
  String get notifStreak14Body =>
      '14 gün disiplin! Vücudun değişmeye başlıyor.';

  @override
  String get notifStreak30Title => '👑 1 Ay Serisi!';

  @override
  String get notifStreak30Body => '30 gün! Sen bir şampiyon!';

  @override
  String get notifStreak60Title => '🌟 60 Gün Serisi!';

  @override
  String get notifStreak60Body => '60 gün! İnanılmaz bir başarı.';

  @override
  String get notifStreak100Title => '💎 100 GÜN! EFSANEVİ!';

  @override
  String get notifStreak100Body => '100 gün üst üste! Sen bir efsane oldun.';

  @override
  String get notifStreakRiskTitle => '⚠️ Serini Kaybetme!';

  @override
  String notifStreakRiskBody(int streak) {
    return '$streak günlük serin tehlikede! Rutinlerini tamamla.';
  }

  @override
  String get paywallStat1 => 'cm — senin potansiyelin kilitli';

  @override
  String get paywallTitle1 => 'Kaç cm Daha\nUzayabilirsin?';

  @override
  String get paywallBullet1a =>
      'Genetik tavanın hesaplandı, görmek ister misin?';

  @override
  String get paywallBullet1b => 'Yaşam tarzın büyümeni nasıl etkiliyor?';

  @override
  String get paywallBullet1c => 'Sana özel yol haritası seni bekliyor';

  @override
  String get paywallStat2 => 'sana özel rutin hazır';

  @override
  String get paywallTitle2 => 'Planın\nHazır';

  @override
  String get paywallBullet2a => 'Her sabah 8 dakika — omurgan için tasarlandı';

  @override
  String get paywallBullet2b => 'Uyku, beslenme, su — hepsi takip altında';

  @override
  String get paywallBullet2c => 'Her gün bir adım daha, seri kırılmasın';

  @override
  String get paywallStat3 => 'gerçek zamanlı ilerleme grafiklerin';

  @override
  String get paywallTitle3 => 'Büyümeni\nTakip Et';

  @override
  String get paywallBullet3a => 'Aylık ölçüm — büyümeni kendi gözlerinle gör';

  @override
  String get paywallBullet3b => 'Postür analizi ile şu an bile 2 cm kazan';

  @override
  String get paywallBullet3c => 'İlerleme fotoğrafları — farkı net göreceksin';

  @override
  String get paywallStat4 => 'günlük program — seviye atlıyor';

  @override
  String get paywallTitle4 => 'Her Gün\nDaha Güçlü';

  @override
  String get paywallBullet4a =>
      'XP kazan, seviyeleri aç — alışkanlık oyuna döner';

  @override
  String get paywallBullet4b => 'Hedefine ulaşanlar buradan geçti';

  @override
  String get paywallBullet4c => 'Sen de başla — ilk hafta ücretsiz';

  @override
  String get paywallRestore => 'Daha önce yapılmış bir satın alma bulunamadı';

  @override
  String get paywallRestoreNotFound =>
      'Daha önce yapılmış bir satın alma bulunamadı';

  @override
  String get paywallPromoCode => 'Promo kodun var mı?';

  @override
  String get paywallHeightUnit => 'hedef boy';

  @override
  String get paywallHeightTitle => 'Kaç cm daha uzayabilirsin?';

  @override
  String get paywallHeightDesc =>
      'Genetiğini, yaşam tarzını ve duruşunu birlikte analiz edip yıl yıl tahminini çıkarıyoruz. Sonuç sabit değil, attığın her adımla güncelleniyor.';

  @override
  String get paywallGrowthUnit => 'bu yıl';

  @override
  String get paywallGrowthTitle => 'Büyümeni birlikte takip ediyoruz';

  @override
  String get paywallGrowthDesc =>
      'Her ölçümün anında grafiğe işleniyor. İlerlemeni ay ay, santim santim görüyorsun.';

  @override
  String get paywallPostureUnit => 'duruş puanı';

  @override
  String get paywallPostureTitle => 'Duruşun, rutinlerinin anahtarı';

  @override
  String get paywallPostureDesc =>
      'Baş, omuz ve belin için 3 soruluk hızlı bir kontrol ve her birini düzeltecek egzersizler.';

  @override
  String get paywallReportUnit => 'rutin tamamlama';

  @override
  String get paywallReportTitle => 'Her hafta seni değerlendiriyoruz';

  @override
  String get paywallReportDesc =>
      'Su, uyku, rutin ve serin tek ekranda. Güçlü ve eksik yönlerini her hafta birlikte belirliyoruz.';

  @override
  String get paywallNutritionUnit => 'öğünlük günlük plan';

  @override
  String get paywallNutritionTitle => 'Komple beslenme programın hazır';

  @override
  String get paywallNutritionDesc =>
      'Kahvaltıdan akşam yemeğine, protein, kalsiyum, çinko ve D vitamini hesaplanmış tam bir günlük program.';

  @override
  String get paywallScoreUnit => 'BeTaller Puanı';

  @override
  String get paywallScoreTitle => 'Seni sürekli daha iyiye taşıyan sistem';

  @override
  String get paywallScoreDesc =>
      'Genetik, büyüme, beslenme, uyku ve disiplinin tek puanda birleşiyor. Puanın düştüğü an nerede gelişmen gerektiğini görüyorsun.';

  @override
  String get paywallPhotosUnit => 'gözle görülür fark';

  @override
  String get paywallPhotosTitle => 'Değişimini fotoğraflarla kanıtla';

  @override
  String get paywallPhotosDesc =>
      'Öncesi/sonrası karşılaştırmaların otomatik oluşuyor, zaman çizelgende her ayın fotoğrafı bir arada duruyor.';

  @override
  String get paywallReportStat => '%82';

  @override
  String get journeyIntroTitle => 'Üç adımda başlayalım';

  @override
  String get journeyIntroSubtitle =>
      'BeTaller’ı birlikte kuruyoruz. Sıradaki adım seni bekliyor.';

  @override
  String get journeyStep1Title => 'Verilerin alınması';

  @override
  String get journeyStep1Desc =>
      'Boyunu, yaşını ve yaşam tarzını alıp potansiyelini hesaplıyoruz.';

  @override
  String get journeyStep2Title => 'Uygulamanın tanıtımı';

  @override
  String get journeyStep2Desc =>
      'Her özelliğin ne işe yaradığını ve nasıl kullanılacağını tek tek gösteriyoruz.';

  @override
  String get journeyStep3Title => 'Kullanım';

  @override
  String get journeyStep3Desc =>
      'BeTaller\'i kullanarak boyunu gerçek potansiyeline ulaştırma yolculuğuna başlayalım.';

  @override
  String get journeyNow => 'ŞİMDİ';

  @override
  String get journeyDone => 'TAMAM';

  @override
  String get journeySoon => 'YAKINDA';

  @override
  String get tourHomeStreakTitle => 'Gün Serin';

  @override
  String get tourHomeStreakDesc =>
      'Disiplinini bozmadığın sürece artar. Bir günü kaçırırsan sıfırlanır, düşürme!';

  @override
  String get tourHomeXpTitle => 'Seviyen (LVL)';

  @override
  String get tourHomeXpDesc =>
      'Disiplinine bağlı kazandığın XP\'lerle yükselir. Raydan çıkma!';

  @override
  String get tourHomeGoalsTitle => 'Bugünkü Hedeflerin';

  @override
  String get tourHomeGoalsDesc =>
      'Günün rutinlerini, görevlerini ve su hedefini tek bakışta gösterir, hiçbirini gözden kaçırmazsın.';

  @override
  String get tourHomeTrackTitle => 'Su ve Uyku Takibi';

  @override
  String get tourHomeTrackDesc =>
      'Günlük su ve uyku verilerini buradan saniyeler içinde, kolayca girebilirsin.';

  @override
  String get tourPlanTabsTitle => 'Üç Sekme: Bugün, Disiplin, Beslenme';

  @override
  String get tourPlanTabsDesc =>
      'Günlük rutinlerin, haftalık programın ve beslenme planın burada üç sekmede seni bekliyor.';

  @override
  String get tourPlanLevelTitle => 'Disiplin Seviyen';

  @override
  String get tourPlanLevelDesc =>
      'Rutinlerini ne kadar düzenli tamamladığını gösterir. Seviyeni yükselttikçe daha iyi sonuçlar alırsın.';

  @override
  String get tourPlanTodayTitle => 'Bugünün Planı';

  @override
  String get tourPlanTodayDesc =>
      'Günlük rutinlerini buradan işaretleyerek tamamla, serini büyüt.';

  @override
  String get tourPlanTodayListTitle => 'Bugünkü Rutinlerin';

  @override
  String get tourPlanTodayListDesc =>
      'Yaptıkça buradan işaretle. Detaylar için bir rutine dokunup açabilirsin.';

  @override
  String get tourPlanWeekGoalsTitle => 'Bu Hafta';

  @override
  String get tourPlanWeekGoalsDesc =>
      'Bu haftadan istenen tam günler, antrenmanlar ve zorunlu ölçüm burada.';

  @override
  String get tourPlanMonthGoalsTitle => 'Bu Ay';

  @override
  String get tourPlanMonthGoalsDesc =>
      'İlerleme fotoğrafı, postür kontrolü ve bu ayki ölçümler: kaçırmaman gerekenler.';

  @override
  String get tourProgressHeightTitle => 'Güncel Boyun';

  @override
  String get tourProgressHeightDesc =>
      'Şu anki boyunu ve toplam kazancını gösterir. Yeni bir ölçümü buradan ekleyebilirsin.';

  @override
  String get tourProgressPhotosTitle => 'İlerleme Fotoğrafları';

  @override
  String get tourProgressPhotosDesc =>
      'Düzenli çektiğin fotoğraflarla değişimini gözle de takip et.';

  @override
  String get tourProgressPostureTitle => 'Duruş Analizi';

  @override
  String get tourProgressPostureDesc =>
      'Fotoğrafınla duruşunu analiz ettir, gelişmen gereken noktaları öğren.';

  @override
  String get tourAnalysisScoreTitle => 'BeTaller Skorun';

  @override
  String get tourAnalysisScoreDesc =>
      'Genetik, hız, beslenme ve uyku verilerine göre hesaplanan genel performans puanın.';

  @override
  String get tourAnalysisPredictionTitle => 'Boy Tahminin';

  @override
  String get tourAnalysisPredictionDesc =>
      'Ulaşabileceğin tahmini son boyunu ve yıl yıl gidişatını gösterir.';

  @override
  String get tourAnalysisPeerTitle => 'Akran Karşılaştırması';

  @override
  String get tourAnalysisPeerDesc =>
      'Sıralamada nerede olduğunu gör, kendini benzer yaştakilerle kıyasla.';

  @override
  String get tourHomeGoalsRoutinesTitle => 'Rutinlerin';

  @override
  String get tourHomeGoalsRoutinesDesc =>
      'Bugün tamamlaman gereken egzersiz rutinlerinin sayısını burada gör.';

  @override
  String get tourHomeGoalsChallengesTitle => 'Görevlerin';

  @override
  String get tourHomeGoalsChallengesDesc =>
      'Aktif meydan okumalarının ilerlemesini buradan takip et.';

  @override
  String get tourHomeGoalsWaterTitle => 'Su Hedefin';

  @override
  String get tourHomeGoalsWaterDesc =>
      'Günlük su hedefine ne kadar yaklaştığını burada gör.';

  @override
  String get tourHomeReminderTitle => 'Sıradaki Hatırlatıcın';

  @override
  String get tourHomeReminderDesc =>
      'Bir sonraki hatırlatman ne zaman gelecek, buradan gör ve düzenle.';

  @override
  String get tourHomeChallengesTitle => 'Meydan Okumaların';

  @override
  String get tourHomeChallengesDesc =>
      'Aktif meydan okumaları tamamlayarak ekstra XP kazan.';

  @override
  String get tourHomeGrowthTitle => 'Büyüme Durumun';

  @override
  String get tourHomeGrowthDesc =>
      'Toplam ve son ölçümün arasındaki farkı, kaç ölçüm girdiğini burada gör.';

  @override
  String get tourHomeExploreTitle => 'Keşfet';

  @override
  String get tourHomeExploreDesc =>
      'Beslenme rehberleri, büyüme tarifleri ve daha fazlası burada seni bekliyor.';

  @override
  String get tourPlanProgramHeaderTitle => '70 Günlük Programın';

  @override
  String get tourPlanProgramHeaderDesc =>
      'Toplam ilerlemeni, bulunduğun seviyeyi ve günü bu halkada gör.';

  @override
  String get tourPlanProgramLevelsTitle => 'Seviyeler';

  @override
  String get tourPlanProgramLevelsDesc =>
      '10 seviyeden hangisinde olduğunu ve hangilerinin hâlâ kilitli olduğunu gör.';

  @override
  String get tourPlanNutritionHeaderTitle => 'Beslenme İlerlemen';

  @override
  String get tourPlanNutritionHeaderDesc =>
      'Günlük beslenme rutinlerinden kaçını tamamladığını buradan takip et.';

  @override
  String get tourPlanNutritionFirstTitle => 'Beslenme Rutinleri';

  @override
  String get tourPlanNutritionFirstDesc =>
      'Boy uzamana destek olacak beslenme alışkanlıklarını buradan işaretle.';

  @override
  String get tourProgressChartTitle => 'Büyüme Eğrisi';

  @override
  String get tourProgressChartDesc =>
      'Geçmiş ölçümlerini grafikte gör, nereye doğru gittiğini anla.';

  @override
  String get tourProgressReportTitle => 'Haftalık Rapor';

  @override
  String get tourProgressReportDesc =>
      'Haftalık ilerlemeni özetleyen raporunu buradan incele.';

  @override
  String get tourProgressHistoryTitle => 'Ölçüm Geçmişin';

  @override
  String get tourProgressHistoryDesc =>
      'Kaydettiğin tüm boy ölçümlerini zaman çizelgesinde gör.';

  @override
  String get tourAnalysisRadarTitle => 'Denge Haritan';

  @override
  String get tourAnalysisRadarDesc =>
      'Genetik, büyüme hızı, beslenme, uyku ve disiplin dengeni radar grafikte gör, en zayıf halkanı öğren.';

  @override
  String get tourAnalysisDailyNeedsTitle => 'Günlük İhtiyaçların';

  @override
  String get tourAnalysisDailyNeedsDesc =>
      'Boyuna ve kilona özel günlük protein, kalori, uyku ve su ihtiyacını burada gör.';

  @override
  String get journeyDataDoneTitle => 'İlk adım tamam';

  @override
  String get journeyDataDoneSubtitle =>
      'Verilerini aldık ve potansiyelini hesapladık. Sırada uygulamayı tanımak var.';

  @override
  String get journeyContinue => 'Devam Et';

  @override
  String get journeyEnterApp => 'Uygulamaya Geç';

  @override
  String get journeyProgressLabel => 'Başlangıç';

  @override
  String get journeyTourDoneTitle => 'BeTaller\'a hoş geldin!';

  @override
  String get journeyTourDoneSubtitle =>
      'Üç adımı da tamamladın. Şimdi sıra sende: ilk rutinini tamamlayarak yolculuğuna başla.';

  @override
  String get journeyViewPlansButton => 'Kullanım için planları gör';

  @override
  String get paywallRestoreLabel => 'Satın Alımları Geri Yükle';

  @override
  String get paywallYearly => 'Yıllık';

  @override
  String get paywallBestValue => 'En iyi değer';

  @override
  String paywallSavePercent(String percent) {
    return '%$percent TASARRUF';
  }

  @override
  String paywallPerWeek(String price) {
    return '$price/hafta';
  }

  @override
  String paywallPerMonth(String price) {
    return '$price/ay';
  }

  @override
  String paywallPerYear(String price) {
    return '$price/yıl';
  }

  @override
  String get paywallMonthly => 'Aylık';

  @override
  String get paywallWeekly => 'Haftalık';

  @override
  String get paywallFreeTrial => '3 gün ücretsiz';

  @override
  String get paywallLoadError => 'Satın alma yüklenemedi, tekrar dene';

  @override
  String get paywallCtaAlt => 'Devam Et';

  @override
  String get paywallTrialDisclaimer =>
      '3 gün ücretsiz · sonra otomatik yenilenir · istediğin zaman iptal et';

  @override
  String get paywallYearlyDisclaimer =>
      'Yıllık otomatik yenilenir · istediğin zaman iptal et';

  @override
  String paywallTrialThenWeekly(String days, String price) {
    return '$days gün ücretsiz, sonra $price/hafta · istediğin zaman iptal et';
  }

  @override
  String paywallTrialThenMonthly(String days, String price) {
    return '$days gün ücretsiz, sonra $price/ay · istediğin zaman iptal et';
  }

  @override
  String paywallTrialThenYearly(String days, String price) {
    return '$days gün ücretsiz, sonra $price/yıl · istediğin zaman iptal et';
  }

  @override
  String get paywallRenewsWeekly =>
      'Haftalık otomatik yenilenir · istediğin zaman iptal et';

  @override
  String get paywallRenewsMonthly =>
      'Aylık otomatik yenilenir · istediğin zaman iptal et';

  @override
  String get resultCardTitle => 'Tahmini yetişkin boyun';

  @override
  String resultRange(String min, String max) {
    return 'Olası aralık: $min ile $max arası';
  }

  @override
  String resultPercentile(String percent) {
    return 'Yaşıtlarına göre yüzdelik dilimin: $percent';
  }

  @override
  String resultGrowthLeft(String amount) {
    return 'Tahmini kalan büyüme: $amount';
  }

  @override
  String get resultFootnote =>
      'Anne ve babanın boyuna ve büyüme eğrisi verilerine dayalı bir tahmindir. Tıbbi tavsiye değildir.';

  @override
  String get postureCheckTitle => 'Hızlı duruş kontrolü';

  @override
  String get postureCheckIntro =>
      'Topukların, kalçan ve kürek kemiklerin duvara değecek şekilde dur ve üç soruyu cevapla. Puanın cevaplarından hesaplanır; fotoğraf önce-sonra karşılaştırması için saklanır.';

  @override
  String get postureQHead =>
      'Çeneni kaldırmadan başının arkası duvara değiyor mu?';

  @override
  String get postureQHeadA1 => 'Evet, rahatça';

  @override
  String get postureQHeadA2 => 'Ancak geriye zorlarsam';

  @override
  String get postureQHeadA3 => 'Hayır, arada boşluk var';

  @override
  String get postureQShoulders =>
      'Yan fotoğrafında omuzların kulaklarına göre nerede?';

  @override
  String get postureQShouldersA1 => 'Kulaklarımla aynı hizada';

  @override
  String get postureQShouldersA2 => 'Biraz önde';

  @override
  String get postureQShouldersA3 => 'Belirgin şekilde öne kapanık';

  @override
  String get postureQLowerBack =>
      'Elini belinin arkasına kaydır. Ne kadar boşluk var?';

  @override
  String get postureQLowerBackA1 => 'Düz bir el ancak sığıyor';

  @override
  String get postureQLowerBackA2 => 'Hiç boşluk yok';

  @override
  String get postureQLowerBackA3 => 'Yumruk sığıyor';

  @override
  String get postureCheckSave => 'Puanımı gör';

  @override
  String get postureCheckNote =>
      'Bu bir öz-değerlendirmedir, tıbbi değerlendirme değildir.';

  @override
  String get paywallTester => 'Tester';

  @override
  String get introTag1 => 'TAHMİN';

  @override
  String get introTag2 => 'BÜYÜME';

  @override
  String get introTag3 => 'TAKİP';

  @override
  String get introTag4 => 'GAMİFİKASYON';

  @override
  String get introTag5 => 'TOPLULUK';

  @override
  String get introTitle1 => 'Boy potansiyelini\nkeşfet';

  @override
  String get introSubtitle1 =>
      'Genetik, yaş ve yaşam tarzına göre\ntam potansiyelini hesaplayalım.';

  @override
  String get introTitle2 => 'Her gün 1 adım\ndaha uzun';

  @override
  String get introSubtitle2 =>
      'Kişiselleştirilmiş egzersiz ve beslenme\nplanıyla potansiyelini zorla.';

  @override
  String get introTitle3 => 'Her santimetreyi\ntakip et';

  @override
  String get introSubtitle3 =>
      'Aylık ölçümlerle gerçek ilerlemenin\nnasıl geliştiğini izle.';

  @override
  String get introTitle4 => 'Seviyeleri aş,\nödülleri kazan';

  @override
  String get introSubtitle4 =>
      '70 günlük programları tamamla,\nXP kazan ve yeni seviyeleri aç.';

  @override
  String get introTitle5 => 'Binlerce kişi\nzaten büyüdü';

  @override
  String get introSubtitle5 =>
      'Hedefine ulaşan kullanıcı topluluğuna\nsen de katıl.';

  @override
  String get criticalWindow => 'KRİTİK PENCERE';

  @override
  String get heightPotentialFading => 'Boy potansiyelin hakkında';

  @override
  String get fadingAway => 'gerçekler..';

  @override
  String get painHookDesc =>
      'Her geçen gün, doğru alışkanlıklar olmadan santimler kalıcı olarak kayboluyor. Ama bu hâlâ tersine çevrilebilir.';

  @override
  String get painGeneticTitle => 'Genetiğin her şeyi değil';

  @override
  String get painGeneticDesc =>
      'Genetik %60\'ı belirliyor, ama geri kalan %40\'ı yaptıkların belirliyor. BeTaller tam da bu %40 için burada.';

  @override
  String get painGeneticTag => 'Analiz';

  @override
  String get painSleepTitle => 'Uyku rutinini optimize et';

  @override
  String get painSleepDesc =>
      'Her gece doğru uyku büyüme hormonu üretimini %70 artırabilir. BeTaller uyku takibini otomatik yapar, sen sadece uyu.';

  @override
  String get painSleepTag => 'Takip';

  @override
  String get painPostureTitle => 'Postürünle şu an santim kazan';

  @override
  String get painPostureDesc =>
      'Doğru duruş sana anında 1,5-3 cm katabilir. BeTaller\'ın günlük postür rutini bunu birkaç haftada yerleştirir.';

  @override
  String get painPostureTag => 'Postür';

  @override
  String get painExerciseTitle => 'Sana özel egzersiz planın hazır';

  @override
  String get painExerciseDesc =>
      'Sabah esnemesi, asılma, omurga rutinleri: BeTaller bunları senin için hazırladı ve planladı. Her gün 8-12 dakika yeter.';

  @override
  String get painExerciseTag => 'Rutinler';

  @override
  String get painNutritionTitle => 'Beslenmen büyümeni doğrudan etkiler';

  @override
  String get painNutritionDesc =>
      'Protein, kalsiyum, D vitamini: BeTaller hangi besinleri ne zaman alman gerektiğini her gün hatırlatır.';

  @override
  String get painNutritionTag => 'Beslenme';

  @override
  String get painTrackingTitle => 'Büyümeni gözlerinle takip et';

  @override
  String get painTrackingDesc =>
      'Aylık ölçüm, ilerleme fotoğrafları, büyüme grafiği: kazandığın her santimi gör.';

  @override
  String get painTrackingTag => 'İlerleme';

  @override
  String get selectYourGender => 'Cinsiyetini seç';

  @override
  String get onboardingPredictSubtitle =>
      'Boy potansiyelini tahmin etmek ve sana özel plan oluşturmak için kullanılacak.';

  @override
  String get other => 'Diğer';

  @override
  String get whenWereYouBorn => 'Ne zaman doğdun?';

  @override
  String get heightAndWeight => 'Boy ve kilo';

  @override
  String get parentsHeight => 'Anne-baba boyu';

  @override
  String get weeklyWorkout => 'Haftalık antrenman';

  @override
  String get workoutsPerWeek => 'Haftada antrenman';

  @override
  String get whatsYourEthnicity => 'Etnik kökenin nedir?';

  @override
  String get whiteCaucasian => 'Beyaz / Kafkas';

  @override
  String get blackAfricanAmerican => 'Siyahi / Afrikalı Amerikalı';

  @override
  String get hispanicLatino => 'Hispanik / Latin';

  @override
  String get asian => 'Asyalı';

  @override
  String get middleEasternIndigenous => 'Orta Doğulu / Yerli';

  @override
  String get dontWantToAnswer => 'Cevap vermek istemiyorum';

  @override
  String get footSizeLabel => 'Ayak numarası';

  @override
  String get selectYourSize => 'Numaranı seç';

  @override
  String get whatsYourDreamHeight => 'Hedef boyun ne?';

  @override
  String get dreamHeightCalcSubtitle =>
      'Girdiğin bilgilere göre bu boya ulaşma olasılığını hesaplayacağız.';

  @override
  String get dreamHeightLabel => 'Hedef boy';

  @override
  String get sleepQuestion => 'Her gece kaç saat\nuyuyorsun?';

  @override
  String get thousandsSucceeded => 'Binlerce Kişi\nBaşardı';

  @override
  String get youCanToo => 'Sen de başarabilirsin';

  @override
  String get yearsOld => 'yaşında';

  @override
  String get verifiedLabel => 'Doğrulanmış';

  @override
  String get scientificData => 'BİLİMSEL VERİ';

  @override
  String get longTermResults => 'BeTaller uzun vadeli\nsonuçlar yaratır';

  @override
  String get longTermResultsSubtitle =>
      'Pek çok kişi yanlış alışkanlıklar yüzünden nihai boyuna ulaşamıyor.';

  @override
  String get yourFinalHeight => 'Nihai boyun';

  @override
  String get badHabitsLegend => 'Kötü alışkanlıklar';

  @override
  String get optimizedLegend => 'Optimize edilmiş';

  @override
  String get chartFact1Pct => '%30';

  @override
  String get chartFact1Desc => 'Boy alışkanlıklarla\ndeğiştirilebilir';

  @override
  String get chartFact2Pct => '9-10s';

  @override
  String get chartFact2Desc => 'İdeal uyku büyüme\nhormonunu artırır';

  @override
  String get chartFact3Pct => '3 cm';

  @override
  String get chartFact3Desc => 'Postür iyileştirmeyle\nkazanılabilir';

  @override
  String get didYouKnow => 'Biliyor muydun?';

  @override
  String get didYouKnowFact1 => 'Günlük alışkanlıklar boyun %30\'unu etkiler';

  @override
  String get didYouKnowFact2 => 'Omurga kasılması 1.5-3 cm boyunu çalar';

  @override
  String get didYouKnowFact3 => 'Uyku eksikliği HGH\'ı %70 düşürür';

  @override
  String get transformJourneyBegins => 'Dönüşüm\nYolculuğun Başlıyor';

  @override
  String get transformJourneySubtitle =>
      'Bilimsel olarak kanıtlanmış program seni\nhedefine adım adım taşır.';

  @override
  String get week1Label => '1H';

  @override
  String get week1Title => '1. Hafta';

  @override
  String get week1Desc => 'Omurga düzelir, duruş pozisyonu iyileşir';

  @override
  String get month1Label => '1A';

  @override
  String get month1Title => '1. Ay';

  @override
  String get month1Desc => 'İlk görünür santimler, uyku kalitesi artar';

  @override
  String get month3Label => '3A';

  @override
  String get month3Title => '3. Ay';

  @override
  String get month3Desc => 'Ortalama +1.5–2.5 cm kazanım, kas gelişimi';

  @override
  String get month6Label => '6A';

  @override
  String get month6Title => '6. Ay';

  @override
  String get month6Desc => 'Maksimum potansiyeline ulaş, yeni boyunla yaşa';

  @override
  String get reachYourGoal => 'Hedefine Ulaş';

  @override
  String get journeyBullet1 => 'Maksimum potansiyelini ortaya çıkar';

  @override
  String get journeyBullet2 => 'Yeni boyunla yaşamaya başla';

  @override
  String get journeyBullet3 => 'Başarı hikayeni yaz';

  @override
  String get unlockButton => 'Kilitleri Aç';

  @override
  String get dreamHeightOdds => 'Hedef boy\nolasılığı';

  @override
  String get growthCompleteLabel => 'Büyüme\ntamamlanma';

  @override
  String get tallerThanPct => 'Yaşıtlarının %76.7\'sinden uzun';

  @override
  String get levelNovice => 'Acemi';

  @override
  String get levelBuilder => 'Geliştirici';

  @override
  String get levelGrinder => 'Azimkar';

  @override
  String get levelWarrior => 'Savaşçı';

  @override
  String get levelGodTier => 'Efsanevi';

  @override
  String get levelDesc0 => 'Temelini oluştur';

  @override
  String get levelDesc1 => 'Büyümeyi hızlandır';

  @override
  String get levelDesc2 => 'Antrenmanı yoğunlaştır';

  @override
  String get levelDesc3 => 'Limitlerini zorla';

  @override
  String get levelDesc4 => 'Acısız zafer olmaz';

  @override
  String get levelDesc5 => 'Şampiyon zihniyeti';

  @override
  String get levelDesc6 => 'Elit performans';

  @override
  String get levelDesc7 => 'Bedenine hakim ol';

  @override
  String get levelDesc8 => 'Efsanevi disiplin';

  @override
  String get levelDesc9 => 'Maksimum potansiyel';

  @override
  String levelLabel(int level) {
    return 'SEVİYE $level';
  }

  @override
  String daysLeftProgram(int days) {
    return 'Programında $days gün kaldı';
  }

  @override
  String get tapLabel => 'TIKLA';

  @override
  String kcalPer100g(int calories) {
    return '$calories kcal / 100g';
  }

  @override
  String get dayShort => 'Gün';

  @override
  String get legendShort => 'Kısa';

  @override
  String get legendBelowAvg => 'Orta altı';

  @override
  String get legendAverage => 'Ortalama';

  @override
  String get legendTall => 'Uzun';

  @override
  String get legendVeryTall => 'Çok uzun';

  @override
  String get pctBottom5 => 'Alt 5%';

  @override
  String get pctBottom25 => 'Alt 25%';

  @override
  String get pctMedian => 'Ortalama';

  @override
  String get pctTop25 => 'Üst 25%';

  @override
  String get pctTop5 => 'Üst 5%';

  @override
  String get fallingBehind => 'Geride kalıyorsun';

  @override
  String readTimeMinutes(int minutes) {
    return '$minutes dk okuma';
  }

  @override
  String get inThisArticle => 'Bu makalede';

  @override
  String get nextArticle => 'Sonraki makale';

  @override
  String get purchaseUnavailable =>
      'Satın alma tamamlanamadı. Lütfen tekrar dene.';

  @override
  String get viewPlan => 'Planı Görüntüle';

  @override
  String get viewPlanSubtitle => 'Abonelik detaylarını görüntüle';

  @override
  String predictionConfidenceHint(String percent) {
    return 'Boy ölçümü ekledikçe tahmin %$percent\'e ulaşır';
  }

  @override
  String get paywallSlideHomeTitle => 'Günün tek ekranda';

  @override
  String get paywallSlideHomeCaption =>
      'Rutin, su, uyku: kapatman gereken üç halka.';

  @override
  String get paywallSlideProgressTitle => 'Her santimi gör';

  @override
  String get paywallSlideProgressCaption => 'Ölçümlerin anında eğriye işlenir.';

  @override
  String get paywallSlideAnalysisTitle => 'Beş metrik, tek şekil';

  @override
  String get paywallSlideAnalysisCaption => 'Radar en zayıf halkanı söyler.';

  @override
  String get paywallSlidePotentialTitle => 'Potansiyelini öğren';

  @override
  String get paywallSlidePotentialCaption =>
      'Yaşıtlarının dağılımında yerini gör.';

  @override
  String get paywallSlideDisciplineTitle => 'Seriyi kırma';

  @override
  String get paywallSlideDisciplineCaption => 'Her gün seviyeni yukarı taşır.';

  @override
  String get paywallSlideRemindersTitle => 'Doğru anda hatırlat';

  @override
  String get paywallSlideRemindersCaption =>
      'Saatlerini kur, gerisini uygulama halleder.';

  @override
  String get paywallSlidePostureTitle => 'Duruşunu düzelt';

  @override
  String get paywallSlidePostureCaption =>
      'Yan fotoğraf, kısa bir öz-kontrol, net bir rutin.';

  @override
  String paywallTrialHeadline(String days) {
    return '$days GÜN ÜCRETSİZ';
  }

  @override
  String paywallTrialThen(String price) {
    return 'Sonra $price · istediğin zaman iptal et';
  }

  @override
  String paywallYearlyBilled(String price) {
    return '$price / yıl · istediğin zaman iptal et';
  }

  @override
  String get obBedtimeTitle => 'Genelde saat kaçta uyursun?';

  @override
  String get obBedtimeSubtitle => 'Uyku hatırlatmanı bu saate göre kuracağız.';

  @override
  String get obWorkoutTimeTitle => 'Egzersizini saat kaçta yaparsın?';

  @override
  String get obWorkoutTimeSubtitle =>
      'Antrenman hatırlatman tam o saatte gelsin.';

  @override
  String get obMealsTitle => 'Günde kaç öğün yersin?';

  @override
  String get obMealsSubtitle =>
      'Saatlere dokunup kendine göre ayarlayabilirsin.';

  @override
  String obMealsCount(String count) {
    return '$count öğün';
  }

  @override
  String obMealLabel(String n) {
    return '$n. öğün';
  }

  @override
  String get obProteinTitle => 'Günde kaç gram protein alırsın?';

  @override
  String get obProteinSubtitle =>
      'Yaklaşık bir değer yeter. Planını buna göre kuruyoruz.';

  @override
  String get obCaloriesTitle => 'Günde ortalama kaç kalori alırsın?';

  @override
  String get obCaloriesSubtitle =>
      'Tahmini söylemen yeterli, sonra birlikte netleştiririz.';

  @override
  String get obNotSure => 'Emin değilim';

  @override
  String get silNow => 'ŞİMDİ';

  @override
  String get silPotential => 'POTANSİYEL';

  @override
  String get chartMeasured => 'Ölçümlerin';

  @override
  String chartPotential(String height) {
    return 'Potansiyel $height';
  }

  @override
  String chartDream(String height) {
    return 'Hedefin $height';
  }

  @override
  String get targetsTitle => 'Bugün senin için';

  @override
  String get targetsSubtitle =>
      'Yaşına, kilona ve antrenmanına göre hesaplandı.';

  @override
  String get targetProtein => 'Protein';

  @override
  String get targetCalcium => 'Kalsiyum';

  @override
  String get targetVitaminD => 'D vitamini';

  @override
  String get targetWater => 'Su';

  @override
  String get targetSleep => 'Uyku';

  @override
  String get targetMove => 'Antrenman';

  @override
  String targetPerMeal(String g) {
    return 'Öğün başına $g g';
  }

  @override
  String get unitHours => 'sa';

  @override
  String get unitMinutes => 'dk';

  @override
  String get planStrength => 'Güç';

  @override
  String get planJump => 'Zıplama & sprint';

  @override
  String get planMobility => 'Esneme';

  @override
  String get planSport => 'Spor';

  @override
  String get planPosture => 'Duruş';

  @override
  String get planRest => 'Dinlenme';

  @override
  String planWeekTitle(int days) {
    return 'Bu haftan: $days antrenman günü';
  }

  @override
  String get planPreviewTitle => 'Planın hazır';

  @override
  String planPreviewTraining(int days) {
    return 'Haftada $days gün, büyümeye göre antrenman';
  }

  @override
  String planPreviewProtein(int grams) {
    return 'Günde $grams g protein, öğünlerine bölünmüş';
  }

  @override
  String planPreviewSleep(String hours) {
    return '$hours saat uyku, yatma saati hatırlatmasıyla';
  }

  @override
  String nTrainTitle(String plan, int minutes) {
    return 'Bugün: $plan · $minutes dk';
  }

  @override
  String get nRestTitle => 'Bugün dinlenme günü';

  @override
  String get nRestBody =>
      '10 dakika esneme yeter. Toparlanmak da planın parçası.';

  @override
  String nProteinTitle(int grams) {
    return 'Bugünkü protein hedefin: $grams g';
  }

  @override
  String nProteinBody(int grams) {
    return 'Öğün başına yaklaşık $grams g: yumurta, yoğurt, tavuk, mercimek.';
  }

  @override
  String nWaterTitle(String liters) {
    return 'Su hedefin: $liters';
  }

  @override
  String get nWaterBody => 'Şimdi bir bardak iç, bugünün hedefinde kal.';

  @override
  String get nSleepTitle => 'Yatma vakti';

  @override
  String nSleepBody(String hours) {
    return 'Hedefin $hours saat uyku. Ekranı bırak, ışığı kıs.';
  }

  @override
  String nMeasureBody(String potential) {
    return 'Potansiyelin: $potential. Sabah ölç, grafiğin ilerlesin.';
  }

  @override
  String get nTrialDay1Title => 'Planın seni bekliyor';

  @override
  String nTrialDay1Body(String plan, int minutes) {
    return 'Bugün: $plan, $minutes dk. Boyunu gir, grafiğin başlasın.';
  }

  @override
  String get nTrialEndTitle => 'Ücretsiz denemen yarın bitiyor';

  @override
  String nTrialEndBody(String price) {
    return 'Sonra $price ile devam eder. Planın ve ilerlemen her durumda kayıtlı kalır.';
  }

  @override
  String get trophyContinue => 'Devam';

  @override
  String get guideSteps => 'Adım adım';

  @override
  String get guideMistakes => 'Sık yapılan hatalar';

  @override
  String get guideTip => 'İpucu';

  @override
  String get homeHeroTitle => 'Boyun ve potansiyelin';

  @override
  String homeHeroGap(String cm) {
    return 'Önünde $cm var';
  }

  @override
  String get anSubtitle => 'Skorun, onu ne yükseltir ve nereye gidiyorsun';

  @override
  String get anScoreLabel => 'BeTaller Skoru';

  @override
  String get anTierStarting => 'Başlangıç';

  @override
  String get anTierBuilding => 'Gelişiyor';

  @override
  String get anTierRising => 'Yükseliyor';

  @override
  String get anTierStrong => 'Güçlü';

  @override
  String get anTierPeak => 'Zirve';

  @override
  String anTrendUp(int n) {
    return 'Geçen haftaya göre +$n';
  }

  @override
  String anTrendDown(int n) {
    return 'Geçen haftaya göre -$n';
  }

  @override
  String get anTrendFlat => 'Geçen haftayla aynı';

  @override
  String get anTrendFirst => 'Haftalık eğilimin gelecek hafta başlar';

  @override
  String anNextTier(int n, String tier) {
    return '$tier seviyesine $n puan';
  }

  @override
  String get anTopTier => 'En üst seviye. Orada kal';

  @override
  String anCoverage(int n, int total) {
    return '$total sinyalin $n tanesine dayanıyor';
  }

  @override
  String get anNoScoreTitle => 'Henüz yeterli veri yok';

  @override
  String get anNoScoreBody =>
      'Bugün uykunu, biraz su ya da bir antrenman kaydet, ilk skorun görünsün.';

  @override
  String get anFastestWin => 'En hızlı kazanç';

  @override
  String get anBreakdownTitle => 'Skorunu oluşturanlar';

  @override
  String get anBreakdownHint =>
      'Her sinyal kendi verinden 0 ile 100 arasında puanlanır. Yüzde, ne kadar etkilediğini gösterir.';

  @override
  String anWeight(int n) {
    return '%$n';
  }

  @override
  String get anNoData => 'Henüz veri yok';

  @override
  String get anNotCounted => 'Sayılmıyor';

  @override
  String get anFTraining => 'Antrenman';

  @override
  String get anFConsistency => 'Süreklilik';

  @override
  String get anFSleep => 'Uyku';

  @override
  String get anFHydration => 'Su';

  @override
  String get anFNutrition => 'Beslenme';

  @override
  String get anFPosture => 'Duruş';

  @override
  String get anFMeasuring => 'Ölçüm';

  @override
  String get anFGrowth => 'Büyüme hızı';

  @override
  String get anFHeadroom => 'Büyüme payı';

  @override
  String anBTraining(int done, int planned) {
    return 'Son 7 günde planlanan $planned antrenman gününün $done tanesi';
  }

  @override
  String get anBTrainingNone =>
      'Antrenman yaptığın günleri haftalık planınla karşılaştırır.';

  @override
  String anBConsistency(int streak, int active, int days) {
    return '$streak günlük seri, $days günün $active tanesinde planın yarısı tamam';
  }

  @override
  String get anBConsistencyNone =>
      'Serini ve planının en az yarısını bitirdiğin günleri sayar.';

  @override
  String anBSleep(String hours, String target, int days) {
    return 'Gecede ortalama $hours sa, hedef $target sa, $days gece kaydı';
  }

  @override
  String get anBSleepNone => 'Son 7 günde uyku kaydı yok.';

  @override
  String anBHydration(String litres, String target, int days) {
    return 'Günde ortalama $litres, hedef $target, $days gün kaydı';
  }

  @override
  String get anBHydrationNone => 'Son 7 günde su kaydı yok.';

  @override
  String anBNutrition(int done, int planned) {
    return 'Son 7 günde $planned beslenme alışkanlığının $done tanesi tamam';
  }

  @override
  String get anBNutritionNone =>
      'Planındaki protein, kalsiyum, çinko ve D vitamini alışkanlıklarını sayar.';

  @override
  String anBPosture(int raw, int days) {
    return 'Duvar öz kontrolü $raw/100, $days gün önce';
  }

  @override
  String anBPostureToday(int raw) {
    return 'Duvar öz kontrolü $raw/100, bugün';
  }

  @override
  String get anBPostureNone => 'Henüz duruş öz kontrolü yok.';

  @override
  String anBMeasuring(int days) {
    return 'Son ölçüm $days gün önce';
  }

  @override
  String get anBMeasuringToday => 'Bugün ölçüldü';

  @override
  String get anBMeasuringNone => 'Henüz ölçüm yok.';

  @override
  String anBGrowth(String v, String e) {
    return 'Yılda $v, yaşına göre tipik $e';
  }

  @override
  String get anBGrowthNone =>
      'Arasında yaklaşık 6 ay olan iki ölçüm gerekiyor.';

  @override
  String get anBGrowthAdult =>
      'Büyüme plakları genelde 21 yaşında kapanır, bu yüzden büyüme hızı sana sayılmıyor.';

  @override
  String anBHeadroom(String cm) {
    return 'Bugün ile potansiyelin arasında $cm';
  }

  @override
  String get anATraining => 'Bugünkü antrenmana başla';

  @override
  String get anAConsistency => 'Bugünkü planın yarısını bitir';

  @override
  String get anASleepLog => 'Dün geceki uykunu kaydet';

  @override
  String anASleep(String target) {
    return 'Bu gece $target saat uyu';
  }

  @override
  String get anAHydrationLog => 'Bir bardak su kaydet';

  @override
  String anAHydration(String left) {
    return 'Bugün $left daha iç';
  }

  @override
  String get anAHydrationDone => 'Bugünkü hedef tamam. Yarın da aynısı';

  @override
  String get anANutrition => 'Bugünkü beslenme alışkanlıklarını işaretle';

  @override
  String get anAPostureFirst => '1 dakikalık duruş öz kontrolü yap';

  @override
  String get anAPostureRedo => 'Duruş öz kontrolünü yenile';

  @override
  String get anAPostureKeep => 'Günlük duruş rutinini sürdür';

  @override
  String get anAMeasure => 'Boyunu şimdi ölç';

  @override
  String get anAMeasureKeep => 'Gelecek hafta tekrar ölç';

  @override
  String anAGrowthWait(int days) {
    return '$days gün sonra tekrar ölç';
  }

  @override
  String get anAGrowth => 'Takip için 2 haftada bir ölç';

  @override
  String get anAHeadroom => 'Potansiyelini gör';

  @override
  String get anPotentialTitle => 'Potansiyelin';

  @override
  String get anPotentialLabel => 'Tahmini yetişkin boyu';

  @override
  String anPotentialToGo(String cm) {
    return '+$cm kaldı';
  }

  @override
  String get anPotentialReached => 'Tahmini boyuna ulaştın';

  @override
  String get anPotentialNote =>
      'Uygulamanın her yerinde aynı sayı. Sadece yukarı gider.';

  @override
  String anDreamLine(String h) {
    return 'Hedefin: $h';
  }

  @override
  String get anSourcesTitle => 'Santimetreler nereden geliyor';

  @override
  String get anSourcesGenes => 'Genler ve yaş';

  @override
  String get anSourcesHabits => 'Uyku, beslenme, antrenman';

  @override
  String get anSourcesPosture => 'Duruş';

  @override
  String get anPctTitle => 'Yaşına göre boyun';

  @override
  String anPctValue(int p) {
    return 'Yaşıtlarının %$p kadarı senden kısa';
  }

  @override
  String get anPctBasis => 'ABD CDC büyüme eğrileri, aynı yaş ve cinsiyet';

  @override
  String get anPctMore => 'Tam karşılaştırma';

  @override
  String get anNeedsBasis => 'Yaşın, kilon ve antrenmanına göre hesaplandı';

  @override
  String get anCalcium => 'Kalsiyum';

  @override
  String get anVitaminD => 'D vitamini';

  @override
  String get anMovement => 'Hareket';

  @override
  String get anUnitMin => 'dk';

  @override
  String get anUnitHours => 'sa';

  @override
  String get anPerDay => 'günde';

  @override
  String get anPerNight => 'gecede';

  @override
  String get anUnlockScoreTitle => 'BeTaller Skorunun tamamı';

  @override
  String get anUnlockScoreBody =>
      'Skor, arkasındaki dokuz sinyal ve sıradaki adım.';

  @override
  String get anUnlockSourcesTitle => 'Santimetrelerin nereden geldiğini gör';

  @override
  String get anUnlockNeedsTitle => 'Sana göre hesaplanmış günlük ihtiyaçların';

  @override
  String get anUnlockCta => 'Kilidi aç';

  @override
  String get anFlowResultTitle => 'Grafiğine kaydedildi';

  @override
  String get anFlowResultBody =>
      'Geçmiş boyların artık ölçümlerin ve potansiyelinle aynı eğride.';

  @override
  String get anFlowOpenAnalysis => 'Analizini aç';

  @override
  String anTopPct(int p) {
    return 'İLK %$p';
  }

  @override
  String get anNeedsTitle => 'Günlük ihtiyaçların';

  @override
  String get pgUnlockPro => 'Pro ile aç';

  @override
  String get pgPhotosLockedTitle => 'Değişimini gör';

  @override
  String get pgPhotosLockedBody =>
      'İki haftada bir boyunla birlikte fotoğraf kaydet, istediğin ikisini kaydırıcıyla karşılaştır.';

  @override
  String get pgTransformationTitle => 'Değişimin';

  @override
  String get pgHeightChange => 'boy farkı';

  @override
  String get pgDaysApart => 'gün arayla';

  @override
  String pgCompareMeaningGrew(String delta, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days gün',
    );
    return 'Bu iki fotoğraf arasında $delta, aralarında $_temp0 var.';
  }

  @override
  String pgCompareMeaningSame(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days gün',
    );
    return 'Aynı boy, aralarında $_temp0 var. Önce duruş ve vücut değişir, boy aylar içinde gelir.';
  }

  @override
  String get pgModeSlider => 'Kaydırıcı';

  @override
  String get pgModeSideBySide => 'Yan yana';

  @override
  String get pgDragToReveal => 'Karşılaştırmak için kaydır';

  @override
  String get pgOnePhotoTitle => 'Önce fotoğrafın kaydedildi';

  @override
  String pgOnePhotoBody(String date) {
    return 'İlk karşılaştırmanı görmek için bir sonrakini $date tarihinde aynı pozda çek.';
  }

  @override
  String get pgEmptyTitle => 'Değişimini başlat';

  @override
  String get pgEmptyBody =>
      'İki haftada bir, aynı pozda, aynı yerde, üzerinde boyunla bir fotoğraf. Birkaç ay sonra 1. gün ile bugün arasında kaydırarak karşılaştırırsın.';

  @override
  String get pgTakeFirstPhoto => 'İlk fotoğrafını çek';

  @override
  String get pgPhotoDueNow => 'Yeni fotoğraf zamanı';

  @override
  String pgNextPhotoOn(String date) {
    return 'Sonraki fotoğraf $date';
  }

  @override
  String pgDayN(int n) {
    return '$n. gün';
  }

  @override
  String get pgNewPhoto => 'Yeni fotoğraf';

  @override
  String get pgGuideTitle => 'Her seferinde aynı poz';

  @override
  String get pgGuideSubtitle =>
      'Fotoğraflar ancak aynı şekilde çekilirse iyi karşılaştırılır.';

  @override
  String get pgGuideGhost =>
      'Son fotoğrafın soluk olarak görünüyor. Kendini ona hizala.';

  @override
  String get pgGuideStep1 => '2 m uzakta dur, telefon göğüs hizasında';

  @override
  String get pgGuideStep2 => 'Kameraya dön, ayaklar bitişik, kollar serbest';

  @override
  String get pgGuideStep3 => 'Aynı yer, aynı ışık, vücudu saran kıyafet';

  @override
  String get pgGuideDistance => '2 m';

  @override
  String get pgChestHeight => 'göğüs hizası';

  @override
  String get pgTakePhoto => 'Fotoğraf çek';

  @override
  String get pgFromGallery => 'Galeriden seç';

  @override
  String get pgChoosePhoto => 'Bir fotoğraf seç';

  @override
  String get pgPostureTitle => 'Duruş kontrolü';

  @override
  String get pgPostureLockedTitle => 'Zayıf noktalarını bul';

  @override
  String get pgPostureLockedBody =>
      'Başını, omuzlarını ve belini puanla, her biri için iki egzersiz al, puanını hafta hafta izle.';

  @override
  String get pgAreaHead => 'Baş';

  @override
  String get pgAreaShoulders => 'Omuzlar';

  @override
  String get pgAreaLowerBack => 'Bel';

  @override
  String get pgHeadMeaning0 =>
      'Başın tam omuzlarının üzerinde. Günlük kısa bir sıfırlamayla orada tut.';

  @override
  String get pgHeadMeaning1 =>
      'Gevşediğinde başın öne kayıyor. Uzun telefon kullanımında çok yaygın ve çabuk düzelir.';

  @override
  String get pgHeadMeaning2 =>
      'Başın omuzlarının önünde duruyor. Önce bunu düzelt: her fotoğrafta seni daha kısa gösteriyor.';

  @override
  String get pgShouldersMeaning0 =>
      'Omuzların kulaklarınla aynı hizada. Sırtının üst kısmı işini yapıyor.';

  @override
  String get pgShouldersMeaning1 =>
      'Omuzların biraz önde. Gergin göğüs kasları onları içe çekiyor; göğsü açmak geri getirir.';

  @override
  String get pgShouldersMeaning2 =>
      'Omuzların yuvarlak. Sırtının üst kısmı öne kıvrılıyor ve duruşundan boy götürüyor.';

  @override
  String get pgLowerBackMeaning0 =>
      'Doğal bir eğri. Kalçan ve karın kasların omurganı olması gereken yerde tutuyor.';

  @override
  String get pgLowerBackMeaning1 =>
      'Belin düz. Hafif geriye esneme ve hareketlilik doğal eğriyi geri getirir.';

  @override
  String get pgLowerBackMeaning2 =>
      'Belinde belirgin bir çukur var. Gergin kalça kasları leğeni öne yatırıyor; esnetmek ve güçlü karın kasları dengeler.';

  @override
  String get pgLegacyMeaning =>
      'Bu sorular yokken eski bir sürümle kaydedildi. Bu bölge için öneri almak üzere kontrolü yeniden yap.';

  @override
  String get pgHowItWorks => 'Kontrol nasıl çalışır';

  @override
  String get pgYourPosture => 'Duruşun';

  @override
  String pgCheckedOn(String date) {
    return '$date kontrolü';
  }

  @override
  String get pgOutOf100 => '100 üzerinden';

  @override
  String get pgAllAreasGood => 'Üç bölge de iyi görünüyor. Böyle kalsın.';

  @override
  String pgStartWith(String area) {
    return 'Önce buradan başla: $area';
  }

  @override
  String pgVsLastCheck(String delta) {
    return 'Son kontrole göre $delta';
  }

  @override
  String get pgStatusGood => 'İyi';

  @override
  String get pgStatusFair => 'Daha iyi olabilir';

  @override
  String get pgStatusFix => 'Önce bunu düzelt';

  @override
  String get pgKeepItWith => 'Korumak için';

  @override
  String get pgFixItWith => 'Düzeltmek için';

  @override
  String get pgRetakeNow => 'Haftalık kontrol zamanı';

  @override
  String pgRetakeIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Sonraki kontrol $n gün sonra',
      one: 'Sonraki kontrol yarın',
    );
    return '$_temp0';
  }

  @override
  String get pgRetakeBodyDue =>
      'Aynı duvar, aynı üç soru. Haftalık kontroller egzersizlerin işe yarayıp yaramadığını gösterir.';

  @override
  String pgRetakeBodyWait(String date) {
    return '$date tarihine kadar yukarıdaki egzersizleri yap, sonra işe yaradı mı görmek için kontrolü tekrarla.';
  }

  @override
  String get pgRetakeCheck => 'Kontrolü tekrarla';

  @override
  String get pgRetakeAnyway => 'Şimdi tekrarla';

  @override
  String get pgHistoryTitle => 'Puanların';

  @override
  String pgSinceFirst(String delta) {
    return 'İlkinden bu yana $delta';
  }

  @override
  String get pgHistoryOne =>
      'Bu ilk kontrolün. 7 gün sonra tekrarla, gidişatın burada başlasın.';

  @override
  String get pgPostureIntroTitle => 'Ne kadar dik duruyorsun?';

  @override
  String get pgPostureIntroBody =>
      'Duvara yaslanıp üç soru, yaklaşık bir dakika. Bir puan ve her zayıf nokta için iki egzersiz alırsın.';

  @override
  String get pgPostureStep1 =>
      'Topukların, kalçan ve kürek kemiklerin duvara değecek şekilde dur.';

  @override
  String get pgPostureStep2 =>
      'Sonra geriye bakabilmek için tüm vücudun kadrajda olacak şekilde yandan fotoğraf çek.';

  @override
  String get pgPostureStep3 =>
      'Üç soruyu dürüstçe yanıtla. Puanın senin cevaplarından gelir.';

  @override
  String get pgPostureStep4 => 'Haftada bir, günün aynı saatinde tekrarla.';

  @override
  String get pgStartCheck => 'Duruş kontrolünü başlat';

  @override
  String pgWeekRange(String start, String end) {
    return '$start - $end';
  }

  @override
  String get pgGradeGreat => 'Şampiyon bir hafta';

  @override
  String get pgGradeGood => 'Sağlam bir hafta';

  @override
  String get pgGradeOk => 'Isınıyorsun';

  @override
  String get pgGradeStart => 'Yeni bir başlangıç';

  @override
  String get pgTopWeek => 'Zirve hafta';

  @override
  String pgVsLastWeek(String delta) {
    return 'Geçen haftaya göre $delta';
  }

  @override
  String get pgDaysCompleted => 'planın tamamlandığı gün';

  @override
  String get pgDayStreak => 'günlük seri';

  @override
  String pgBestDay(String day) {
    return 'En iyi: $day';
  }

  @override
  String get pgNextWeekFocus => 'Gelecek haftanın odağı';

  @override
  String pgFocusPlan(int n, int done) {
    return 'Planının tamamını $n gün bitir. Bu hafta $done gün bitirdin.';
  }

  @override
  String pgFocusWorkouts(int n, int done) {
    return '$n antrenman yap. Bu hafta $done yaptın.';
  }

  @override
  String get pgFocusMeasure =>
      'Boyunu bir kez ölç: sabah, çıplak ayak, aynı yerde. Gerçek değişimi böyle görürsün.';

  @override
  String pgFocusKeepDay(String day) {
    return 'Tüm hedefler tamam. Şimdi $day gününü de tam yap.';
  }

  @override
  String get pgFocusKeep =>
      'Tüm hedefler tamam, her gün dolu. Aynı plan, aynı ritim.';

  @override
  String get pgHeightThisWeek => 'Bu haftaki boy';

  @override
  String pgHeightNow(String height) {
    return 'Şu an $height';
  }

  @override
  String get pgNoMeasurementWeek => 'Bu hafta henüz ölçüm yok';

  @override
  String get pgFirstMeasurement => 'İlk ölçümün';

  @override
  String pgStartedAt(String height) {
    return 'Başlangıç $height';
  }

  @override
  String pgPotentialAt(String height) {
    return 'Potansiyel $height';
  }

  @override
  String pgToPotential(String cm) {
    return 'Tahmini potansiyeline $cm kaldı.';
  }

  @override
  String get pgPotentialReached =>
      'Tahmini potansiyelindesin. Duruş çalışması görünen boyuna hâlâ katkı sağlar.';

  @override
  String get pgHabitsToday => 'Bugün kaydedilenler';

  @override
  String plWorkoutMeta(int moves, int minutes) {
    return '$moves hareket · $minutes dk';
  }

  @override
  String plDoneCount(int done, int total) {
    return '$done/$total tamam';
  }

  @override
  String get plStartWorkout => 'Antrenmana başla';

  @override
  String get plContinueWorkout => 'Antrenmana devam et';

  @override
  String get plWorkoutDoneToday => 'Bugünkü antrenman tamam';

  @override
  String get plTraining => 'Antrenman';

  @override
  String get plHabits => 'Günlük alışkanlıklar';

  @override
  String get plRestDayNote =>
      'Hafif gün: kısa bir yoga akışı yarına esnek kalmanı sağlar.';

  @override
  String plDoseReps(int sets, int reps) {
    return '$sets x $reps tekrar';
  }

  @override
  String plDoseSeconds(int sets, int seconds) {
    return '$sets x $seconds sn';
  }

  @override
  String plDoseSecondsSide(int sets, int seconds) {
    return '$sets x $seconds sn her taraf';
  }

  @override
  String plDoseMinutes(int minutes) {
    return '$minutes dk';
  }

  @override
  String plHabitProtein(int grams) {
    return '$grams g, öğünlerine bölünmüş';
  }

  @override
  String plHabitWater(String liters) {
    return 'Gün boyunca $liters';
  }

  @override
  String plHabitSleep(String hours) {
    return 'Bu gece $hours saat';
  }

  @override
  String get plYourRoutines => 'Rutinlerin';

  @override
  String get plNewRoutine => 'Yeni rutin';

  @override
  String get plCustomEmpty =>
      'Kendi rutinini oluştur, her gün buradan işaretle.';

  @override
  String plDeleteRoutineQ(String name) {
    return '\"$name\" silinsin mi?';
  }

  @override
  String get plHoldToDelete => 'Silmek için rutine basılı tut.';

  @override
  String plSetOf(int current, int total) {
    return 'Set $current/$total';
  }

  @override
  String get plRest => 'Dinlen';

  @override
  String get plStartSet => 'Seti başlat';

  @override
  String get plSetDone => 'Set bitti';

  @override
  String get plSkipRest => 'Dinlenmeyi geç';

  @override
  String get plNextMove => 'Sonraki hareket';

  @override
  String get plSkipMove => 'Geç';

  @override
  String plUpNext(String name) {
    return 'Sırada: $name';
  }

  @override
  String get plLastMove => 'Son hareket';

  @override
  String get plWorkoutComplete => 'Antrenman tamamlandı';

  @override
  String plWorkoutSummary(int moves, int minutes) {
    return 'Yaklaşık $minutes dakikada $moves hareket. Her antrenman sayılır.';
  }

  @override
  String get plEachSide => 'Her iki taraf';

  @override
  String get plMoveDone => 'Hareket tamam';

  @override
  String plRepsBig(int reps) {
    return '$reps tekrar';
  }

  @override
  String get plSessionHint => 'Kendi temponda yap, bitince tamama dokun.';

  @override
  String plProgramDayOf(int day, int total) {
    return 'Gün $day/$total';
  }

  @override
  String get plTodayStep => 'Bugünkü adım';

  @override
  String get plTickToComplete => 'Günü tamamlamak için her hareketi işaretle';

  @override
  String plNextDayTomorrow(int day) {
    return '$day. gün yarın açılıyor. Dinlenmek de büyümenin parçası.';
  }

  @override
  String plNextLevelIn(int days, int level) {
    return 'Seviye $level için $days gün';
  }

  @override
  String get plProgramFinished => '70 günün hepsi tamam. Programı bitirdin.';

  @override
  String plDayCompleteToast(int day) {
    return '$day. gün tamamlandı';
  }

  @override
  String get plLevelWeek => 'Bu seviyenin haftası';

  @override
  String get plProgressionTitle => 'Nasıl zorlaşıyor';

  @override
  String get plNow => 'Şimdi';

  @override
  String plLevelN(int n) {
    return 'Sv $n';
  }

  @override
  String get plUnlockProgram => '70 günlük programın kilidini aç';

  @override
  String get plProgramPitch =>
      'Haftada bir olmak üzere 10 seviye. Her biri tutuşlarına saniye, sıçramalarına tekrar, hazır olduğunda da bir set ekler.';

  @override
  String plDayLocked(int day) {
    return 'Önce $day. günü bitir';
  }

  @override
  String plCurrentDay(int day) {
    return 'Gün $day';
  }

  @override
  String get plTodaysTargets => 'Bugünkü hedeflerin';

  @override
  String get plTargetsBasis => 'Yaşına, kilona ve antrenmanına göre hesaplandı';

  @override
  String plProteinSplit(int meals, int grams) {
    return '$meals öğün x $grams g';
  }

  @override
  String get plZinc => 'Çinko';

  @override
  String get plMagnesium => 'Magnezyum';

  @override
  String get plEnergy => 'Enerji';

  @override
  String get plChecklist => 'Bugünün listesi';

  @override
  String plCheckProtein(int grams) {
    return 'Protein $grams g';
  }

  @override
  String plCheckCalcium(String mg) {
    return 'Kalsiyum $mg mg';
  }

  @override
  String plCheckVitaminD(String iu) {
    return 'D vitamini $iu IU';
  }

  @override
  String plCheckWater(String liters) {
    return 'Su $liters';
  }

  @override
  String plFromMeals(String amount) {
    return 'İşaretlenen öğünlerden $amount';
  }

  @override
  String get plVitaminDNote =>
      'Öğle güneşinde kollar ve yüz açık 15 dk, ya da doktorunun onayladığı bir takviye';

  @override
  String plWaterLogged(String liters) {
    return 'Şu ana kadar $liters';
  }

  @override
  String get plMealPlan => 'Öğün planın';

  @override
  String get plMealPlanSub =>
      'Gerçek yiyecekler, gerçek gramlar, hedeflerine göre';

  @override
  String get plSnack => 'Ara öğün';

  @override
  String plMealSum(int protein, String calcium, String kcal) {
    return '$protein g protein · $calcium mg kalsiyum · $kcal kcal';
  }

  @override
  String plMealGoal(int grams) {
    return 'hedef $grams g';
  }

  @override
  String get plMarkEaten => 'Yedim olarak işaretle';

  @override
  String get plEaten => 'Yendi';

  @override
  String get plPlanTotal => 'Günlük toplam';

  @override
  String plFillEnergy(String planKcal, String kcal) {
    return 'Bu öğünler $kcal kcal ihtiyacının yaklaşık $planKcal kısmını karşılar. Kalanını meyve, sebze, ekmek ya da pilavla tamamla.';
  }

  @override
  String get plWeeklyMenu => 'Haftalık menü';

  @override
  String get plWeeklyMenuSub => 'Her gün farklı bir tabak, aynı hedefler';

  @override
  String get plUnlockMenu => 'Tüm haftalık menünün kilidini aç';

  @override
  String get plRecipes => 'Tarifler';

  @override
  String get plRecipesSub => 'Hızlı, proteini yüksek yemekler';

  @override
  String get plNutritionGuide => 'Beslenme rehberi';

  @override
  String get plNutritionGuideSub => 'Besinler, yiyecekler, takviyeler';

  @override
  String plPieces(int n) {
    return '$n adet';
  }

  @override
  String get plFoodOats => 'Yulaf ezmesi';

  @override
  String get plFoodMilk => 'Süt';

  @override
  String get plFoodBanana => 'Muz';

  @override
  String get plFoodWalnuts => 'Ceviz';

  @override
  String get plFoodGreekYogurt => 'Süzme yoğurt';

  @override
  String get plFoodYogurt => 'Yoğurt';

  @override
  String get plFoodEggs => 'Yumurta';

  @override
  String get plFoodBread => 'Tam buğday ekmeği';

  @override
  String get plFoodWhiteCheese => 'Beyaz peynir';

  @override
  String get plFoodHardCheese => 'Kaşar peyniri';

  @override
  String get plFoodSalad => 'Domates salatalık salatası';

  @override
  String get plFoodOrange => 'Portakal';

  @override
  String get plFoodPeanutButter => 'Fıstık ezmesi';

  @override
  String get plFoodSpinach => 'Ispanak';

  @override
  String get plFoodCottageCheese => 'Lor peyniri';

  @override
  String get plFoodChicken => 'Tavuk göğsü';

  @override
  String get plFoodBulgur => 'Bulgur pilavı';

  @override
  String get plFoodAyran => 'Ayran';

  @override
  String get plFoodTuna => 'Ton balığı (konserve)';

  @override
  String get plFoodPasta => 'Makarna';

  @override
  String get plFoodBeef => 'Yağsız kıyma (köfte)';

  @override
  String get plFoodRice => 'Pirinç pilavı';

  @override
  String get plFoodChickpeas => 'Nohut';

  @override
  String get plFoodSalmon => 'Somon';

  @override
  String get plFoodBroccoli => 'Brokoli';

  @override
  String get plFoodPotato => 'Haşlanmış patates';

  @override
  String get plFoodLentils => 'Mercimek';

  @override
  String get plFoodSardines => 'Sardalya';

  @override
  String get plFoodAlmonds => 'Badem';

  @override
  String get plFoodKefir => 'Kefir';

  @override
  String get plFoodPumpkinSeeds => 'Kabak çekirdeği';

  @override
  String get wtCoffee => 'Kahve';

  @override
  String get wtTea => 'Çay';

  @override
  String get wtCola => 'Kola';

  @override
  String get wtEnergyDrink => 'Enerji';

  @override
  String get crCustomBadge => 'Özel';

  @override
  String get crNameHint => 'Örn. Sabah Enerji Esnemesi';

  @override
  String get crDoseHint => 'Örn. 3x10 tekrar ya da 3x30 saniye';

  @override
  String get paywallLifetime => 'Ömür boyu';

  @override
  String paywallOnce(String price) {
    return '$price tek seferlik';
  }

  @override
  String get paywallLifetimeBadge => 'Abonelik yok';

  @override
  String get paywallLifetimeDisclaimer =>
      'Tek seferlik ödeme · abonelik yok, yenilenmez';

  @override
  String get pwSlidePotentialTitle => 'Potansiyelini gör';

  @override
  String get pwSlidePotentialCaption =>
      'Yaşından, boyundan ve anne babanın boyundan hesaplanır.';

  @override
  String get pwSlideTodayTitle => 'Her gün için bir plan';

  @override
  String get pwSlideTodayCaption => 'Video rehberli kısa günlük antrenmanlar.';

  @override
  String get pwSlideProgramTitle => '70 gün, 10 seviye';

  @override
  String get pwSlideProgramCaption =>
      'Hareketler her hafta biraz daha zorlaşır.';

  @override
  String get pwSlideNutritionTitle => 'Büyümek için beslen';

  @override
  String get pwSlideNutritionCaption =>
      'Sana özel günlük protein, kalsiyum ve D vitamini hedefleri.';

  @override
  String get pwSlideChartTitle => 'Eğrinin yükselişini izle';

  @override
  String get pwSlideChartCaption =>
      'Her ölçüm, potansiyeline giden yola eklenir.';

  @override
  String get pwSlideScoreTitle => 'Alışkanlıkların için tek skor';

  @override
  String get pwSlideScoreCaption => 'Önce hangi alışkanlığı düzelteceğini gör.';

  @override
  String get pwSlidePostureTitle => 'Bugün daha dik dur';

  @override
  String get pwSlidePostureCaption =>
      'Hızlı bir duruş kontrolü ve onu düzelten hareketler.';

  @override
  String get pwExample => 'Örnek';

  @override
  String pwYouLine(String now, String potential) {
    return 'Sen: $now → potansiyel $potential';
  }

  @override
  String pwExampleLine(String now, String potential) {
    return 'Örnek: $now → potansiyel $potential';
  }

  @override
  String get tv3NewEyebrow => 'Yenilikler';

  @override
  String get tv3NewTitle => 'BeTaller büyük bir güncelleme aldı';

  @override
  String get tv3NewDesc =>
      'Yeni plan, yeni program, yeni görünüm. İşte yenilikler.';

  @override
  String get tv3PotentialTitle => 'İşte potansiyelin';

  @override
  String get tv3PotentialDesc =>
      'Bugünkü boyun ve ulaşabileceğin boy yan yana. Plan aradaki farkı kapatır.';

  @override
  String get tv3TodayTitle => 'Bugünün planı';

  @override
  String tv3TodayDesc(String button) {
    return 'Bugüne özel kısa bir antrenman. $button düğmesine dokun ve adım adım ilerle.';
  }

  @override
  String get tv3ProgramTitle => '70 günlük Disiplin';

  @override
  String get tv3ProgramDesc =>
      '10 seviye boyunca günde bir adım. Her gün bir öncekinin üstüne koyar.';

  @override
  String get tv3NutritionTitle => 'Günlük hedeflerin';

  @override
  String get tv3NutritionDesc =>
      'Protein, kalsiyum, D vitamini ve su, vücuduna göre hesaplandı.';

  @override
  String get tv3ChartTitle => 'Eğrini izle';

  @override
  String get tv3ChartDesc =>
      'Bir iki haftada bir ölç, çizginin potansiyeline doğru yükselişini gör.';

  @override
  String get tv3ScoreTitle => 'BeTaller Skorun';

  @override
  String get tv3ScoreDesc =>
      'Nasıl gittiğini tek bir sayı söyler. Önce en zayıf alanını yükselt.';

  @override
  String get tv3Next => 'İleri';

  @override
  String get tv3ShowMe => 'Göster';

  @override
  String get tv3Done => 'Hadi başlayalım';

  @override
  String get obWhyTitle => 'Neden daha uzun olmak istiyorsun?';

  @override
  String get obWhySubtitle =>
      'Uyanların hepsini seç. Planın senin sebebinle başlar.';

  @override
  String get obWhyConfidence => 'Kendime daha çok güvenmek';

  @override
  String get obWhyImpression => 'Daha güçlü bir ilk izlenim bırakmak';

  @override
  String get obWhySports => 'Sporda daha iyi olmak';

  @override
  String get obWhyClothes => 'Kıyafetlerimin daha iyi durması';

  @override
  String get obWhyPhotos => 'Fotoğraflarda daha iyi çıkmak';

  @override
  String get obWhyPotential => 'Sadece potansiyelimi öğrenmek';

  @override
  String get obTriedTitle => 'Daha önce başka boy uygulaması denedin mi?';

  @override
  String get obTriedSubtitle =>
      'Yanlış cevap yok. Burada neyin farklı olduğunu göstermemize yardım ediyor.';

  @override
  String get obTriedStopped => 'Evet, ama bıraktım';

  @override
  String get obTriedStill => 'Evet, hâlâ kullanıyorum';

  @override
  String get obTriedFirst => 'Hayır, bu ilki';

  @override
  String get obTriedStoppedTitle => 'Tek başına bir sayı seni ileri taşımaz';

  @override
  String get obTriedStoppedBody =>
      'Çoğu uygulama sana bir sayı verir. BeTaller onu her gün işaretleyebileceğin bir plana çevirir, hatırlatmalar da senin saatlerinde gelir.';

  @override
  String get obTriedStillTitle => 'İşine yarayanı bırakma';

  @override
  String get obTriedStillBody =>
      'BeTaller günlük kısmı ekler: kendi cevaplarından kurulan, adım adım işaretleyebileceğin bir plan.';

  @override
  String get obTriedFirstTitle => 'Başlamak için iyi bir yer';

  @override
  String get obTriedFirstBody =>
      'Burada sadece bir sayı almayacaksın. BeTaller cevaplarını her gün işaretleyebileceğin bir plana çevirir.';

  @override
  String get obTriedCardTitle => 'Her gün işaretleyeceklerin';

  @override
  String get obTriedItem1 => 'Haftana göre seçilmiş kısa bir antrenman';

  @override
  String get obTriedItem2 => 'Protein hedefin';

  @override
  String get obTriedItem3 => 'Zamanında uyku';

  @override
  String get obBlockTitle => 'Seni ne engelliyor?';

  @override
  String get obBlockSubtitle =>
      'Uyanların hepsini seç. Planın bunlara göre şekillenir.';

  @override
  String get obBlockForget => 'Unutuyorum';

  @override
  String get obBlockTime => 'Yeterince vaktim yok';

  @override
  String get obBlockExercises => 'Hangi egzersizleri yapacağımı bilmiyorum';

  @override
  String get obBlockMotivation => 'Motivasyonumu kaybediyorum';

  @override
  String get obBlockBedtime => 'Geç yatıyorum';

  @override
  String get obBlockMeals => 'Öğün atlıyorum';

  @override
  String get obFirstTitle => 'Uzadığında ilk ne yapacaksın?';

  @override
  String get obFirstSubtitle => 'Gözünün önüne getir. Hedefin bu.';

  @override
  String get obFirstWardrobe => 'Gardırobumu yenilemek';

  @override
  String get obFirstMuscle => 'Kas yapmak';

  @override
  String get obFirstPhotos => 'Daha çok fotoğraf paylaşmak';

  @override
  String get obFirstTeam => 'Bir takımın seçmelerine katılmak';

  @override
  String get obFirstFeelGood => 'Özel bir şey yok, sadece iyi hissetmek';

  @override
  String get obBuiltChip => 'Sana özel';

  @override
  String get obBuiltTitle => 'Planın, tamamen sana göre';

  @override
  String get obBuiltReason => 'Sebebin';

  @override
  String get obBuiltGoal => 'Hedef';

  @override
  String get obBuiltWhen => 'Oraya vardığında';

  @override
  String get obBuiltBlockers => 'Engellerin ve çözümleri';

  @override
  String get obFixForget => 'Seçtiğin saatlerde hatırlatmalar';

  @override
  String get obFixTime => 'Kısa seanslar, çoğu 15 dakika civarı';

  @override
  String get obFixExercises => 'Videolu hareketler, adım adım';

  @override
  String get obFixMotivation => 'Seni devam ettiren seriler ve seviyeler';

  @override
  String get obFixBedtime => 'Uyku hedefi ve yatma saati hatırlatması';

  @override
  String get obFixMeals => 'Protein hedefi ve öğün planı';

  @override
  String get obNotifTitle => 'BeTaller sana tam zamanında hatırlatır';

  @override
  String get obNotifSubtitle =>
      'Verdiğin saatlere göre ayarlı. İstediğin zaman değiştirebilirsin.';

  @override
  String get obNotifWorkout => 'Antrenman';

  @override
  String obNotifWorkoutDetail(String time) {
    return '$time antrenmanından 30 dk önce';
  }

  @override
  String get obNotifMeal => 'Öğün ve protein';

  @override
  String obNotifMealDetail(String time) {
    return 'Saat $time öğününde';
  }

  @override
  String get obNotifWater => 'Su';

  @override
  String get obNotifWaterDetail => 'Öğleden sonra su molası';

  @override
  String get obNotifSleep => 'Uykuya hazırlan';

  @override
  String obNotifSleepDetail(String time) {
    return '$time yatış saatinden bir saat önce';
  }

  @override
  String get obNotifAllow => 'Hatırlatmaları aç';

  @override
  String get obNotifNotNow => 'Şimdi değil';

  @override
  String get obNotifNow => 'şimdi';

  @override
  String get ftOneFree => '1 ücretsiz';

  @override
  String get ftFreeToday => 'Bugün ücretsiz';

  @override
  String get ftContinuePro => 'Pro ile devam et';

  @override
  String get ftNotNow => 'Şimdi değil';

  @override
  String get ftOutWorkoutTitle => 'Ücretsiz antrenmanını kullandın';

  @override
  String get ftOutWorkoutBody =>
      'Serini Pro ile sürdür: her gün rehberli antrenman, her hareket senin için zamanlanmış.';

  @override
  String get ftOutDayTitle => 'Ücretsiz ilk günün bitti';

  @override
  String get ftOutDayBody =>
      'Planın, hedeflerin ve gelişimin burada okunmaya devam eder. Serini Pro ile sürdür: planını işaretle, suyu ve uykuyu her gün kaydet.';

  @override
  String get ftOutPostureTitle => 'Ücretsiz duruş kontrolünü kullandın';

  @override
  String get ftOutPostureBody =>
      'Sonucun burada kalır. Pro ile her hafta yeniden kontrol et, duruşunun düzeldiğini gör.';

  @override
  String get ftOutPhotosTitle => 'Ücretsiz fotoğraf karşılaştırmanı kullandın';

  @override
  String get ftOutPhotosBody =>
      'O ikili sende kalır. Pro ile daha çok fotoğraf ekle, istediğin ikisini karşılaştır.';

  @override
  String get ftOutReportTitle => 'Ücretsiz haftalık raporunu kullandın';

  @override
  String get ftOutReportBody =>
      'Pro ile her hafta tam özetini al: her gün puanlı, hedeflerin ve daha iyi yapacağın bir şey.';

  @override
  String get ftOutScoreTitle => 'Ücretsiz skor dökümünü gördün';

  @override
  String get ftOutScoreBody =>
      'Skorun ekranda kalır. Onu neyin oluşturduğunu ve sırada ne yapacağını her gün Pro ile gör.';

  @override
  String get ftOutArticleTitle => 'Ücretsiz makaleni okudun';

  @override
  String get ftOutArticleBody =>
      'O makale senin için açık kalır. Tüm kütüphaneyi Pro ile oku.';

  @override
  String get ftWhyWorkout => 'Rehberli antrenmanlar Pro\'ya dahil';

  @override
  String get ftWhyPlan => 'Planını işaretlemek Pro\'ya dahil';

  @override
  String get ftWhyProgram => '70 günlük program Pro\'ya dahil';

  @override
  String get ftWhyWater => 'Her gün su kaydetmek Pro\'ya dahil';

  @override
  String get ftWhySleep => 'Her gün uyku kaydetmek Pro\'ya dahil';

  @override
  String get ftWhyNutrition => 'Günlük beslenme planın Pro\'ya dahil';

  @override
  String get ftWhyPosture => 'Haftalık duruş kontrolleri Pro\'ya dahil';

  @override
  String get ftWhyPhotos => 'Fotoğraf karşılaştırmaları Pro\'ya dahil';

  @override
  String get ftWhyReport => 'Haftalık raporun Pro\'ya dahil';

  @override
  String get ftWhyScore => 'Skor dökümün Pro\'ya dahil';

  @override
  String get ftWhyArticle => 'Tüm kütüphane Pro\'ya dahil';

  @override
  String get ftPlanLocked =>
      'Planın burada okunmaya devam eder. İşaretlemek Pro\'ya dahil.';

  @override
  String get ftNutritionLocked =>
      'Hedeflerin ve öğünlerin burada okunmaya devam eder. İşaretlemek Pro\'ya dahil.';

  @override
  String get ftPreviewTag => 'Önizleme';

  @override
  String get ftPreviewTitle => 'Önizlemen buydu';

  @override
  String get ftPreviewBody =>
      'Bu antrenmanın devamı Pro\'ya dahil. Sırada bunlar var:';

  @override
  String get ftFreeWorkoutUsed =>
      'Bu senin ücretsiz rehberli antrenmanındı. Pro ile her gün devam eder.';

  @override
  String get ftScoreLockedTitle => 'Skorunu ne oluşturuyor';

  @override
  String get ftScoreLockedBody =>
      'Skorunun her parçası, neye dayandığı ve sıradaki tek adım.';

  @override
  String get ftReportLockedTitle => 'Haftanın tamamı';

  @override
  String get ftReportLockedBody =>
      'Her gün planına göre puanlı, hedeflerin, boyun ve gelecek hafta için tek odak.';

  @override
  String get ftPhotosLockedTitle => 'Bu ikisini karşılaştır';

  @override
  String get ftPhotosLockedBody =>
      'Ücretsiz karşılaştırmanı kullandın. Pro ile istediğin iki fotoğraf arasında kaydır.';

  @override
  String get ftArticleFreeLine => 'İlk makalen ücretsiz. İstediğini seç.';

  @override
  String get plFinishWorkout => 'Bitir';

  @override
  String get obTriedMostApps => 'Çoğu uygulama';

  @override
  String get obTriedThatsIt => 'Bir sayı, o kadar.';

  @override
  String get obTriedPlanLabel => 'BeTaller\'la bir günün';

  @override
  String get obTriedProteinSub => 'Öğünlerine bölünmüş';

  @override
  String get obTriedSleepSub => 'Yatmadan önce bir hatırlatma';

  @override
  String get obTriedFeatVideo => 'Videolu hareketler';

  @override
  String get obTriedFeatReminders => 'Senin saatlerinde hatırlatma';

  @override
  String get obTriedFeatStreaks => 'Seriler ve seviyeler';

  @override
  String get obBedtimeUnknown => 'Bilmiyorum, belirsiz';

  @override
  String obBedtimeUnknownHint(String time) {
    return 'Yaşına göre gereken uykuya bakarak $time öneriyoruz. İstediğin zaman değiştirebilirsin.';
  }

  @override
  String get obWorkoutTimeUnknown => 'Bilmiyorum, belirli bir saatim yok';

  @override
  String obWorkoutTimeUnknownHint(String time) {
    return 'Şimdilik $time kullanacağız. İstediğin zaman değiştirebilirsin.';
  }

  @override
  String obNotifSleepDetailSuggested(String time) {
    return 'Öneri: yatış saati $time civarı. İstediğin zaman değiştir.';
  }

  @override
  String obNotifWorkoutDetailSuggested(String time) {
    return 'Öneri: antrenman $time civarı. İstediğin zaman değiştir.';
  }

  @override
  String get obNotifSubtitleSuggested =>
      'Verdiğin saatlere göre ayarlı, emin olmadığın yerde bir öneriyle. İstediğin zaman değiştirebilirsin.';

  @override
  String get plFoodBrownRice => 'Esmer pirinç';

  @override
  String get unitHeightTitle => 'Boy birimi';

  @override
  String get unitWeightTitle => 'Kilo birimi';

  @override
  String get unitWaterTitle => 'Su birimi';

  @override
  String get unitOptCm => 'Santimetre';

  @override
  String get unitOptFtIn => 'Fit ve inç';

  @override
  String get unitOptKg => 'Kilogram';

  @override
  String get unitOptLb => 'Libre';

  @override
  String get unitOptStLb => 'Stone ve libre';

  @override
  String get unitOptLiters => 'Litre';

  @override
  String get unitOptFlOz => 'Sıvı ons';

  @override
  String achieveGrowthImp(String amount) {
    return '$amount Büyüme';
  }

  @override
  String achieveGrowthImpDesc(String amount) {
    return 'Toplam $amount büyüme kaydet';
  }

  @override
  String get postureBenefitIn =>
      'Baş, omuzlar ve bel. Dik durmak gerçek boyunun yaklaşık 1 inçe kadar daha fazlasını gösterir.';

  @override
  String get notifPostureBodyIn =>
      'Sırtını dik tut, omuzlarını geri çek. Doğru duruş = yaklaşık 1 inç fark!';

  @override
  String get painPostureDescIn =>
      'Doğru duruş sana anında yaklaşık 1 inç katabilir. BeTaller\'ın günlük postür rutini bunu birkaç haftada yerleştirir.';

  @override
  String get routinePostureDescIn =>
      'Sırtını dik, omuzlarını geride tut. Her saat kontrol et. İyi duruş = yaklaşık 1 inç fark.';

  @override
  String get sciPostureCheckIn =>
      'Doğru duruş hizalaması, görünen boya anında yaklaşık 1 inç ekleyebilir ve omurga sıkışmasını önler';

  @override
  String get routineProteinDescLb =>
      'Yumurta, tavuk, balık, süt ürünleri. Günde vücut ağırlığının her lb\'si için en az 0,7 g protein.';

  @override
  String pwPersonalTitle(String height) {
    return '$height boya ulaşma planın hazır';
  }

  @override
  String get pwPersonalEstimate =>
      'Cevaplarına göre tahmini potansiyel, garanti değil';

  @override
  String pwPersonalReason(String reason) {
    return 'Sebebin: $reason';
  }

  @override
  String pwPersonalBedtime(String time) {
    return 'Saat $time yatışından önce uyku hatırlatması';
  }

  @override
  String get obParentUnknown => 'Bilmiyorum';

  @override
  String get obParentUnknownHint =>
      'Yerine ortalama yetişkin boyunu kullanacağız. Daha az kesin olur, istediğin zaman profilinden ekleyebilirsin.';

  @override
  String get obEthnicityWhy =>
      'Sadece bilmediğin ebeveyn boyunu tahmin etmek için kullanılır.';

  @override
  String get resultNoParentNote =>
      'Bir ebeveynin boyu olmadan tahmin edildi, bu yüzden daha az kesin. İstediğin zaman profilinden ekleyebilirsin.';

  @override
  String get resultNoParentsNote =>
      'Anne ve babanın boyu olmadan tahmin edildi, bu yüzden daha az kesin. İstediğin zaman profilinden ekleyebilirsin.';

  @override
  String get resultFootnoteEstimated =>
      'Büyüme eğrisi verilerine ve ortalama yetişkin boylarına dayalı bir tahmindir. Tıbbi tavsiye değildir.';

  @override
  String get obBudgetChip => 'ADİL FİYAT';

  @override
  String get obBudgetTitle =>
      'BeTaller, uzamak isteyen her gencin bütçesine göre ayarlandı';

  @override
  String get obBudgetDesc =>
      'Boyun, cebindeki paraya bağlı olmamalı. Bu yüzden fiyat her ülke için ayrı belirlendi.';

  @override
  String obBudgetWeek(String price) {
    return 'Burada 1 haftalık Pro: $price';
  }

  @override
  String get obBudgetLocalTitle => 'Ülkene göre fiyat';

  @override
  String get obBudgetLocalDesc =>
      'Dolardan çevrilmedi: yaşadığın yerin bütçesine göre ayarlandı.';

  @override
  String get obBudgetWeekTitle => 'Sadece bir haftayla başla';

  @override
  String get obBudgetWeekDesc =>
      'Başta büyük bir ödeme yok. Apple Kimliği ayarlarından istediğin zaman iptal et.';

  @override
  String get obBudgetAllTitle => 'Her şey tek planda';

  @override
  String get obBudgetAllDesc =>
      'Egzersizler, uyku, beslenme, duruş ve gelişim raporları.';

  @override
  String get obRateTitle =>
      'BeTaller gerçekten sana faydalı olmak için oluşturuldu';

  @override
  String get obRateDesc =>
      'Sana özel ilgimiz ve realitemiz hoşuna gittiyse bizi puanlarsan çok seviniriz.';

  @override
  String get obRateCta => 'BeTaller\'ı puanla';

  @override
  String get obRateLater => 'Belki sonra';

  @override
  String paywallStartTrial(String days) {
    return '$days günü bedava başlat';
  }

  @override
  String obBudgetTrial(String days) {
    return 'İstersen önce $days gün bedava dene.';
  }

  @override
  String get obNameTitle => 'Sana nasıl seslenelim?';

  @override
  String get obNameSubtitle =>
      'İsteğe bağlı. Planında ve hatırlatmalarında kullanılır.';

  @override
  String get obNameHint => 'Adın';

  @override
  String get nWb1Title => 'Dün atladın';

  @override
  String nWb1Body(String height) {
    return '$height planın hâlâ seni bekliyor. 10 dakika yeter.';
  }

  @override
  String get nWb2Title => 'Boyundan vazgeçtin mi?';

  @override
  String get nWb2Body => 'Planın daha işin bitmediğini söylüyor.';

  @override
  String nWb3Title(String gain) {
    return '$gain ne olacak?';
  }

  @override
  String get nWb3Body => 'Tahmininde alışkanlıklarına bağlı olan kısım bu.';

  @override
  String nWb5Title(String name) {
    return '$name, grafiğin düz gidiyor';
  }

  @override
  String get nWb5TitleNoName => 'Grafiğin düz gidiyor';

  @override
  String get nWb5Body => '5 gündür yeni ölçüm yok. Şu an boyun kaç?';

  @override
  String get nWb7Title => 'Bir hafta gitti';

  @override
  String get nWb7Body => 'Arkadaşların bu hafta uzamayı bırakmadı. Ya sen?';

  @override
  String get nWb10Title => 'Tahminin değişmiş olabilir';

  @override
  String get nWb10Body => 'Bir kez ölç, yeni sayıyı gör.';

  @override
  String nWb14Title(String height) {
    return 'Boyun hâlâ $height mi?';
  }

  @override
  String get nWb14Body => 'Son ölçümünden beri iki hafta geçti. Ölç de gör.';

  @override
  String get nWb21Title => 'Planını hâlâ istiyor musun?';

  @override
  String get nWb21Body =>
      'Kayıtlı duruyor. Tek dokunuşla kaldığın yerden devam.';

  @override
  String nWb30Title(String name) {
    return 'Son mesaj, $name';
  }

  @override
  String get nWb30TitleNoName => 'Son mesaj';

  @override
  String get nWb30Body => 'Verilerin hâlâ kayıtlı. Hazır olunca dön.';

  @override
  String nTrainHookTitle(int minutes) {
    return 'Bugünün planıyla arandaki tek şey $minutes dakika';
  }

  @override
  String get nWaterHookTitle => 'Suyunu içtin mi?';

  @override
  String nWaterHookBody(String liters) {
    return 'Bugün $liters. Şimdi bir bardak.';
  }

  @override
  String nProteinHookTitle(int grams) {
    return 'Bugün $grams g protein. Başladın mı?';
  }

  @override
  String nSleepHookTitle(String name) {
    return 'Telefonu bırak, $name';
  }

  @override
  String get nSleepHookTitleNoName => 'Telefonu bırak';

  @override
  String get nMeasureHookTitle => 'Bu hafta uzadın mı?';

  @override
  String get nMeasureHookBody => 'Sabah ölç, gör.';

  @override
  String nStreakHookTitle(int streak) {
    return '$streak günlük serin bu gece bitiyor';
  }

  @override
  String get nStreakHookBody => 'Tek rutin kurtarır.';

  @override
  String get nPostureHookTitle => 'Sırtın dik mi, hemen bak';

  @override
  String get nPostureHookBody => 'Omuzlar geride, çene düz.';

  @override
  String hkReturn(int days) {
    return '$days gündür yoktun. Bakalım neler değişmiş.';
  }

  @override
  String hkHabits(String gain) {
    return 'Tahmininin $gain kadarı alışkanlıklarına bağlı';
  }

  @override
  String hkStreakDay(int day) {
    return '$day. gün. Serini bozmak artık daha zor.';
  }

  @override
  String get hkPredictionUpdated => 'Tahminin güncellendi. Görmek için dokun.';

  @override
  String get hkMeasureDue => 'Grafiğin bu haftanın ölçümünü bekliyor';

  @override
  String get hkLeaveTitle => 'Planın hazır. Açmadan mı çıkacaksın?';

  @override
  String get hkLeaveOpen => 'Planımı göster';

  @override
  String get rsLockedSubtitle =>
      'Ne kadar uzayabileceğini hesapladık. Sayın aşağıda kilitli.';

  @override
  String get rsUnlock => 'Sonucumu aç';

  @override
  String get rsPaywallHeadline => 'Sayın çıktı. Açalım mı?';

  @override
  String get rsLockedChart => 'Nereye gittiğini gör';

  @override
  String get rsLineHeight => 'Yetişkin boyun';

  @override
  String get rsLineGrowth => 'Kalan uzama payın';

  @override
  String get rsLineRank => 'Yaşıtların arasında yerin';

  @override
  String get rsProgressTitle => 'Setlerin ve ilerlemen';

  @override
  String get rsStageStart => 'Başlangıç';

  @override
  String get rsStageNow => 'Güçleniyorsun';

  @override
  String get rsStagePeak => 'Tam güç';

  @override
  String get rsLevelLine => 'Setler, ilerleme ve güçlenme';

  @override
  String get pwBuyWeekly => 'Haftalık planı başlat';

  @override
  String get pwBuyMonthly => 'Aylık planı başlat';

  @override
  String get pwBuyLifetime => 'Ömür boyu satın al';

  @override
  String get obGenderSub =>
      'Büyüme eğrisi erkeklerde ve kadınlarda farklı ilerler.';

  @override
  String get obBirthSub =>
      'Ay ve yıl yeterli. Büyüme döneminin neresinde olduğunu buradan anlıyoruz.';

  @override
  String obAgeLine(int age) {
    return '$age yaşındasın';
  }

  @override
  String get obAgeReplyGrowing =>
      'Büyüme çağındasın, gerçekten birlikte boyunu uzatacağımız dönemler bunlar!';

  @override
  String get obAgeReplyLate =>
      'Bu yaşlarda büyüme yavaşlar ama herkeste aynı anda bitmez. Seninkini birazdan hesaplayacağız.';

  @override
  String get obAgeReplyAdult =>
      'Bu yaşta kemikler pek uzamaz. Planın duruşa ağırlık verir; kambur dururken kaybettiğin santimler oradan geri gelir.';

  @override
  String get obHwSub => 'Potansiyel hesabı bugünkü boyundan başlar.';

  @override
  String get obFootSub =>
      'Ayak, boydan önce büyür. Numaran büyümenin neresinde olduğuna dair bir ipucu verir.';

  @override
  String obFootLength(String length) {
    return 'Yaklaşık $length';
  }

  @override
  String get obWorkoutSub =>
      'Protein ve kalori hedefini buna göre ayarlıyoruz.';

  @override
  String obNameNotif(String name) {
    return '$name, bugünkü planın hazır';
  }

  @override
  String get obNameNotifAnon => 'Bugünkü planın hazır';

  @override
  String get obNameNotifBody => 'Birkaç hareket, 15 dakika civarı.';

  @override
  String get obNamePreviewLabel => 'Hatırlatmaların böyle görünecek';

  @override
  String get obReplyTriedStopped =>
      'O zaman BeTaller\'ı bırakmayacağını garanti edebiliriz!';

  @override
  String get obReplyTriedStill =>
      'O zaman farkı çabuk görürsün. BeTaller\'da sayının yanında her gün işaretleyeceğin bir plan da var.';

  @override
  String get obReplyTriedFirst =>
      'Öyleyse gerçekten hoş geldin! Boy uzatma yolculuğunda en doğru tercihlerden birini yaptın.';

  @override
  String get obReplyWhyConfidence =>
      'Dik duran biri hem daha uzun hem daha rahat görünür. Planının ilk işi duruşun.';

  @override
  String get obReplyWhyImpression =>
      'İlk izlenimin büyük kısmı duruştan gelir. Ona ilk haftadan başlıyoruz.';

  @override
  String get obReplyWhySports =>
      'Esneme ve asılma sahada da işine yarar. Planında ikisi de var.';

  @override
  String get obReplyWhyClothes =>
      'Dik bir sırtta aynı kıyafet bile farklı durur. Önce onu düzeltiyoruz.';

  @override
  String get obReplyWhyPhotos =>
      'Fotoğrafta boyu en çok duruş değiştirir. Uygulamada önce ve sonra fotoğraflarını da karşılaştırabilirsin.';

  @override
  String get obReplyWhyPotential =>
      'Tamam. Birkaç soru sonra potansiyelini hesaplıyoruz.';

  @override
  String get obReplyWorkoutLow =>
      'Sorun değil. Planın kısa seanslarla başlar, çoğu 15 dakika civarı.';

  @override
  String get obReplyWorkoutMid =>
      'Güzel tempo. Bu düzenle planı rahat götürürsün.';

  @override
  String get obReplyWorkoutHigh =>
      'Çok aktifsin. Protein hedefini buna göre yükseltiyoruz.';

  @override
  String get obReplyFirstWardrobe =>
      'Yeni pantolon boyunu şimdiden düşünmeye başlayabilirsin.';

  @override
  String get obReplyFirstMuscle =>
      'Planındaki hareketler buna da zemin hazırlar.';

  @override
  String get obReplyFirstPhotos =>
      'İlk gün bir fotoğraf çek. İleride yan yana koymak hoşuna gidecek.';

  @override
  String get obReplyFirstTeam =>
      'Seçmelere kadar düzenli gidebilmen için hatırlatmaları sana göre kuracağız.';

  @override
  String get obReplyFirstFeelGood => 'En sağlam sebep bu.';

  @override
  String get obDayTitle => 'İşte BeTaller\'la bir günün';

  @override
  String get obDayBody =>
      'Şimdiye kadar verdiğin cevaplardan kurduk. Yaptıkça işaretleyeceksin.';

  @override
  String obDayProtein(int grams) {
    return '$grams g protein';
  }

  @override
  String get obDayProteinSub => '1. öğünün hazır';

  @override
  String obDaySleep(String time) {
    return '$time uyku bildirimin';
  }

  @override
  String get obDaySleepSub => 'Serüvenine devam etmen için gereken bildirim';

  @override
  String get obParentsSub =>
      'Boyunun büyük kısmı anne babandan gelir. Hesabın temeli bu iki sayı.';

  @override
  String get obSleepSub => 'Büyüme hormonunun çoğu derin uykuda salgılanır.';

  @override
  String obDreamDelta(String delta) {
    return 'Bugünkü boyundan $delta fazla';
  }

  @override
  String get obEthnicitySubAll =>
      'Ortalama yetişkin boyu kökene göre birkaç santim değişir.';

  @override
  String obEthReplyHigh(String avg) {
    return 'Bu kökende yetişkin ortalaması $avg, dünya ortalamasının üstünde. Potansiyelin çok yüksek!';
  }

  @override
  String obEthReplyMid(String avg) {
    return 'Bu kökende yetişkin ortalaması $avg civarı. Potansiyelin yüksek, doğru alışkanlıklarla ortalamayı geçebilirsin.';
  }

  @override
  String obEthReplyRising(String avg) {
    return 'Bu kökende yetişkin ortalaması $avg civarı ve son kuşaklarda hızla yükseliyor. Potansiyelin sandığından yüksek olabilir.';
  }

  @override
  String get obEthReplyNoAnswer =>
      'Sorun değil. Hesabı anne baban ve kendi ölçülerin üzerinden yapıyoruz.';

  @override
  String obEthAbove(String avg, String you) {
    return 'Bu kökende yetişkin ortalaması $avg. Sen şimdiden $you boyundasın, ortalamanın üstündesin!';
  }

  @override
  String obEthNear(String avg, String you) {
    return 'Bu kökende yetişkin ortalaması $avg. Sen $you ile tam ortalamadasın; hedef üstüne çıkmak.';
  }

  @override
  String obEthBelowYoung(String avg, String you) {
    return 'Bu kökende yetişkin ortalaması $avg. Sen $you boyundasın ve hâlâ büyüme çağındasın; ortalamayı geçmek için önünde zaman var.';
  }

  @override
  String obEthBelowAdult(String avg, String you) {
    return 'Bu kökende yetişkin ortalaması $avg. Sen $you boyundasın; aradaki farkın bir kısmını duruşla kapatabiliriz.';
  }

  @override
  String get obMealsUnknown => 'Saatleri hakkında tam emin değilim';

  @override
  String get obMealsUnknownReply =>
      'Sorun yok, sana özel saatlik planını oluşturduk.';

  @override
  String get obUnknownPlanned =>
      'Sorun yok, bunu senin için planlıyoruz. İstediğin zaman değiştirebilirsin.';

  @override
  String get obReplyWeCalc => 'Merak etme, bunu zaten senin için hesaplıyoruz.';

  @override
  String get obGoalDaysTitle =>
      'Gerçekten kaç gün içinde uzamış olmayı dilersin?';

  @override
  String get obGoalDaysSub => 'Hedefine bir süre koyalım.';

  @override
  String obGoalDaysN(int n) {
    return '$n gün';
  }

  @override
  String get obGoalYear => '1 yıl içinde';

  @override
  String get obGoalOpen => 'Uzayabildiğim kadar';

  @override
  String get obReplyGoal90 =>
      '90 gün, duruşun ve alışkanlıkların oturması için iyi bir süre. İlk farkı duruşunda görürsün.';

  @override
  String get obReplyGoal120 =>
      '120 günde alışkanlıklar yerine oturur. Ölçümlerini bu süre boyunca birlikte takip edeceğiz.';

  @override
  String get obReplyGoal180 =>
      'Altı ay, büyümeyi ölçümde görmek için gerçekçi bir süre.';

  @override
  String get obReplyGoal365 =>
      'Bir yıl en sağlam plan. Büyüme sabır ister, biz her gün yanındayız.';

  @override
  String get obReplyGoalOpen =>
      'En doğrusu bu. Vücudun izin verdiği kadar, biz de her gün yanındayız.';

  @override
  String get tv4TrackTitle => 'Su ve uyku, tek dokunuşla';

  @override
  String get tv4TrackDesc =>
      'Günlük hedefin yaşına ve kilona göre belirlenir. İçtikçe ve uyudukça işaretle.';

  @override
  String get tv4PhotosTitle => 'Önce ve sonra fotoğrafları';

  @override
  String get tv4PhotosDesc => 'Aynı pozda çek, haftalar sonra yan yana koy.';

  @override
  String get tv4PostureTitle => 'Kamerayla duruş kontrolü';

  @override
  String get tv4PostureDesc =>
      'Duruşuna puan verir, neyi düzelteceğini söyler.';

  @override
  String get tv4ReportTitle => 'Haftalık raporun';

  @override
  String get tv4ReportDesc =>
      'Antrenman, uyku ve beslenme her hafta tek sayfada.';

  @override
  String get tv4BreakdownTitle => 'Skorunu ne yükseltir';

  @override
  String get tv4BreakdownDesc =>
      'Her etkenin payını ve bir sonraki adımını gösterir.';

  @override
  String get reminderProTitle => 'Hatırlatıcılar Pro ile gelir';

  @override
  String get reminderProDesc =>
      'Antrenman, öğün ve uyku saatinde haber veririz.';

  @override
  String get nFw1Title => 'İkinci gün, yeni hareketler';

  @override
  String get nFw1Body =>
      'Bugünün antrenmanı dünkünden farklı. Birkaç dakikanı ayır.';

  @override
  String get nFw2Title => 'İlk seri madalyan yakın';

  @override
  String get nFw2Body =>
      'Üç günü art arda tamamla, 3 günlük seri madalyan açılsın.';

  @override
  String get nFw3Title => 'Ölçüm günü';

  @override
  String get nFw3Body =>
      'Boyunu ölç ve kaydet. Grafiğine bugün yeni bir nokta ekliyoruz.';

  @override
  String get nFw4Title => 'Duruşuna bakalım';

  @override
  String get nFw4Body =>
      'Kamerayla duruş kontrolü bir dakika sürer. Puanını gör.';

  @override
  String get nFw5Title => 'İlk fotoğrafını çek';

  @override
  String get nFw5Body =>
      'Bugün bir fotoğraf çek. Haftalar sonra yan yana koyacaksın.';

  @override
  String get nFw6Title => 'Yarın ilk haftan doluyor';

  @override
  String get nFw6Body => 'Bugünü tamamla, haftalık raporun yarın hazır.';

  @override
  String get nFw7Title => 'İlk haftan tamam';

  @override
  String get nFw7Body => 'Haftalık raporun hazır. Boyunu da bir kez daha ölç.';

  @override
  String nPmFirstTitle(String name) {
    return '$name, ilk öğün saatin.';
  }

  @override
  String get nPmFirstTitleNoName => 'İlk öğün saatin.';

  @override
  String get nPmFirstBody =>
      'Özel öğünün hazır; istemiyorsan da makroların ve alacakların hazır. İlk öğünü kesinlikle atlama.';

  @override
  String nPmMealTitle(String name, int n) {
    return '$name, $n. öğün saatin geldi.';
  }

  @override
  String nPmMealTitleNoName(int n) {
    return '$n. öğün saatin geldi.';
  }

  @override
  String nPmMealBody(int protein, int calcium) {
    return '$protein g protein ve $calcium mg kalsiyum. Bu öğünü kesinlikle atlama.';
  }

  @override
  String get nPmWaterTitle => 'Yeterince su içiyor musun?';

  @override
  String nPmWaterBody(String name, String liters) {
    return '$name, gün içinde su içmeyi unutma. Günlük hedefin $liters.';
  }

  @override
  String nPmWaterBodyNoName(String liters) {
    return 'Gün içinde su içmeyi unutma. Günlük hedefin $liters.';
  }

  @override
  String get nPmTrainTitle => '30 dk içinde antrenman saatin yaklaşıyor!';

  @override
  String nPmTrainBody(int count, int minutes) {
    return 'Özel programın seni bekliyor. Bugün $count egzersiz, ortalama $minutes dakika.';
  }

  @override
  String get nPmHabitTitle => 'Gün içinde ufak ip atlayıp esneyebilirsin';

  @override
  String nPmHabitBody(String name) {
    return '$name, bu küçük alışkanlıkları unutma.';
  }

  @override
  String get nPmHabitBodyNoName => 'Bu küçük alışkanlıkları unutma.';

  @override
  String nPmSleepTitle(String name) {
    return '$name, yatma saatin yaklaşıyor.';
  }

  @override
  String get nPmSleepTitleNoName => 'Yatma saatin yaklaşıyor.';

  @override
  String get pwMoreFeatures => 'Ve daha nice özellik.';

  @override
  String get libTitle => 'Hareket kütüphanesi';

  @override
  String libCount(int count) {
    return '$count hareket';
  }

  @override
  String get libJump => 'Zıplama';

  @override
  String get libHang => 'Asılma';

  @override
  String get libStretch => 'Esneme';

  @override
  String get libStrength => 'Güç';

  @override
  String get libPosture => 'Duruş';

  @override
  String get libWeights => 'Ağırlık';

  @override
  String get libWeightsNote =>
      'Bunlar için dambıl ya da direnç bandı gerekir. Her tekrarı düzgün formla bitirebildiğin bir ağırlık seç.';

  @override
  String get plFoodTurkey => 'Hindi göğsü';

  @override
  String get plFoodCod => 'Mezgit';

  @override
  String get plFoodBeans => 'Barbunya';

  @override
  String get plFoodQuinoa => 'Kinoa';

  @override
  String get plFoodSweetPotato => 'Tatlı patates';

  @override
  String get plFoodApple => 'Elma';

  @override
  String get plFoodBerries => 'Çilek';

  @override
  String get plFoodMozzarella => 'Mozzarella';

  @override
  String get plFoodHummus => 'Humus';

  @override
  String get plFoodGreenBeans => 'Taze fasulye';

  @override
  String get mgTitle => 'Ölçüm zamanı';

  @override
  String mgBody(int days) {
    return 'Son ölçümünün üzerinden $days gün geçti. Devam etmeden önce boyunu ölç.';
  }

  @override
  String get mgTip1 => 'Ayakkabısız, topukların duvara değsin.';

  @override
  String get mgTip2 => 'Karşıya bak, başının üstüne düz bir kitap koy.';

  @override
  String get mgTip3 => 'Sabah ölç. Boy gün içinde biraz kısalır.';

  @override
  String get mgLater => 'Bugün ölçemiyorum';

  @override
  String get paTitle => 'Plan cevapların';

  @override
  String get paSubtitle =>
      'Planın ve hatırlatmaların bunlara göre kurulur. Birini değiştirdiğinde güncellenir.';

  @override
  String get paRowSubtitle => 'Antrenman sıklığı, hedef süre ve saatler';

  @override
  String get paWorkout => 'Haftalık antrenman';

  @override
  String get paGoal => 'Hedef süre';

  @override
  String get paBedtime => 'Yatma saati';

  @override
  String get paWorkoutTime => 'Antrenman saati';

  @override
  String get restoreDone => 'Satın alımın geri yüklendi.';

  @override
  String get planPlaceTitle => 'Nerede çalışıyorsun';

  @override
  String get planPlaceHome => 'Evde, yalnız vücut ağırlığı';

  @override
  String get planPlaceGym => 'Salonda ya da dambılla';
}
