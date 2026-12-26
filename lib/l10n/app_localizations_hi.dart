// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get navHome => 'होम';

  @override
  String get navAnalysis => 'विश्लेषण';

  @override
  String get navRoutines => 'मेरा प्लान';

  @override
  String get disciplineTitle => 'अनुशासन';

  @override
  String get disciplineProgramTitle => 'अनुशासन प्रोग्राम';

  @override
  String disciplineJourneyDay(int done, int total) {
    return '$done/$total दिन';
  }

  @override
  String get disciplineCompleteDay => 'दिन पूरा करो';

  @override
  String disciplineDayN(int n) {
    return 'दिन $n';
  }

  @override
  String get disciplineLevels => 'लेवल';

  @override
  String get disciplineLevelDone => 'पूरा';

  @override
  String get disciplineLocked => 'लॉक है';

  @override
  String get disciplineTodayIs => 'आज';

  @override
  String get disciplineToday => 'आज';

  @override
  String get disciplineTodayPlan => 'आज का प्लान';

  @override
  String get disciplineWeek => 'इस हफ़्ते';

  @override
  String get disciplineMonth => 'इस महीने';

  @override
  String get disciplineLevel => 'अनुशासन स्तर';

  @override
  String disciplineStreakDays(int days) {
    return '$days दिन की स्ट्रीक';
  }

  @override
  String disciplineToNext(int days) {
    return 'अगले स्तर तक $days दिन';
  }

  @override
  String get disciplineMaxTier => 'सबसे ऊपर का स्तर मिल गया';

  @override
  String get disciplineTierSpark => 'स्पार्क';

  @override
  String get disciplineTierSteady => 'स्थिर';

  @override
  String get disciplineTierSharp => 'शार्प';

  @override
  String get disciplineTierSolid => 'मज़बूत';

  @override
  String get disciplineTierRelentless => 'ज़बरदस्त';

  @override
  String get disciplineTierUnbroken => 'अटूट';

  @override
  String get disciplineTierLegend => 'लीजेंड';

  @override
  String get goalPerfectDays => 'जितने दिन तुमने प्लान पूरा किया';

  @override
  String get goalWorkouts => 'वर्कआउट सेशन';

  @override
  String get goalMeasurement => 'लंबाई का माप';

  @override
  String get goalPhoto => 'प्रोग्रेस फ़ोटो';

  @override
  String get goalPostureCheck => 'पोस्चर जांच';

  @override
  String get disciplineAllDone => 'आज का पूरा';

  @override
  String disciplineDayProgress(int done, int total) {
    return '$done/$total पूरे';
  }

  @override
  String get navProgress => 'प्रगति';

  @override
  String get trackingSection => 'नज़र रखने के तुम्हारे टूल';

  @override
  String get photosBenefit =>
      'पहले और बाद की फ़ोटो, साथ-साथ। बदलाव पढ़ो नहीं, देखो।';

  @override
  String get postureBenefit =>
      'सिर, कंधे और कमर। सीधे खड़े होने से तुम्हारी असली लंबाई 2-3 cm तक ज़्यादा दिखती है।';

  @override
  String get reportBenefit =>
      'अपने हफ़्ते का हर दिन का स्कोर देखो और जानो कहाँ चूक हुई।';

  @override
  String get photosCta => 'फ़ोटो जोड़ो';

  @override
  String get postureCta => 'जांचो';

  @override
  String get reportCta => 'रिपोर्ट खोलो';

  @override
  String get toolStateReady => 'तैयार';

  @override
  String get photosSummaryEmpty => 'अपनी पहली फ़ोटो जोड़ो';

  @override
  String photosSummaryCount(int count) {
    return '$count फ़ोटो';
  }

  @override
  String get postureSummaryEmpty => 'अभी कोई जांच नहीं';

  @override
  String postureSummaryScore(int score) {
    return '$score/100 पोस्चर';
  }

  @override
  String get navProfile => 'प्रोफ़ाइल';

  @override
  String greeting(String name) {
    return 'नमस्ते, $name';
  }

  @override
  String get currentHeight => 'अभी की लंबाई';

  @override
  String get target => 'लक्ष्य';

  @override
  String completed(String pct) {
    return '$pct% पूरा';
  }

  @override
  String remaining(String cm, String unit) {
    return '+$cm $unit बाकी';
  }

  @override
  String get updateAnalysis => 'विश्लेषण अपडेट करो';

  @override
  String get analysisSubtitle => 'पिछली लंबाइयों और आदतों से अनुमान पाओ';

  @override
  String get dailyRoutines => 'रोज़ के रूटीन';

  @override
  String get allRoutinesDone => 'सभी रूटीन पूरे!';

  @override
  String get water => 'पानी';

  @override
  String get sleep => 'नींद';

  @override
  String get growthSummary => 'बढ़त की झलक';

  @override
  String get total => 'कुल';

  @override
  String get last => 'आख़िरी';

  @override
  String get measurement => 'माप';

  @override
  String get dailyTip => 'आज की सलाह';

  @override
  String get waterTracking => 'पानी का रिकॉर्ड';

  @override
  String get waterGoalReached => 'आज का लक्ष्य पूरा';

  @override
  String waterRemaining(String amount) {
    return '$amount बाकी';
  }

  @override
  String get undo => 'वापस लो';

  @override
  String waterToday(String amount) {
    return 'आज: $amount L';
  }

  @override
  String get sleepTracking => 'नींद का रिकॉर्ड';

  @override
  String sleepTarget(String hours) {
    return 'लक्ष्य: $hours घंटे';
  }

  @override
  String get hours => 'घंटे';

  @override
  String get save => 'सेव करो';

  @override
  String get cancel => 'रद्द करो';

  @override
  String get analysis => 'विश्लेषण';

  @override
  String get betallerScore => 'BeTaller स्कोर';

  @override
  String get genetic => 'जेनेटिक्स';

  @override
  String get growth => 'बढ़त';

  @override
  String get nutrition => 'पोषण';

  @override
  String get sleepLabel => 'नींद';

  @override
  String get discipline => 'अनुशासन';

  @override
  String get improveScore => 'अपना स्कोर बढ़ाओ';

  @override
  String gradeProgress(String current, String next) {
    return '$current → $next';
  }

  @override
  String get nutritionCritical => 'पोषण बहुत कम!';

  @override
  String get nutritionStrengthen => 'पोषण सुधारो';

  @override
  String get sleepRecordAdd => 'नींद दर्ज करो';

  @override
  String get sleepPoor => 'नींद बिगड़ी हुई है';

  @override
  String get sleepImprove => 'नींद सुधारो';

  @override
  String get startToday => 'आज से शुरू करो!';

  @override
  String routinesRemaining(int count) {
    return '$count रूटीन बाकी';
  }

  @override
  String get keepStreak => 'स्ट्रीक मत तोड़ो';

  @override
  String get addFirstMeasurement => 'पहला माप जोड़ो';

  @override
  String get addMeasurement => 'माप जोड़ो';

  @override
  String waterHalfNotReached(String amount) {
    return 'आज अभी आधा पानी भी नहीं पिया। ${amount}L और पियो।';
  }

  @override
  String waterAlmostDone(String amount) {
    return 'पानी के लक्ष्य तक ${amount}L बाकी। बस थोड़ा और!';
  }

  @override
  String bmiLow(String bmi) {
    return 'तुम्हारा BMI $bmi है, थोड़ा कम। प्रोटीन और कैलोरी बढ़ाओ।';
  }

  @override
  String get bodyFactsTitle => 'तुम्हारा शरीर';

  @override
  String get dailyNeedsTitle => 'तुम्हारे रोज़ के लक्ष्य';

  @override
  String bmiHigh(String bmi) {
    return 'तुम्हारा BMI $bmi है, थोड़ा ज़्यादा। सेहतमंद खाने पर ध्यान दो।';
  }

  @override
  String get nutritionDefault =>
      'पानी का लक्ष्य पूरा करो और संतुलित खाना खाते रहो।';

  @override
  String sleepNoRecord(String hours) {
    return 'आज नींद दर्ज नहीं है। $hours घंटे का लक्ष्य रखो और दर्ज करो।';
  }

  @override
  String sleepInsufficient(String current, String missing) {
    return 'तुम आज $current घंटे सोए, $missing घंटे कम। जल्दी सोओ!';
  }

  @override
  String sleepAlmost(String hours) {
    return 'बस थोड़ा और। $hours घंटे की नींद में ग्रोथ हार्मोन सबसे ज़्यादा बनता है।';
  }

  @override
  String get sleepGood => 'नींद बढ़िया चल रही है! ऐसे ही चलते रहो।';

  @override
  String noRoutinesDone(int total) {
    return 'आज कोई रूटीन पूरा नहीं हुआ। $total में से एक से शुरू करो!';
  }

  @override
  String routinesPartial(int done, int total, int left) {
    return 'आज $done/$total रूटीन पूरे। $left और बाकी!';
  }

  @override
  String streakBuilding(int needed) {
    return 'आज बढ़िया काम! स्ट्रीक शुरू होने में $needed दिन और।';
  }

  @override
  String streakContinue(int days) {
    return '$days दिन की स्ट्रीक! चलते रहो, स्कोर बढ़ता जाएगा।';
  }

  @override
  String get noMeasurements =>
      'अभी लंबाई का कोई माप नहीं। सटीक अनुमान के लिए पहला माप जोड़ो।';

  @override
  String fewMeasurements(int count) {
    return 'बढ़ने की रफ़्तार जानने के लिए $count माप और जोड़ो।';
  }

  @override
  String goodMeasurements(int count) {
    return 'तुम्हारे पास $count माप हैं। 5 होने पर अनुमान काफ़ी सटीक हो जाएगा।';
  }

  @override
  String get keepMeasuring =>
      'माप जोड़ते रहो। हर नया माप अनुमान को बेहतर बनाता है।';

  @override
  String get heightPrediction => 'लंबाई का अनुमान';

  @override
  String get predictedHeightAt21 => '21 की उम्र में अनुमानित लंबाई';

  @override
  String get predictionMethod =>
      'माता-पिता की लंबाई, बढ़ने की रफ़्तार, BMI और उम्र मिलाकर निकाला गया।';

  @override
  String get growthStatus => 'बढ़त की स्थिति';

  @override
  String get growthRemaining => 'अभी बाकी है';

  @override
  String get growthBreakdown => 'ये सेंटीमीटर कहाँ से आते हैं';

  @override
  String get geneticGainLabel => 'जेनेटिक बढ़त';

  @override
  String get lifestyleLabel => 'आदतें';

  @override
  String get geneticCeilingLabel => 'सबसे ज़्यादा';

  @override
  String get reachableTargetHeight => 'जहाँ तक तुम पहुँच सकते हो';

  @override
  String get geneticCeilingProgress => 'जेनेटिक सीमा की ओर प्रगति';

  @override
  String get completionLabel => 'पूरा हुआ';

  @override
  String get growthVelocity => 'बढ़ने की रफ़्तार';

  @override
  String get noData => 'डेटा नहीं';

  @override
  String growthRate(String rating) {
    return 'बढ़ने की रफ़्तार: $rating';
  }

  @override
  String get bmi => 'BMI';

  @override
  String get calories => 'कैलोरी';

  @override
  String get kcalDay => 'kcal/दिन';

  @override
  String get daily => 'रोज़';

  @override
  String get protein => 'प्रोटीन';

  @override
  String get minimum => 'कम से कम';

  @override
  String get age => 'उम्र';

  @override
  String get male => 'पुरुष';

  @override
  String get female => 'महिला';

  @override
  String get yearlyPrediction => 'साल का अनुमान';

  @override
  String ageYear(int age) {
    return '$age साल';
  }

  @override
  String get progressTitle => 'प्रगति';

  @override
  String get totalGrowth => 'कुल';

  @override
  String get lastDiff => 'पिछला फ़र्क़';

  @override
  String get measurementCount => 'माप';

  @override
  String get heightChart => 'लंबाई का चार्ट';

  @override
  String get chartMinData => 'चार्ट के लिए कम से कम 2 माप चाहिए';

  @override
  String get chartInstruction => 'अपना चार्ट देखने के लिए माप जोड़ो!';

  @override
  String get addMeasurementButton => 'नया माप जोड़ो';

  @override
  String get measurementHistory => 'पिछले माप';

  @override
  String get deleteTitle => 'माप हटाओ';

  @override
  String get deleteMessage => 'क्या यह माप सच में हटाना है?';

  @override
  String get dismiss => 'रद्द करो';

  @override
  String get delete => 'हटाओ';

  @override
  String get newMeasurement => 'लंबाई का नया माप';

  @override
  String get routines => 'रूटीन';

  @override
  String streakDays(int days) {
    return '$days दिन';
  }

  @override
  String get progressStatus => 'प्रगति';

  @override
  String get completedLabel => 'पूरा हुआ!';

  @override
  String get all => 'सभी';

  @override
  String get exercise => 'एक्सरसाइज़';

  @override
  String get posture => 'पोस्चर';

  @override
  String bestStreak(int days) {
    return 'सबसे ज़्यादा: $days दिन';
  }

  @override
  String get editProfile => 'प्रोफ़ाइल बदलो';

  @override
  String get editProfileSubtitle => 'लंबाई, वज़न और उम्र अपडेट करो';

  @override
  String get name => 'नाम';

  @override
  String birthDate(String date) {
    return 'जन्म: $date';
  }

  @override
  String get heightCm => 'लंबाई (cm)';

  @override
  String get weightKg => 'वज़न (kg)';

  @override
  String get fatherHeight => 'पिता की लंबाई (cm)';

  @override
  String get motherHeight => 'माँ की लंबाई (cm)';

  @override
  String get notifications => 'सूचनाएँ';

  @override
  String get reminderNextLabel => 'अगला रिमाइंडर';

  @override
  String get reminderManageHint => 'अपने रिमाइंडर मैनेज करो';

  @override
  String get reminderOffCta => 'सूचनाएँ चालू करो';

  @override
  String get stateOn => 'चालू';

  @override
  String get stateOff => 'बंद';

  @override
  String get reminderMasterTitle => 'सूचनाएँ';

  @override
  String reminderActiveCount(int count) {
    return '$count रिमाइंडर चालू';
  }

  @override
  String get reminderBuiltIn => 'तैयार रिमाइंडर';

  @override
  String get reminderYourOwn => 'तुम्हारे अपने रिमाइंडर';

  @override
  String get reminderAdd => 'रिमाइंडर जोड़ो';

  @override
  String get reminderDays => 'दिन';

  @override
  String get reminderEveryDay => 'हर दिन';

  @override
  String get reminderLabelHint => 'तुम्हें क्या याद दिलाएँ?';

  @override
  String get reminderEmptyHint =>
      'अपना रिमाइंडर जोड़ो: वर्कआउट, विटामिन, स्ट्रेचिंग, जो भी चाहिए।';

  @override
  String get reminderCustom => 'रिमाइंडर';

  @override
  String get reminderCustomBody => 'तुम्हारा तय किया समय हो गया है।';

  @override
  String get reminderExercise => 'एक्सरसाइज़';

  @override
  String get reminderNutrition => 'पोषण';

  @override
  String get reminderWater => 'पानी';

  @override
  String get reminderPosture => 'पोस्चर';

  @override
  String get reminderRoutine => 'रोज़ का रूटीन';

  @override
  String get reminderSleep => 'नींद';

  @override
  String get reminderMeasurement => 'लंबाई का माप';

  @override
  String get notificationsOn => 'रिमाइंडर चालू';

  @override
  String get notificationsOff => 'रिमाइंडर बंद';

  @override
  String get premium => 'Premium लो';

  @override
  String get premiumSubtitle => 'सभी फ़ीचर अनलॉक करो';

  @override
  String get rateUs => 'हमें रेट करो';

  @override
  String get rateSubtitle => 'ऐप पसंद आया? हमें 5 स्टार दो!';

  @override
  String get share => 'ऐप शेयर करो';

  @override
  String get shareSubtitle => 'दोस्तों को BeTaller के बारे में बताओ';

  @override
  String get shareText =>
      'मैंने BeTaller से जाना कि मैं कितना लंबा हो सकता हूँ! तुम भी आज़माओ: https://apps.apple.com/app/id6761445065';

  @override
  String get feedback => 'फ़ीडबैक दो';

  @override
  String get feedbackSubtitle => 'हमसे संपर्क करो';

  @override
  String get resetData => 'सारा डेटा रीसेट करो';

  @override
  String get resetSubtitle => 'सारा डेटा हट जाएगा';

  @override
  String get resetTitle => 'डेटा रीसेट करो';

  @override
  String get resetMessage =>
      'सारा डेटा हट जाएगा और तुम शुरुआती सवालों पर लौट जाओगे। यह वापस नहीं आएगा!';

  @override
  String get reset => 'रीसेट';

  @override
  String get premiumSoon => 'Premium जल्द आ रहा है!';

  @override
  String get brandingSubtitle => 'जानो कि तुम कितने लंबे हो सकते हो';

  @override
  String get statistics => 'आँकड़े';

  @override
  String get profileGroupSupport => 'मदद';

  @override
  String get profileGroupAccount => 'अकाउंट';

  @override
  String get profileGroupApp => 'ऐप';

  @override
  String get profileGroupDanger => 'सावधानी से';

  @override
  String profileMemberSince(String date) {
    return '$date से';
  }

  @override
  String get profileYourJourney => 'तुम्हारा सफ़र';

  @override
  String get profileTotalGrowth => 'कुल';

  @override
  String get currentStreak => 'अभी की स्ट्रीक';

  @override
  String get bestStreakLabel => 'सबसे लंबी स्ट्रीक';

  @override
  String get achievementLabel => 'उपलब्धि';

  @override
  String get achievements => 'उपलब्धियाँ';

  @override
  String get achievementUnlockedTitle => '🏆 नई उपलब्धि मिली!';

  @override
  String get reminderTapHint => 'समय और दिन बदलने के लिए किसी एक पर टैप करो';

  @override
  String get earned => 'मिल गया!';

  @override
  String get notEarned => 'अभी नहीं मिला';

  @override
  String get ok => 'ठीक है';

  @override
  String get language => 'भाषा';

  @override
  String get languageSubtitle => 'ऐप की भाषा बदलो';

  @override
  String get onboardingTitle => 'BeTaller';

  @override
  String get onboardingSubtitle => 'जानो कि तुम कितने लंबे हो सकते हो';

  @override
  String get onboardingMeetYou => 'चलो, तुम्हें जानते हैं';

  @override
  String get onboardingInfoNeeded => 'विश्लेषण के लिए कुछ जानकारी चाहिए।';

  @override
  String get gender => 'लिंग';

  @override
  String get birthDateLabel => 'जन्मतिथि';

  @override
  String get bodyMeasurements => 'शरीर के माप';

  @override
  String get bodyInfo => 'विश्लेषण के लिए तुम्हारी अभी की लंबाई और वज़न चाहिए।';

  @override
  String get geneticData => 'जेनेटिक डेटा';

  @override
  String get geneticInfo =>
      'माता-पिता की लंबाई से तुम्हारी जेनेटिक क्षमता तय होती है।';

  @override
  String get pastHeights => 'पिछली लंबाइयाँ';

  @override
  String get pastHeightsInfo =>
      'अलग-अलग उम्र की जो लंबाई याद हो, लिखो। खाली भी छोड़ सकते हो।';

  @override
  String get heightHint => 'लंबाई लिखो...';

  @override
  String get ageLabel => 'उम्र';

  @override
  String get habits => 'तुम्हारी आदतें';

  @override
  String get habitsInfo => 'तुम्हारी आदतों का अनुमान पर सीधा असर पड़ता है।';

  @override
  String get weeklyExercise => 'हफ़्ते की एक्सरसाइज़';

  @override
  String get dailySleep => 'रोज़ की नींद';

  @override
  String get nutritionQuality => 'खाना कैसा है';

  @override
  String get nutritionDesc => 'प्रोटीन, डेयरी, सब्ज़ियाँ, फल';

  @override
  String get nutritionBad => 'बुरा';

  @override
  String get nutritionPoor => 'कमज़ोर';

  @override
  String get nutritionMedium => 'औसत';

  @override
  String get nutritionGood => 'अच्छा';

  @override
  String get nutritionGreat => 'बहुत अच्छा';

  @override
  String get startAnalysis => 'विश्लेषण शुरू करो';

  @override
  String get continueBtn => 'जारी रखो';

  @override
  String get analyzeBtn => 'विश्लेषण करो';

  @override
  String get analyzing => 'विश्लेषण हो रहा है';

  @override
  String get analysisComplete => 'पूरा हुआ!';

  @override
  String get analysisDataReceivedTitle => 'डेटा मिल गया';

  @override
  String get analysisDataReceivedSubtitle =>
      'तुम्हारा विश्लेषण शुरू हो रहा है...';

  @override
  String get yourScore => 'तुम्हारा BeTaller स्कोर';

  @override
  String get letsStart => 'चलो शुरू करें';

  @override
  String get splashJourneySubtitle => 'तुम्हारा सफ़र शुरू होता है। 🚀';

  @override
  String get splashPlanSubtitle =>
      'तुम्हारा अपना प्लान तैयार है।\nजानना चाहते हो कि कितने लंबे हो सकते हो?';

  @override
  String get doneBtn => 'हो गया';

  @override
  String get analysisStep1 => 'जेनेटिक डेटा देखा जा रहा है...';

  @override
  String get analysisStep2 => 'बढ़ने की रफ़्तार निकाली जा रही है...';

  @override
  String get analysisStep3 => 'पोषण और नींद का डेटा देखा जा रहा है...';

  @override
  String get analysisStep4 => 'लंबाई का अनुमान तैयार हो रहा है...';

  @override
  String get analysisStep5 => 'BeTaller स्कोर निकाला जा रहा है...';

  @override
  String growthPotential(String cm, String unit) {
    return '+$cm $unit और बढ़ सकते हो';
  }

  @override
  String get heightAt21 => '21 की उम्र में';

  @override
  String confidenceLevel(String pct) {
    return '$pct% भरोसा';
  }

  @override
  String heightRange(String min, String max, String unit) {
    return '$min - $max $unit दायरा';
  }

  @override
  String get currentLabel => 'अभी';

  @override
  String get predictedLabel => 'अनुमानित';

  @override
  String get yearlyPredictions => 'साल-दर-साल अनुमान';

  @override
  String get tipMorningMeasure =>
      'सुबह लंबाई नापो। दिन भर डिस्क पर दबाव से लंबाई थोड़ी घट जाती है, इसलिए सबसे सटीक माप सुबह का होता है।';

  @override
  String get tipProteinSpread =>
      'प्रोटीन को दिन के सभी मील में बाँटो। एक बार में सब मत खाओ, हर मील में प्रोटीन लो।';

  @override
  String get tipGrowthHormone =>
      'नींद में ग्रोथ हार्मोन सबसे ज़्यादा बनता है। रात 10 से 2 बजे के बीच सोए रहो!';

  @override
  String get tipVitaminD =>
      'रोज़ 15 मिनट धूप से शरीर ज़्यादा विटामिन D बनाता है। कैल्शियम सोखने के लिए विटामिन D ज़रूरी है।';

  @override
  String get tipBarHanging =>
      'बार पर लटकने से कंधे और पीठ खिंचते हैं। रोज़ 3x30 सेकंड आज़माओ।';

  @override
  String get tipSwimming =>
      'तैराकी पूरे शरीर की कसरत है और बढ़ने में मदद करने वाला सबसे अच्छा खेल है।';

  @override
  String get tipStress =>
      'तनाव ग्रोथ हार्मोन को दबाता है। ध्यान और योग से तनाव कम करो।';

  @override
  String get routineMorningStretch => 'सुबह की स्ट्रेचिंग';

  @override
  String get routineMorningStretchDesc =>
      'उठते ही 10 मिनट स्ट्रेचिंग करो। रीढ़ और पैरों की मांसपेशियाँ खींचो।';

  @override
  String get routineBarHanging => 'बार पर लटकना';

  @override
  String get routineBarHangingDesc =>
      'कंधे और पीठ खींचने के लिए पुल-अप बार से लटको। 3 सेट x 30 सेकंड।';

  @override
  String get routineCobraStretch => 'कोबरा स्ट्रेच';

  @override
  String get routineCobraStretchDesc =>
      'पेट के बल लेटो और ऊपरी शरीर उठाओ। रीढ़ को खींचो। 3 सेट x 15 सेकंड।';

  @override
  String get routineJumping => 'जंप वाली एक्सरसाइज़';

  @override
  String get routineJumpingDesc =>
      'रस्सी कूदो या स्क्वाट जंप करो। इससे हड्डियाँ मज़बूत बनती हैं। 3 सेट x 20 रेप्स।';

  @override
  String get routineSwimming => 'तैराकी या बास्केटबॉल';

  @override
  String get routineSwimmingDesc =>
      'फ़िटनेस और ताकत के लिए अपनी पसंद का खेल खेलो। कम से कम 30 मिनट।';

  @override
  String get routineYoga => 'शाम का योग और स्ट्रेचिंग';

  @override
  String get routineYogaDesc =>
      'सोने से पहले योग और स्ट्रेचिंग। तनाव छोड़ो, मांसपेशियों को आराम दो।';

  @override
  String get routineProtein => 'प्रोटीन';

  @override
  String get routineProteinDesc =>
      'अंडे, चिकन, मछली, डेयरी। रोज़ कम से कम 1.5 g/kg प्रोटीन।';

  @override
  String get routineCalcium => 'कैल्शियम और विटामिन D';

  @override
  String get routineCalciumDesc =>
      'दूध, पनीर, दही लो। 15 मिनट धूप में रहो। हड्डियों के बढ़ने के लिए ज़रूरी।';

  @override
  String get routineWater => 'पानी का लक्ष्य';

  @override
  String get routineWaterDesc =>
      'रोज़ कम से कम 2-3 लीटर पानी पियो। मेटाबॉलिज़्म और बढ़ने के लिए ज़रूरी।';

  @override
  String get routineAvoidJunk => 'जंक फ़ूड से बचो';

  @override
  String get routineAvoidJunkDesc =>
      'फ़ास्ट फ़ूड, मीठे ड्रिंक और प्रोसेस्ड खाने से दूर रहो।';

  @override
  String get routineSleep => 'अच्छी नींद (8-10 घंटे)';

  @override
  String get routineSleepDesc =>
      'ग्रोथ हार्मोन नींद में निकलता है। रात 10 से सुबह 6 बजे सबसे कीमती घंटे हैं।';

  @override
  String get routineNoScreen => 'सोने से पहले स्क्रीन ब्रेक';

  @override
  String get routineNoScreenDesc =>
      'सोने से 1 घंटा पहले फ़ोन और कंप्यूटर रख दो। मेलाटोनिन बनने दो।';

  @override
  String get routinePosture => 'पोस्चर जांच';

  @override
  String get routinePostureDesc =>
      'पीठ सीधी, कंधे पीछे रखो। हर घंटे जांचो। अच्छा पोस्चर = 2-3 cm का फ़र्क़।';

  @override
  String get routineWallStand => 'दीवार के सहारे खड़े होना';

  @override
  String get routineWallStandDesc =>
      'दीवार से पीठ लगाओ: एड़ी, कूल्हे, कंधे और सिर दीवार से सटे हों। 5 मिनट रुको।';

  @override
  String get routineSprintIntervals => 'स्प्रिंट इंटरवल ट्रेनिंग';

  @override
  String get routineSprintIntervalsDesc =>
      'छोटे स्प्रिंट और बीच में पैदल रिकवरी से फ़िटनेस और पैरों की ताकत बढ़ती है।';

  @override
  String get routineHiitWorkout => 'HIIT वर्कआउट';

  @override
  String get routineHiitWorkoutDesc =>
      'हाई इंटेंसिटी इंटरवल ट्रेनिंग से फ़िटनेस और ताकत बढ़ती है।';

  @override
  String get routineSquats => 'बॉडीवेट स्क्वाट';

  @override
  String get routineSquatsDesc =>
      'बॉडीवेट स्क्वाट पैरों को और पोस्चर संभालने वाली मांसपेशियों को मज़बूत करते हैं।';

  @override
  String get routineDeadliftStretch => 'डेडलिफ्ट स्ट्रेच';

  @override
  String get routineDeadliftStretchDesc =>
      'लचीली हैमस्ट्रिंग और मज़बूत पीठ के लिए डेडलिफ्ट स्ट्रेच।';

  @override
  String get routineOverheadPress => 'ओवरहेड प्रेस';

  @override
  String get routineOverheadPressDesc =>
      'ओवरहेड प्रेस कंधों और पोस्चर की मांसपेशियों को मज़बूत करता है।';

  @override
  String get routineSkippingRope => 'रस्सी कूदना';

  @override
  String get routineSkippingRopeDesc =>
      'रस्सी से बार-बार कूदना पैरों की हड्डियों पर भार डालता है और उन्हें मज़बूत बनाने में मदद करता है।';

  @override
  String get routinePilatesCore => 'पिलाटीज़ कोर';

  @override
  String get routinePilatesCoreDesc =>
      'पिलाटीज़ की कोर एक्सरसाइज़ रीढ़ को सीध में रखती हैं और पोस्चर संभालती हैं।';

  @override
  String get routineInversionHang => 'उल्टा लटकना';

  @override
  String get routineInversionHangDesc =>
      'उल्टा लटकना पीठ की मांसपेशियों को आराम दे सकता है। लंबाई में कोई भी बदलाव अस्थायी होता है।';

  @override
  String get routineZincIntake => 'ज़िंक वाला खाना';

  @override
  String get routineZincIntakeDesc =>
      'ग्रोथ हार्मोन बनने के लिए दिन भर ज़िंक वाली चीज़ें खाओ।';

  @override
  String get routineVitaminDSunlight => 'विटामिन D और धूप';

  @override
  String get routineVitaminDSunlightDesc =>
      'विटामिन D बनने और हड्डियों के बढ़ने के लिए कम से कम 15 मिनट सीधी धूप लो।';

  @override
  String get routineArginineFoods => 'आर्जिनिन वाला खाना';

  @override
  String get routineArginineFoodsDesc =>
      'ग्रोथ हार्मोन बढ़ाने के लिए आर्जिनिन वाली चीज़ें खाओ।';

  @override
  String get routineDailyCalories => 'रोज़ का कैलोरी लक्ष्य';

  @override
  String get routineDailyCaloriesDesc =>
      'अपना रोज़ का कैलोरी लक्ष्य पूरा करो। कम खाने से ग्रोथ धीमी होती है।';

  @override
  String get routineSleepEnvironment => 'सोने की जगह सुधारो';

  @override
  String get routineSleepEnvironmentDesc =>
      'मेलाटोनिन और ग्रोथ हार्मोन ज़्यादा बने, इसके लिए कमरा अंधेरा और ठंडा रखो।';

  @override
  String get routinePreSleepRoutine => 'सोने की तैयारी';

  @override
  String get routinePreSleepRoutineDesc =>
      'सोने से पहले रोज़ एक जैसा रूटीन गहरी नींद को 23% तक बेहतर करता है।';

  @override
  String get routineNeckStretches => 'गर्दन की स्ट्रेचिंग';

  @override
  String get routineNeckStretchesDesc =>
      'गर्दन की स्ट्रेचिंग दबाव कम करती है और गर्दन को सीध में लाती है।';

  @override
  String get routineShoulderRolls => 'कंधे घुमाना और खोलना';

  @override
  String get routineShoulderRollsDesc =>
      'कंधे खोलने से आगे झुका पोस्चर ठीक होता है, तुम 1-2 cm लंबे दिख सकते हो।';

  @override
  String get achieveCommitment => 'पक्का इरादा';

  @override
  String get achieveCommitmentDesc =>
      'अपनी सारी जानकारी भरो, पूरा ऐप देखो और इस्तेमाल शुरू करो';

  @override
  String get achieveFirstDay => 'पहला कदम';

  @override
  String get achieveFirstDayDesc => 'अपना पहला दिन पूरा करो';

  @override
  String get achieveThreeStreak => '3 दिन की स्ट्रीक';

  @override
  String get achieveThreeStreakDesc => 'लगातार 3 दिन रूटीन पूरे करो';

  @override
  String get achieveWeekStreak => '7 दिन की स्ट्रीक';

  @override
  String get achieveWeekStreakDesc => 'लगातार 7 दिन रूटीन पूरे करो';

  @override
  String get achieveTwoWeekStreak => '14 दिन की स्ट्रीक';

  @override
  String get achieveTwoWeekStreakDesc => 'लगातार 14 दिन चलते रहो';

  @override
  String get achieveMonthStreak => '30 दिन की स्ट्रीक';

  @override
  String get achieveMonthStreakDesc => 'लगातार 30 दिन पूरे करो';

  @override
  String get achieveTwoMonthStreak => '60 दिन की स्ट्रीक';

  @override
  String get achieveTwoMonthStreakDesc => 'लगातार 60 दिन पूरे करो';

  @override
  String get achieveHundredStreak => '100 दिन की स्ट्रीक';

  @override
  String get achieveHundredStreakDesc => 'लगातार 100 दिन पूरे करो';

  @override
  String get achieveFirstMeasure => 'पहला माप';

  @override
  String get achieveFirstMeasureDesc => 'अपनी लंबाई पहली बार दर्ज करो';

  @override
  String get achieveThreeMeasures => 'ट्रैकर';

  @override
  String get achieveThreeMeasuresDesc => '3 बार लंबाई दर्ज करो';

  @override
  String get achieveFiveMeasures => 'नियमित माप';

  @override
  String get achieveFiveMeasuresDesc => '5 बार लंबाई दर्ज करो';

  @override
  String get achieveTenMeasures => 'डेटा शिकारी';

  @override
  String get achieveTenMeasuresDesc => '10 बार लंबाई दर्ज करो';

  @override
  String get achieveFirstCm => 'पहला सेंटीमीटर';

  @override
  String get achieveFirstCmDesc => 'कुल 1 cm बढ़ो';

  @override
  String get achieveThreeCm => '3 cm बढ़त';

  @override
  String get achieveThreeCmDesc => 'कुल 3 cm बढ़ो';

  @override
  String get achieveFiveCm => '5 cm बढ़त';

  @override
  String get achieveFiveCmDesc => 'कुल 5 cm बढ़ो';

  @override
  String get achieveTenCm => '10 cm बढ़त';

  @override
  String get achieveTenCmDesc => 'कुल 10 cm बढ़ो';

  @override
  String get quote1 => 'हर दिन कल से बेहतर बनो।';

  @override
  String get quote2 =>
      'कोई रातों-रात लंबा नहीं होता, पर हर रात तुम्हें थोड़ा और करीब लाती है।';

  @override
  String get quote3 => 'बढ़ने में सब्र लगता है, चलते रहो!';

  @override
  String get quote4 => 'आज का कदम कल की नींव बनाता है।';

  @override
  String get quote5 =>
      'जहाँ मोटिवेशन ख़त्म होता है, वहीं से अनुशासन शुरू होता है।';

  @override
  String get quote6 => 'तुम्हारा शरीर तुम्हें शुक्रिया कहेगा, चलते रहो!';

  @override
  String get quote7 => 'अपनी हद तुम खुद तय करते हो।';

  @override
  String get quote8 => 'छोटे कदम बड़े बदलाव लाते हैं।';

  @override
  String get quote9 => 'सबसे अच्छा निवेश खुद में है।';

  @override
  String get quote10 => 'हर दिन तुम अपने लक्ष्य के करीब पहुँच रहे हो।';

  @override
  String get quote11 => 'बदलना मुश्किल है, पछताना उससे भी मुश्किल।';

  @override
  String get quote12 => 'शरीर तुम्हारा है, इसका ख़याल रखो।';

  @override
  String get quote13 => 'तुम्हारा मुकाबला कल वाले तुम से है। आज उसे हराओ!';

  @override
  String get quote14 => 'BeTaller = सब्र + अनुशासन + भरोसा';

  @override
  String get quote15 => 'खुद पर भरोसा रखो, यह सफ़र तुम्हें गढ़ेगा।';

  @override
  String get quote16 => 'आज \"नहीं हो पाएगा\" मत कहो, कल पछताओगे।';

  @override
  String get quote17 => 'हर दिन आगे बढ़ो, चाहे सिर्फ़ 1% ही सही।';

  @override
  String get quote18 => 'आईना तुम्हारी मेहनत दिखाएगा, सब्र रखो।';

  @override
  String get bmiNormal => 'सामान्य';

  @override
  String get bmiUnderweight => 'कम वज़न';

  @override
  String get bmiOverweight => 'ज़्यादा वज़न';

  @override
  String get bmiObese => 'मोटापा';

  @override
  String get velocityExcellent => 'बहुत बढ़िया';

  @override
  String get velocityNormal => 'सामान्य';

  @override
  String get velocitySlow => 'धीमा';

  @override
  String get velocityVeryLow => 'बहुत कम';

  @override
  String durationMinutes(String min) {
    return '$min मिनट';
  }

  @override
  String get durationAllDay => 'पूरा दिन';

  @override
  String get durationNight => 'रात';

  @override
  String durationHours(String hours) {
    return '$hours घंटे';
  }

  @override
  String get onboardingStep1 => 'अपनी जानकारी भरो';

  @override
  String get onboardingStep2 => 'अपनी पिछली लंबाइयाँ बताओ';

  @override
  String get onboardingStep3 => 'अपनी आदतें बताओ';

  @override
  String get onboardingStep4 => 'अपना अनुमान और स्कोर देखो';

  @override
  String get hoursShort => 'घंटे';

  @override
  String get selectLanguage => 'भाषा चुनो';

  @override
  String get systemLanguage => 'फ़ोन की भाषा';

  @override
  String get emailSubject => 'BeTaller फ़ीडबैक';

  @override
  String get pastHeightsTip =>
      'जो उम्र याद न हो, खाली छोड़ दो। 1-2 पिछली लंबाइयाँ काफ़ी हैं।';

  @override
  String get obPastHeightsTitle => 'पिछली लंबाइयाँ';

  @override
  String get obPastHeightsSubPart1 =>
      'पिछली लंबाइयाँ तुम्हारे अनुमान को और सटीक बनाती हैं।';

  @override
  String get obPastHeightsSubPart2 => ' ';

  @override
  String obHowTallAtAge(String age) {
    return '$age साल की उम्र में तुम्हारी लंबाई कितनी थी?';
  }

  @override
  String get obSkip => 'छोड़ो';

  @override
  String get obNext => 'आगे';

  @override
  String get obSkipAll => 'सब छोड़ो';

  @override
  String get currentSuffix => '(अभी)';

  @override
  String personalizedProtein(String amount) {
    return 'अंडे, चिकन, मछली, डेयरी। रोज़ कम से कम ${amount}g प्रोटीन खाओ।';
  }

  @override
  String personalizedWater(String amount) {
    return 'रोज़ कम से कम ${amount}L पानी पियो। मेटाबॉलिज़्म और बढ़ने के लिए ज़रूरी।';
  }

  @override
  String personalizedSleep(String hours) {
    return 'ग्रोथ हार्मोन नींद में निकलता है। कम से कम $hours घंटे सोओ। रात 10 से सुबह 6 सबसे कीमती घंटे हैं।';
  }

  @override
  String personalizedCalcium(String calories) {
    return 'दूध, पनीर, दही लो। 15 मिनट धूप में रहो। रोज़ का कैलोरी लक्ष्य: $calories kcal।';
  }

  @override
  String get scoreS => 'कमाल! तुम अपनी पूरी क्षमता के करीब हो।';

  @override
  String get scoreA =>
      'बहुत बढ़िया! छोटे सुधार तुम्हें सबसे ऊपर ले जा सकते हैं।';

  @override
  String get scoreB => 'सही रास्ते पर हो। रूटीन और पोषण पर थोड़ा और ध्यान दो।';

  @override
  String get scoreC => 'सुधार की गुंजाइश है। नियमित रूटीन से फ़र्क़ आएगा।';

  @override
  String get scoreD => 'क्षमता बहुत है, बस अब शुरू करना है।';

  @override
  String get scoreF => 'अभी शुरू करो! हर दिन एक छोटा कदम बड़ा फ़र्क़ लाता है।';

  @override
  String get cmPerYear => 'cm/साल';

  @override
  String get howToDoIt => 'कैसे करें';

  @override
  String get musclesTargeted => 'किन मांसपेशियों और हड्डियों पर असर';

  @override
  String get scientificBasis => 'वैज्ञानिक आधार';

  @override
  String setXofY(String current, String total) {
    return 'सेट $current / $total';
  }

  @override
  String restBeforeSet(String set) {
    return 'सेट $set से पहले आराम';
  }

  @override
  String get allSetsComplete => 'सारे सेट पूरे!';

  @override
  String get setTimer => 'सेट का टाइमर';

  @override
  String get setTracker => 'सेट की गिनती';

  @override
  String get builtInTimer => 'ऐप का टाइमर';

  @override
  String get markComplete => 'पूरा मार्क करो';

  @override
  String get markIncomplete => 'अधूरा मार्क करो';

  @override
  String get done => 'हो गया';

  @override
  String get doneExclamation => 'हो गया!';

  @override
  String get start => 'शुरू करो';

  @override
  String get pause => 'रोको';

  @override
  String get resetTimer => 'रीसेट';

  @override
  String get skipRest => 'आराम छोड़ो';

  @override
  String get restart => 'फिर से शुरू करो';

  @override
  String get perSet => 'हर सेट';

  @override
  String get rest => 'आराम';

  @override
  String get reps => 'रेप्स';

  @override
  String get difficultyBeginner => 'शुरुआती';

  @override
  String get difficultyIntermediate => 'मध्यम';

  @override
  String get difficultyAdvanced => 'एडवांस';

  @override
  String get learnTitle => 'सीखो';

  @override
  String get learnSubtitle => 'बढ़ने के बारे में वैज्ञानिक जानकारी';

  @override
  String get categoryAll => 'सभी';

  @override
  String get categoryScience => 'विज्ञान';

  @override
  String get categoryNutrition => 'पोषण';

  @override
  String get categoryExercise => 'एक्सरसाइज़';

  @override
  String get categorySleep => 'नींद';

  @override
  String get categoryMyths => 'गलतफ़हमियाँ';

  @override
  String get scientificReferences => 'वैज्ञानिक स्रोत';

  @override
  String get relatedRoutines => 'इससे जुड़े रूटीन';

  @override
  String get nutritionTitle => 'पोषण';

  @override
  String get sectionMealPlan => 'मील प्लान';

  @override
  String get sectionNutrients => 'पोषक तत्व';

  @override
  String get sectionFoods => 'खाद्य पदार्थ';

  @override
  String get sectionSupplements => 'सप्लीमेंट';

  @override
  String todaysPlan(String day) {
    return 'आज का प्लान, $day';
  }

  @override
  String get breakfast => 'नाश्ता';

  @override
  String get lunch => 'दोपहर का खाना';

  @override
  String get dinner => 'रात का खाना';

  @override
  String get snacks => 'स्नैक';

  @override
  String get searchFoods => 'खाद्य पदार्थ खोजो...';

  @override
  String nFoods(String count) {
    return '$count खाद्य पदार्थ';
  }

  @override
  String dailyLabel(String amount) {
    return 'रोज़: $amount';
  }

  @override
  String get dailyNeedByAge => 'उम्र अनुसार रोज़ की ज़रूरत';

  @override
  String agePrefix(String range) {
    return 'उम्र $range';
  }

  @override
  String get topFoodSources => 'सबसे अच्छे स्रोत';

  @override
  String get categoryDairy => 'डेयरी';

  @override
  String get categoryMeatFish => 'मीट और मछली';

  @override
  String get categoryVegetables => 'सब्जियाँ';

  @override
  String get categoryFruits => 'फल';

  @override
  String get categoryGrains => 'अनाज और दालें';

  @override
  String get categoryNutsSeeds => 'मेवे और बीज';

  @override
  String get weeklyReportTitle => 'साप्ताहिक रिपोर्ट';

  @override
  String get weeklyScoreLabel => 'हफ़्ते का स्कोर';

  @override
  String get weeklyDailyCompletion => 'दिन-ब-दिन';

  @override
  String get weeklyHabits => 'आदतें';

  @override
  String get overview => 'एक नज़र में';

  @override
  String get routinesLabel => 'रूटीन';

  @override
  String get streakLabel => 'स्ट्रीक';

  @override
  String get heightLabel => 'लंबाई';

  @override
  String get weightLabel => 'वज़न';

  @override
  String get dadLabel => 'पिता';

  @override
  String get motherLabel => 'माँ';

  @override
  String get metricShort => 'मेट्रिक';

  @override
  String get imperialShort => 'इम्पीरियल';

  @override
  String get dailyScores => 'रोज़ के स्कोर';

  @override
  String get waterToday2 => 'आज का पानी';

  @override
  String get sleepToday => 'आज की नींद';

  @override
  String get routineCompletion => 'पूरे हुए रूटीन';

  @override
  String get xpAndLevel => 'XP और लेवल';

  @override
  String xpToNextLevel(String xp) {
    return 'अगले लेवल तक $xp XP';
  }

  @override
  String get activeChallenges => 'सक्रिय चुनौतियाँ';

  @override
  String nOfMCompleted(String n, String m) {
    return '$n/$m पूरे';
  }

  @override
  String get shareYourProgress => 'अपनी प्रगति शेयर करो';

  @override
  String get shareComingSoon => 'शेयर जल्द आ रहा है!';

  @override
  String get premiumTest => 'Premium (टेस्ट)';

  @override
  String get premiumActive => 'चालू';

  @override
  String get premiumFree => 'मुफ़्त';

  @override
  String get weeklyReportMenu => 'साप्ताहिक रिपोर्ट';

  @override
  String get weeklyReportMenuSubtitle => 'तुम्हारी प्रगति की झलक';

  @override
  String get unlockGrowthPotential => 'जितना बढ़ सकते हो, उतना बढ़ो';

  @override
  String get featureGrowthAnalysis => 'बढ़त का विश्लेषण और स्कोर';

  @override
  String get featureHeightPrediction => 'लंबाई का अनुमान';

  @override
  String get featureAllRoutines => 'रोज़ के सभी 14 रूटीन';

  @override
  String get featureWaterSleep => 'पानी और नींद का रिकॉर्ड';

  @override
  String get featureProgress => 'प्रगति और माप';

  @override
  String get featureAchievements => 'उपलब्धियाँ और स्ट्रीक';

  @override
  String get planMonthly => 'महीने का';

  @override
  String get planYearly => 'सालाना';

  @override
  String get bestValue => 'सबसे फ़ायदेमंद';

  @override
  String get premiumLabel => 'Premium';

  @override
  String lvl(String level) {
    return 'लेवल $level';
  }

  @override
  String get levelBeginner => 'शुरुआती';

  @override
  String get levelStarter => 'नई शुरुआत';

  @override
  String get levelCommitted => 'पक्का इरादा';

  @override
  String get levelDedicated => 'समर्पित';

  @override
  String get levelConsistent => 'लगातार';

  @override
  String get levelFocused => 'फ़ोकस्ड';

  @override
  String get levelDetermined => 'दृढ़';

  @override
  String get levelDisciplined => 'अनुशासित';

  @override
  String get levelStrong => 'मज़बूत';

  @override
  String get levelAdvanced => 'एडवांस';

  @override
  String get levelExpert => 'एक्सपर्ट';

  @override
  String get levelMaster => 'मास्टर';

  @override
  String get levelElite => 'एलीट';

  @override
  String get levelChampion => 'चैंपियन';

  @override
  String get levelLegend => 'लीजेंड';

  @override
  String get levelTitan => 'टाइटन';

  @override
  String get levelMythic => 'पौराणिक';

  @override
  String get levelImmortal => 'अमर';

  @override
  String get levelTranscendent => 'हदों से परे';

  @override
  String get levelUltimate => 'अल्टीमेट';

  @override
  String get challengeCompleteAllRoutines => 'सभी रूटीन पूरे करो';

  @override
  String get challengeCompleteAllRoutinesDesc => 'आज का हर रूटीन पूरा करो';

  @override
  String get challengeHydrationHero => 'पानी का हीरो';

  @override
  String get challengeHydrationHeroDesc => 'रोज़ का पानी का लक्ष्य पूरा करो';

  @override
  String get challengeEarlySleeper => 'जल्दी सोने वाला';

  @override
  String get challengeEarlySleeperDesc => '8+ घंटे की नींद दर्ज करो';

  @override
  String get challengeExerciseTrio => 'तीन एक्सरसाइज़';

  @override
  String get challengeExerciseTrioDesc => '3 एक्सरसाइज़ रूटीन पूरे करो';

  @override
  String get challengeMorningStretch => 'सुबह की स्ट्रेचिंग';

  @override
  String get challengeMorningStretchDesc => 'सुबह 9 बजे से पहले स्ट्रेचिंग करो';

  @override
  String get challenge7DayWarrior => '7 दिन का योद्धा';

  @override
  String get challenge7DayWarriorDesc => 'लगातार 7 दिन सभी रूटीन पूरे करो';

  @override
  String get challengeGrowthTracker => 'बढ़त पर नज़र';

  @override
  String get challengeGrowthTrackerDesc => 'इस हफ़्ते एक बार लंबाई दर्ज करो';

  @override
  String get challengeHydrationWeek => 'पानी वाला हफ़्ता';

  @override
  String get challengeHydrationWeekDesc =>
      'इस हफ़्ते 5 दिन पानी का लक्ष्य पूरा करो';

  @override
  String get challengeFitnessChampion => 'फ़िटनेस चैंपियन';

  @override
  String get challengeFitnessChampionDesc =>
      'इस हफ़्ते 15 एक्सरसाइज़ रूटीन पूरे करो';

  @override
  String get challengeSleepMaster => 'नींद मास्टर';

  @override
  String get challengeSleepMasterDesc => '5 दिन 8+ घंटे की नींद दर्ज करो';

  @override
  String get performanceDashboard => 'परफ़ॉर्मेंस';

  @override
  String get tierA => 'स्तर A';

  @override
  String get tierB => 'स्तर B';

  @override
  String get tierC => 'स्तर C';

  @override
  String get tierD => 'स्तर D';

  @override
  String get tierE => 'स्तर E';

  @override
  String get maxTierReached => 'सबसे ऊपर का स्तर मिल गया';

  @override
  String nextTierHint(String tier, String pts) {
    return 'अगला स्तर: $tier · +$pts अंक चाहिए';
  }

  @override
  String get premiumBadge => 'Premium';

  @override
  String get manageRoutines => 'रूटीन मैनेज करो';

  @override
  String get manageRoutinesSubtitle => 'रोज़ की लिस्ट में रूटीन दिखाओ या छिपाओ';

  @override
  String nVisibleOfTotal(String visible, String total) {
    return '$total में से $visible चालू';
  }

  @override
  String get showAll => 'सभी दिखाओ';

  @override
  String get hideAll => 'सभी छिपाओ';

  @override
  String get heightAnalysis => 'लंबाई का विश्लेषण';

  @override
  String get heightVsPopulation => 'CDC ग्रोथ चार्ट पर तुम्हारी जगह';

  @override
  String get globalAveragesTable => 'उम्र के अनुसार औसत लंबाई (CDC)';

  @override
  String get standingTall => 'लंबा कद';

  @override
  String get standingAboveAverage => 'औसत से ऊपर';

  @override
  String get standingBelowAverage => 'औसत से नीचे';

  @override
  String get standingShort => 'हमउम्र से कम';

  @override
  String get yourHeightStanding => 'तुम्हारी लंबाई कहाँ है';

  @override
  String get bellCurveCaption => 'तुम्हारी उम्र में लंबाई कैसे बँटी है';

  @override
  String get bellShorterThanYou => 'तुमसे छोटे';

  @override
  String get yourHeight => 'तुम';

  @override
  String peerAvg(int age) {
    return '$age साल का औसत';
  }

  @override
  String get aboveAvg => 'औसत से ऊपर';

  @override
  String get belowAvg => 'औसत से नीचे';

  @override
  String get whoDataSource => 'अमेरिकी CDC ग्रोथ चार्ट';

  @override
  String get percentileShort5 => '5वां';

  @override
  String get percentileShort50 => '50वां';

  @override
  String get percentileShort95 => '95वां';

  @override
  String get youLabel => 'तुम';

  @override
  String get avgHeightLabel => 'औसत';

  @override
  String get percentileLabel => 'PCT';

  @override
  String get diffLabel => 'फ़र्क़';

  @override
  String get whoSourceNote =>
      'डेटा स्रोत: अमेरिकी CDC 2000 ग्रोथ चार्ट (उम्र के अनुसार लंबाई, 2 से 20 साल)। पर्सेंटाइल तुम्हारी तुलना अमेरिकी आबादी से करते हैं और देश के हिसाब से अलग हो सकते हैं।';

  @override
  String get quickPhotos => 'फ़ोटो';

  @override
  String get quickPosture => 'पोस्चर';

  @override
  String get quickWellness => 'सेहत';

  @override
  String get quickRecipes => 'रेसिपी';

  @override
  String get wellnessTitle => 'सेहत का रिकॉर्ड';

  @override
  String get wellnessHeader => 'सेहत';

  @override
  String get wellnessSubtitle =>
      'जिन चीज़ों से बढ़ने पर असर पड़ता है, उन पर नज़र रखो';

  @override
  String get caffeineToday => 'आज की कैफीन';

  @override
  String get withinLimits => 'सही सीमा में';

  @override
  String get approachingLimit => 'सीमा के करीब';

  @override
  String get overLimit => 'सीमा से ज़्यादा, HGH पर असर डालता है';

  @override
  String get resetToday => 'आज का रीसेट करो';

  @override
  String get stressToday => 'आज का तनाव';

  @override
  String get stressVeryCalmLabel => 'बहुत शांत, ग्रोथ के लिए सबसे अच्छा';

  @override
  String get stressCalmLabel => 'शांत';

  @override
  String get stressNeutralLabel => 'सामान्य';

  @override
  String get stressStressedLabel => 'तनाव में';

  @override
  String get stressVeryStressedLabel => 'बहुत तनाव, कोर्टिसोल HGH को रोकता है';

  @override
  String get stressTapToLog => 'आज कैसा लग रहा है, टैप करके दर्ज करो';

  @override
  String get todaysJournal => 'आज की डायरी';

  @override
  String get journalNoNote => '(कोई नोट नहीं)';

  @override
  String get journalEdit => 'बदलो';

  @override
  String get journalHowWasToday => 'आज कैसा रहा?';

  @override
  String get journalSaved => 'डायरी सेव हुई · +5 XP';

  @override
  String get journalSaveEntry => 'सेव करो';

  @override
  String get weeklyInsight => 'हफ़्ते की झलक';

  @override
  String get weeklyInsightCaffeine => 'कैफीन';

  @override
  String get weeklyInsightStress => 'तनाव';

  @override
  String get weeklyInsightMood => 'मूड';

  @override
  String get wellnessInfoTitle => 'सेहत क्यों मायने रखती है';

  @override
  String get wellnessInfoBody =>
      'कैफीन गहरी नींद बिगाड़ती है, और ज़्यादातर ग्रोथ हार्मोन (HGH) तभी निकलता है। लगातार तनाव कोर्टिसोल बढ़ाता है, जो HGH को सीधे दबाता है। डायरी लिखने से बढ़ने में मदद करने वाली आदतें बनी रहती हैं।';

  @override
  String get wellnessInfoGotIt => 'ठीक है';

  @override
  String get insightCaffeineHigh =>
      'इस हफ़्ते कैफीन ज़्यादा है। बेहतर नींद और HGH के लिए थोड़ी कम करो।';

  @override
  String get insightStressHigh =>
      'इस हफ़्ते तुम्हारा तनाव ज़्यादा है। साँस वाली एक्सरसाइज़ करके देखो: कोर्टिसोल ग्रोथ को रोकता है।';

  @override
  String get insightMoodLow =>
      'इन दिनों मूड थोड़ा नीचे है। धूप, नींद और हल्की एक्सरसाइज़ मदद करती हैं।';

  @override
  String get insightGreat =>
      'इस हफ़्ते बढ़िया संतुलन। तुम्हारी सेहत बढ़ने में मदद कर रही है।';

  @override
  String get insightDefault =>
      'सब सही चल रहा है। और जानने के लिए दर्ज करते रहो।';

  @override
  String get insightNeedMoreData => 'नतीजे देखने के लिए कुछ और दिन दर्ज करो।';

  @override
  String get progressPhotosTitle => 'प्रोग्रेस फ़ोटो';

  @override
  String get progressPhotosHeader => 'प्रोग्रेस फ़ोटो';

  @override
  String get progressPhotosSubtitle => 'अपना बदलाव फ़ोटो में देखो';

  @override
  String get addProgressPhoto => 'फ़ोटो जोड़ो';

  @override
  String get captureJourney => 'अपना बदलाव फ़ोटो में सहेजो';

  @override
  String get takePhoto => 'फ़ोटो लो';

  @override
  String get chooseFromLibrary => 'गैलरी से चुनो';

  @override
  String get deletePhotoTitle => 'फ़ोटो हटानी है?';

  @override
  String get deletePhotoBody => 'यह फ़ोटो तुम्हारी टाइमलाइन से हट जाएगी।';

  @override
  String get timelineTab => 'टाइमलाइन';

  @override
  String photoLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'फ़ोटो',
      one: 'फ़ोटो',
    );
    return '$_temp0';
  }

  @override
  String photoGainInDays(String cm, int days, String unit) {
    return '$days दिनों में $cm $unit';
  }

  @override
  String dayLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'दिन',
      one: 'दिन',
    );
    return '$_temp0';
  }

  @override
  String cmGained(String unit) {
    return '$unit बढ़े';
  }

  @override
  String get firstPhotoMessage => 'अपना बदलाव देखने के लिए पहली फ़ोटो लो।';

  @override
  String get takeFirstPhoto => 'पहली फ़ोटो लो';

  @override
  String get beforeAfter => 'पहले / बाद';

  @override
  String get beforeLabel => 'पहले';

  @override
  String get afterLabel => 'बाद';

  @override
  String get yourHeightDialog => 'तुम्हारी लंबाई';

  @override
  String get heightDialogMessage => 'इस फ़ोटो के समय अपनी लंबाई लिखो';

  @override
  String get postureAnalysisTitle => 'पोस्चर जांच';

  @override
  String get postureCoachHeader => 'पोस्चर कोच';

  @override
  String get postureCoachSubtitle => 'साइड फ़ोटो से खुद की जांच';

  @override
  String get latestScore => 'पिछला स्कोर';

  @override
  String get latestAnalysis => 'पिछली जांच';

  @override
  String get headPosition => 'सिर की जगह';

  @override
  String get progressLabel => 'प्रगति';

  @override
  String get choosePhotoSource => 'फ़ोटो कहाँ से लें';

  @override
  String get sideProfileHint => 'साइड से, पूरा शरीर फ़्रेम में';

  @override
  String get howToTakePhoto => 'फ़ोटो कैसे लें';

  @override
  String get takePosturePhoto => 'पोस्चर की फ़ोटो लो';

  @override
  String get postureExcellent => 'बहुत बढ़िया';

  @override
  String get postureGood => 'अच्छा';

  @override
  String get postureNeedsWork => 'सुधार चाहिए';

  @override
  String get posturePoor => 'कमज़ोर';

  @override
  String get recommendedExercises => 'सुझाई गई एक्सरसाइज़';

  @override
  String get postureWallStand => 'दीवार के सहारे खड़े होना';

  @override
  String get postureWallStandDesc => 'रोज़ 2 मिनट पीठ दीवार से सटाकर खड़े हो।';

  @override
  String get postureChestOpener => 'छाती खोलना';

  @override
  String get postureChestOpenerDesc =>
      'छाती की जकड़ी मांसपेशियाँ खोलता है जो कंधों को आगे खींचती हैं।';

  @override
  String get postureChinTucks => 'ठुड्डी पीछे करना';

  @override
  String get postureChinTucksDesc =>
      'आगे निकले सिर को ठीक करता है: 3×10 रेप्स।';

  @override
  String get postureDeadbug => 'डेडबग';

  @override
  String get postureDeadbugDesc =>
      'कमर का घुमाव संभालने के लिए गहरे कोर को मज़बूत करता है।';

  @override
  String get recipesTitle => 'रेसिपी';

  @override
  String get recipesHeader => 'रेसिपी';

  @override
  String get recipesSubtitle => 'बढ़ने के लिए खाओ';

  @override
  String get recipesCategoryAll => 'सभी';

  @override
  String get recipesCategoryBreakfast => 'नाश्ता';

  @override
  String get recipesCategoryLunch => 'दोपहर का खाना';

  @override
  String get recipesCategoryDinner => 'रात का खाना';

  @override
  String get recipesCategorySnack => 'स्नैक';

  @override
  String get recipesGoalAll => 'सभी';

  @override
  String get recipeDiffEasy => 'आसान';

  @override
  String get recipeDiffMedium => 'मध्यम';

  @override
  String get recipeDiffHard => 'मुश्किल';

  @override
  String get recipesFilterType => 'प्रकार';

  @override
  String get recipesFilterNutrient => 'इनसे भरपूर';

  @override
  String get recipesGoalVitaminD => 'विटामिन D';

  @override
  String get recipesGoalZinc => 'ज़िंक';

  @override
  String get recipesGoalMagnesium => 'मैग्नीशियम';

  @override
  String recipesCountLabel(int count) {
    return '$count रेसिपी';
  }

  @override
  String get recipeIngredients => 'सामग्री';

  @override
  String get recipeSteps => 'बनाने का तरीका';

  @override
  String get recipesGoalProtein => 'हाई प्रोटीन';

  @override
  String get recipesGoalCalcium => 'कैल्शियम';

  @override
  String get recipesGoalOmega3 => 'ओमेगा-3';

  @override
  String get recipesGoalIron => 'आयरन';

  @override
  String get recipesNoMatch => 'इन फ़िल्टर में कोई रेसिपी नहीं';

  @override
  String get recipesIngredients => 'सामग्री';

  @override
  String get recipesInstructions => 'बनाने का तरीका';

  @override
  String get recipesClose => 'बंद करो';

  @override
  String get recipesAboutTitle => 'रेसिपी के बारे में';

  @override
  String get recipesAboutBody =>
      'तुम्हारे बढ़ने में मदद के लिए चुनी गई रेसिपी। मील या पोषक तत्व के हिसाब से छाँटो और अपने प्लान के लिए सही रेसिपी ढूँढो।';

  @override
  String get animHintSpinalDecomp => 'कंधे और पीठ की स्ट्रेचिंग';

  @override
  String get animHintGravityReversal => 'पीठ को आराम';

  @override
  String get animHintImpactBones => 'हड्डियों को मज़बूत करने वाले जंप';

  @override
  String get animHintHighImpact => 'हड्डियों के लिए ज़ोरदार जंप';

  @override
  String get animHintMetabolicBurst => 'तेज़ मेटाबॉलिक ट्रेनिंग';

  @override
  String get animHintFullBodyStretch => 'पूरे शरीर को जगाने वाली स्ट्रेचिंग';

  @override
  String get animHintSpinalExtension => 'रीढ़ की स्ट्रेचिंग';

  @override
  String get animHintCervicalDecomp => 'गर्दन को आराम';

  @override
  String get animHintShoulderMobility => 'कंधों की मोबिलिटी';

  @override
  String get animHintFullBodyMotion => 'पूरे शरीर की हरकत';

  @override
  String get animHintPosteriorChain => 'पीठ और पैरों के पीछे की स्ट्रेचिंग';

  @override
  String get animHintMuscleGrowth => 'मांसपेशियों का ईंधन';

  @override
  String get animHintBoneDensity => 'मज़बूत हड्डियों के लिए';

  @override
  String get animHintSpinalDisc => 'रीढ़ की डिस्क में नमी';

  @override
  String get animHintCleanNutrition => 'साफ़ खाना';

  @override
  String get animHintIgf1 => 'IGF-1 के लिए';

  @override
  String get animHintHghAmino => 'HGH के लिए अमीनो एसिड';

  @override
  String get animHintCalciumAbsorption => 'कैल्शियम सोखने के लिए';

  @override
  String get animHintSpinalAlignment => 'रीढ़ सीध में';

  @override
  String get animHintPostureCorrection => 'पोस्चर सुधार';

  @override
  String get animHintMindBody => 'मन और शरीर का संतुलन';

  @override
  String get animHintCoreStability => 'मज़बूत कोर';

  @override
  String get animHintLegPower => 'पैरों की ताकत';

  @override
  String get animHintVerticalPower => 'ऊँची छलांग की ताकत';

  @override
  String get animHintHghSurge => 'हाई इंटेंसिटी ट्रेनिंग';

  @override
  String get animHintPeakHgh => 'HGH निकलने का सबसे अच्छा समय';

  @override
  String get animHintMelatonin => 'मेलाटोनिन के लिए';

  @override
  String get animHintDeepSleep => 'गहरी नींद की तैयारी';

  @override
  String get animHintSleepOpt => 'बेहतर नींद';

  @override
  String get animHintExercise => 'एक्सरसाइज़';

  @override
  String get formMorningStretch =>
      'गर्दन घुमाने से शुरू करो, फिर पूरे शरीर की स्ट्रेचिंग करो। हर स्ट्रेच 20-30 सेकंड रोको, झटके मत दो।';

  @override
  String get formBarHanging =>
      'बार को कंधों की चौड़ाई पर पकड़ो, शरीर ढीला छोड़ो और कंधों व पीठ में खिंचाव महसूस करो। झूलो मत।';

  @override
  String get formCobraStretch =>
      'पेट के बल लेटो, हाथ कंधों के नीचे रखो, कूल्हे ज़मीन पर रखते हुए ऊपरी शरीर धीरे-धीरे उठाओ। ऊपर देखो।';

  @override
  String get formJumping =>
      'स्क्वाट जंप करो या रस्सी कूदो। पंजों पर हल्के से उतरो। सेट के बीच 30 सेकंड आराम करो।';

  @override
  String get formSwimmingBasketball =>
      'तैराकी (फ़्रीस्टाइल/बैकस्ट्रोक) या बास्केटबॉल चुनो। कूदने, हाथ बढ़ाने और पूरी रेंज में हिलने पर ध्यान दो।';

  @override
  String get formEveningYoga =>
      'हल्के आसन करो: कैट-काउ, चाइल्ड पोज़, डाउनवर्ड डॉग, फ़ॉरवर्ड फ़ोल्ड। गहरी साँस लो और हर आसन 30-60 सेकंड रोको।';

  @override
  String get formSprintIntervals =>
      '5 मिनट वार्म-अप करो, फिर 30 सेकंड पूरी ताकत से दौड़ो। 90 सेकंड चलो या धीरे दौड़ो। दोहराओ।';

  @override
  String get formHiitWorkout =>
      'बर्पी, माउंटेन क्लाइंबर और जंप स्क्वाट 45 सेकंड पूरी ताकत से करो, फिर 15 सेकंड आराम करो।';

  @override
  String get formSquats =>
      'पैर कंधों की चौड़ाई पर रखो। जाँघें ज़मीन के समानांतर होने तक नीचे जाओ। पीठ सीधी और घुटने पंजों से पीछे रखो।';

  @override
  String get formDeadliftStretch =>
      'पैर कूल्हों की चौड़ाई पर रखो, पीठ सीधी रखते हुए कूल्हों से झुको। पंजों की ओर हाथ बढ़ाओ, जाँघ के पीछे और पीठ में खिंचाव महसूस करो।';

  @override
  String get formOverheadPress =>
      'सीधे खड़े होकर हाथ सिर के ऊपर पूरे सीधे करो। हल्का वज़न लो या बिना वज़न करो। कोर कसा रखो, पीठ मत मोड़ो।';

  @override
  String get formSkippingRope =>
      'दोनों पैरों से कूदो और पंजों पर हल्के से उतरो। जंप छोटे और एक जैसे रखो। सेट के बीच आराम करो।';

  @override
  String get formPilatesCore =>
      'प्लैंक, डेड बग, बर्ड डॉग, ब्रिज और लेग रेज़ करो। धीमी, संभली हुई हरकत और साँस पर ध्यान दो।';

  @override
  String get formInversionHang =>
      'इनवर्ज़न टेबल या ग्रैविटी बूट इस्तेमाल करो। हल्के झुकाव से शुरू करो और धीरे-धीरे बढ़ाओ। सेशन छोटे रखो।';

  @override
  String get formProtein =>
      'प्रोटीन को 3-4 मील में बाँटो। अंडे, चिकन, मछली, दूध से बनी चीज़ें और दालें खाओ।';

  @override
  String get formCalciumVitaminD =>
      'रोज़ दूध से बनी चीज़ों की 3 सर्विंग लो और 15 मिनट धूप में रहो ताकि शरीर विटामिन D बना सके।';

  @override
  String get formWater =>
      'पूरे दिन थोड़ा-थोड़ा पानी पीते रहो। साथ में पानी की बोतल रखो और हर घंटे का रिमाइंडर लगाओ।';

  @override
  String get formAvoidJunk =>
      'फ़ास्ट फ़ूड की जगह घर का सादा खाना खाओ। मीठे ड्रिंक्स की जगह पानी पियो। लेबल पढ़ो और प्रोसेस्ड चीज़ों से बचो।';

  @override
  String get formZincIntake =>
      'अपने खाने में रेड मीट, कद्दू के बीज, चना, काजू और सीप शामिल करो। रोज़ 8-11 mg का लक्ष्य रखो।';

  @override
  String get formVitaminDSunlight =>
      'बाँहों और चेहरे पर 15 मिनट सीधी धूप लगने दो, बेहतर है दोपहर से पहले। इतने कम समय के लिए सनस्क्रीन की ज़रूरत नहीं।';

  @override
  String get formArginineFoods =>
      'अपने मील में मेवे, बीज, टर्की, चिकन, सोयाबीन और दूध से बनी चीज़ें शामिल करो। सोने से पहले लेना सबसे अच्छा है।';

  @override
  String get formDailyCalories =>
      'अपनी कैलोरी 3-5 मील में बाँटो और नाश्ता मत छोड़ो। जंक फ़ूड की जगह असली खाना चुनो।';

  @override
  String get formQualitySleep =>
      'रात 10 बजे तक सो जाओ। कमरे को अंधेरा और ठंडा रखो। दोपहर 2 बजे के बाद कैफ़ीन मत लो।';

  @override
  String get formNoScreen =>
      'सोने से 1 घंटा पहले का अलार्म लगाओ। सारी स्क्रीन दूर रख दो। उसकी जगह किताब पढ़ो या हल्की स्ट्रेचिंग करो।';

  @override
  String get formSleepEnvironment =>
      'ब्लैकआउट पर्दे लगाओ, कमरे को 18-20 °C पर रखो और हर रोशनी बंद करो। आरामदायक गद्दे और तकिये पर सोओ।';

  @override
  String get formPreSleepRoutine =>
      'सोने से 30 मिनट पहले शुरू करो: रोशनी कम करो, किताब पढ़ो, साँस की एक्सरसाइज़ करो, उत्तेजित करने वाले काम मत करो।';

  @override
  String get formPostureCheck =>
      'सीधे खड़े हो, कंधे पीछे और नीचे। कोर हल्का कसो। सोचो कि एक धागा तुम्हें सिर के ऊपर से खींच रहा है।';

  @override
  String get formWallStand =>
      'एड़ी, कूल्हे, कंधों की हड्डियाँ और सिर दीवार से सटाकर खड़े हो। 5 मिनट रुको। सामान्य साँस लो।';

  @override
  String get formNeckStretches =>
      'सिर को धीरे-धीरे दोनों तरफ़, आगे और पीछे झुकाओ। हर दिशा में 30 सेकंड रुको। ज़ोर मत लगाओ।';

  @override
  String get formShoulderRolls =>
      'कंधे 15 बार आगे और 15 बार पीछे घुमाओ। फिर छाती खोलने वाली स्ट्रेचिंग 20 सेकंड रोको।';

  @override
  String get sciMorningStretch =>
      'सुबह की स्ट्रेचिंग रात की जकड़न कम करती है और मांसपेशियों को सक्रिय करती है';

  @override
  String get sciBarHanging =>
      'लटकने से कंधों और पीठ में खिंचाव आता है और पकड़ की ताकत बढ़ती है। लंबाई में कोई भी बदलाव अस्थायी होता है';

  @override
  String get sciCobraStretch =>
      'कोबरा स्ट्रेच छाती खोलता है और देर तक बैठने की जकड़न कम करता है';

  @override
  String get sciJumping =>
      'ज़ोरदार कूद हड्डियों पर भार डालती है और किशोरावस्था में उन्हें मज़बूत बनाने में मदद करती है';

  @override
  String get sciSwimmingBasketball =>
      'तैराकी और बास्केटबॉल से फ़िटनेस, तालमेल और ताकत बढ़ती है, और बास्केटबॉल की कूद हड्डियों को मज़बूत बनाने में मदद करती है';

  @override
  String get sciEveningYoga =>
      'शाम का योग मन शांत करता है और सोने से पहले मांसपेशियों को आराम देता है';

  @override
  String get sciSprintIntervals =>
      'छोटे स्प्रिंट और बीच में पैदल रिकवरी से फ़िटनेस और पैरों की ताकत बढ़ती है';

  @override
  String get sciHiitWorkout =>
      'हाई इंटेंसिटी इंटरवल ट्रेनिंग से फ़िटनेस और ताकत बढ़ती है';

  @override
  String get sciSquats =>
      'बॉडीवेट स्क्वाट पैरों को और पोस्चर संभालने वाली मांसपेशियों को मज़बूत करते हैं';

  @override
  String get sciDeadliftStretch =>
      'लचीली हैमस्ट्रिंग और मज़बूत पीठ के लिए डेडलिफ्ट स्ट्रेच';

  @override
  String get sciOverheadPress =>
      'ओवरहेड प्रेस कंधों और पोस्चर की मांसपेशियों को मज़बूत करता है';

  @override
  String get sciSkippingRope =>
      'रस्सी से बार-बार कूदना पैरों की हड्डियों पर भार डालता है और उन्हें मज़बूत बनाने में मदद करता है';

  @override
  String get sciPilatesCore =>
      'मज़बूत कोर रीढ़ को सीधा रखने और तुम्हारे पोस्चर को सहारा देता है';

  @override
  String get sciInversionHang =>
      'उल्टा लटकना पीठ की मांसपेशियों को आराम दे सकता है। लंबाई में कोई भी बदलाव अस्थायी होता है';

  @override
  String get sciProtein =>
      'प्रोटीन वे अमीनो एसिड देता है जिनकी हड्डियों और मांसपेशियों को बढ़ने के लिए ज़रूरत होती है, ख़ासकर तेज़ बढ़त के समय';

  @override
  String get sciCalciumVitaminD =>
      'कैल्शियम और विटामिन D हड्डियों की मज़बूती और लंबाई में बढ़ने की बुनियाद हैं';

  @override
  String get sciWater =>
      'पर्याप्त पानी ग्रोथ प्लेट तक पोषक तत्व पहुँचाता है और जोड़ों के कार्टिलेज को स्वस्थ रखता है';

  @override
  String get sciAvoidJunk =>
      'प्रोसेस्ड खाना और चीनी सूजन और इंसुलिन का उछाल लाते हैं, जो ग्रोथ हार्मोन को कम करता है';

  @override
  String get sciZincIntake => 'ग्रोथ हार्मोन बनने के लिए ज़िंक ज़रूरी है';

  @override
  String get sciVitaminDSunlight =>
      'कैल्शियम सोखने और हड्डियों के बढ़ने के लिए विटामिन D बहुत ज़रूरी है';

  @override
  String get sciArginineFoods =>
      'L-आर्जिनिन ग्रोथ हार्मोन निकलने में मदद करता है';

  @override
  String get sciDailyCalories =>
      'लगातार कम कैलोरी IGF-1 घटाती है और ग्रोथ हार्मोन को कमज़ोर करती है, जिससे किशोरावस्था में लंबाई का बढ़ना सीधे धीमा होता है';

  @override
  String get sciQualitySleep =>
      'दिन का 70-80% ग्रोथ हार्मोन गहरी नींद में निकलता है, ख़ासकर रात 10 से 2 बजे के बीच';

  @override
  String get sciNoScreen =>
      'स्क्रीन की नीली रोशनी मेलाटोनिन कम करती है, जिससे नींद देर से आती है और गहरी नींद कमज़ोर होती है';

  @override
  String get sciSleepEnvironment =>
      'अंधेरा और ठंडा कमरा मेलाटोनिन और ग्रोथ हार्मोन को बढ़ाता है';

  @override
  String get sciPreSleepRoutine =>
      'सोने से पहले का नियमित रूटीन गहरी नींद को 23% तक बेहतर करता है';

  @override
  String get sciPostureCheck =>
      'सही पोस्चर से तुम तुरंत 2-3 cm लंबे दिख सकते हो और रीढ़ पर दबाव नहीं पड़ता';

  @override
  String get sciWallStand =>
      'दीवार से सटकर खड़े होने से पोस्चर की मसल मेमोरी बनती है, जिससे पूरे दिन रीढ़ सीधी रहती है';

  @override
  String get sciNeckStretches =>
      'गर्दन की स्ट्रेचिंग दबाव कम करती है और गर्दन की रीढ़ को सीधा रखती है';

  @override
  String get sciShoulderRolls =>
      'कंधे खोलने से आगे झुका पोस्चर ठीक होता है और तुम 1-2 cm लंबे दिख सकते हो';

  @override
  String get muscleSpine => 'रीढ़';

  @override
  String get muscleLegs => 'पैर';

  @override
  String get muscleBack => 'पीठ';

  @override
  String get muscleShoulders => 'कंधे';

  @override
  String get muscleArms => 'बाहें';

  @override
  String get muscleCore => 'कोर';

  @override
  String get muscleChest => 'छाती';

  @override
  String get muscleCalves => 'पिंडली';

  @override
  String get muscleFullBody => 'पूरा शरीर';

  @override
  String get muscleHips => 'कूल्हे';

  @override
  String get muscleBones => 'हड्डियाँ';

  @override
  String get muscleMuscles => 'मांसपेशियाँ';

  @override
  String get muscleNeck => 'गर्दन';

  @override
  String get muscleUpperSpine => 'ऊपरी रीढ़';

  @override
  String get muscleUpperBack => 'ऊपरी पीठ';

  @override
  String get createRoutine => 'रूटीन बनाओ';

  @override
  String get createRoutineTitle => 'अपना रूटीन बनाओ';

  @override
  String get createRoutineSubtitle => 'अपना रोज़ का रूटीन बनाओ';

  @override
  String get routineIcon => 'आइकन';

  @override
  String get routineTitleField => 'नाम';

  @override
  String get routineDescField => 'विवरण';

  @override
  String get routineDescHint => 'रूटीन के बारे में एक छोटी लाइन';

  @override
  String get routineCategoryField => 'श्रेणी';

  @override
  String get routineDifficultyField => 'कठिनाई';

  @override
  String get routineDurationField => 'समय';

  @override
  String get routineSetsRepsField => 'सेट x रेप्स';

  @override
  String get routineFormField => 'फ़ॉर्म और तरीका';

  @override
  String get routineFormHint => 'ज़रूरी नहीं: यह रूटीन कैसे करें';

  @override
  String get diffBeginner => 'शुरुआती';

  @override
  String get diffIntermediate => 'मध्यम';

  @override
  String get diffAdvanced => 'एडवांस';

  @override
  String get catExercise => 'एक्सरसाइज़';

  @override
  String get catNutrition => 'पोषण';

  @override
  String get catSleep => 'नींद';

  @override
  String get catPosture => 'पोस्चर';

  @override
  String get postureTip1 => 'कैमरे के सामने साइड में खड़े हो।';

  @override
  String get postureTip2 => 'कैमरे से करीब 2 मीटर दूर रहो।';

  @override
  String get postureTip3 => 'हाथ ढीले, सीधे सामने देखो।';

  @override
  String get postureTip4 => 'सही स्कोर के लिए फ़िट कपड़े पहनो।';

  @override
  String get postureTip5 => 'अच्छी रोशनी और सादा बैकग्राउंड चुनो।';

  @override
  String get kyphosisLabel => 'काइफ़ोसिस (ऊपरी पीठ)';

  @override
  String get lordosisLabel => 'लॉर्डोसिस (निचली पीठ)';

  @override
  String get analyzingPosture => 'पोस्चर देखा जा रहा है';

  @override
  String get privacyPolicy => 'गोपनीयता नीति';

  @override
  String get termsOfService => 'इस्तेमाल की शर्तें';

  @override
  String version(String ver) {
    return 'वर्शन $ver';
  }

  @override
  String get rateApp => 'BeTaller को रेट करो';

  @override
  String get rateAppSubtitle => 'तुम्हारे रिव्यू से हम आगे बढ़ते हैं!';

  @override
  String get unitSystem => 'यूनिट';

  @override
  String get unitMetric => 'मीट्रिक (cm, kg)';

  @override
  String get unitImperial => 'इंपीरियल (ft-in, lbs)';

  @override
  String get healthDisclaimer => 'सेहत से जुड़ी सूचना';

  @override
  String get healthDisclaimerBody =>
      'BeTaller सेहत और फ़िटनेस की सामान्य जानकारी देता है। नतीजे उम्र, जेनेटिक्स और हर व्यक्ति के हिसाब से अलग होते हैं। यह ऐप डॉक्टरी सलाह नहीं देता। एक्सरसाइज़ पोस्चर सुधारने, रीढ़ की सेहत और प्राकृतिक आदतों से ग्रोथ हार्मोन में मदद पर केंद्रित हैं। कोई भी नई एक्सरसाइज़ या डाइट शुरू करने से पहले डॉक्टर से बात करो। ग्रोथ प्लेट बंद होने के बाद (आमतौर पर 18-25) लंबाई में बदलाव मुख्य रूप से पोस्चर सुधरने से आता है।';

  @override
  String routineProteinAmountDesc(int grams) {
    return 'आज कम से कम ${grams}g प्रोटीन खाओ, तुम्हारे वज़न से निकाला गया।';
  }

  @override
  String routineWaterAmountDesc(String liters) {
    return 'आज कम से कम ${liters}L पानी पियो, तुम्हारे वज़न से निकाला गया।';
  }

  @override
  String routineCalorieAmountDesc(int kcal) {
    return 'बढ़ने के लिए आज करीब $kcal kcal का लक्ष्य रखो।';
  }

  @override
  String routineVitaminDAmountDesc(int iu) {
    return 'आज $iu IU विटामिन D लो: धूप, खाने या सप्लीमेंट से।';
  }

  @override
  String routineZincAmountDesc(int mg) {
    return 'ग्रोथ हार्मोन बनने के लिए आज ${mg}mg ज़िंक लो।';
  }

  @override
  String get nutritionSupplementsTitle => 'सप्लीमेंट';

  @override
  String get nutritionSupplementsDisclaimer =>
      'ज़रूरी नहीं, और यह खाने की जगह नहीं लेता। कोई भी सप्लीमेंट शुरू करने से पहले डॉक्टर से बात करो, ख़ासकर 18 साल से कम उम्र में।';

  @override
  String get supplementVitaminDName => 'विटामिन D3';

  @override
  String get supplementVitaminDDose => '3,000 IU';

  @override
  String get supplementVitaminDBenefit =>
      'कैल्शियम सोखने में मदद करता है, हड्डियों की मज़बूती और ग्रोथ प्लेट के लिए';

  @override
  String get supplementZincName => 'ज़िंक';

  @override
  String get supplementZincDose => '8-11 mg';

  @override
  String get supplementZincBenefit => 'ग्रोथ हार्मोन बनने के लिए एक अहम मिनरल';

  @override
  String get supplementMagnesiumName => 'मैग्नीशियम';

  @override
  String get supplementMagnesiumDose => '300-400 mg';

  @override
  String get supplementMagnesiumBenefit =>
      'उस गहरी नींद में मदद करता है जिसमें सबसे ज़्यादा ग्रोथ हार्मोन निकलता है';

  @override
  String get supplementCalciumName => 'कैल्शियम';

  @override
  String get supplementCalciumDose => '1,000-1,300 mg';

  @override
  String get supplementCalciumBenefit =>
      'मज़बूत हड्डियों और ग्रोथ प्लेट की बुनियाद';

  @override
  String get supplementOmega3Name => 'ओमेगा-3';

  @override
  String get supplementOmega3Dose => '1,000 mg';

  @override
  String get supplementOmega3Benefit =>
      'सूजन कम करता है और ग्रोथ प्लेट के काम में मदद करता है';

  @override
  String get supplementCollagenName => 'कोलाजन + विटामिन C';

  @override
  String get supplementCollagenDose => '10 g + 500 mg';

  @override
  String get supplementCollagenBenefit =>
      'विटामिन C कोलाजन से कार्टिलेज और हड्डी बनाने में शरीर की मदद करता है';

  @override
  String get sciSourcePrefix => 'स्रोत: ';

  @override
  String get program => 'प्रोग्राम';

  @override
  String get todaysExercises => 'आज की एक्सरसाइज़';

  @override
  String get dailyNutritionPlan => 'रोज़ का मील प्लान';

  @override
  String get nutritionGoalsComplete => '🎉 पोषण के सभी लक्ष्य पूरे!';

  @override
  String get nutritionGoalsIncomplete =>
      'अच्छे से बढ़ने के लिए पोषण के लक्ष्य पूरे करो';

  @override
  String get postureDetectingAlignment => 'रीढ़ की सीध देखी जा रही है...';

  @override
  String get testimonial1 =>
      'उम्र की वजह से उम्मीद नहीं थी, पर BeTaller के साथ मैं बढ़ा। आत्मविश्वास कभी इतना नहीं था।';

  @override
  String get testimonialDuration1 => '4 महीने';

  @override
  String get testimonial2 =>
      'सब कहते थे \"अब तुम नहीं बढ़ोगे।\" मैंने BeTaller इस्तेमाल किया और सबको चौंका दिया।';

  @override
  String get testimonialDuration2 => '3 महीने';

  @override
  String get testimonial3 =>
      'रूटीन शुरू करने के बाद मेरी लंबाई बढ़ी और पोस्चर सुधरा। सबने फ़र्क़ देखा।';

  @override
  String get testimonialDuration3 => '6 महीने';

  @override
  String get testimonial4 =>
      'मैं अभी बढ़ने की उम्र में हूँ और BeTaller का असर कमाल का है। मैं ज़्यादा लंबा और मज़बूत महसूस करता हूँ।';

  @override
  String get testimonialDuration4 => '3 महीने';

  @override
  String get testimonial5 =>
      'मैंने भी BeTaller आज़माया। जल्दी ही असली फ़र्क़ दिखा, सबको सुझाऊँगा।';

  @override
  String get testimonialDuration5 => '4 महीने';

  @override
  String get designedForYou => 'तुम्हारे लिए बनाया गया';

  @override
  String get designedForYouDesc =>
      'BeTaller तुम्हारी जेनेटिक सीमा तक पहुँचने में मदद के लिए बनाया गया है।';

  @override
  String get greetingAllDone => 'बहुत बढ़िया! 🎯';

  @override
  String get greetingAllDoneSub => 'आज के सारे काम पूरे हो गए।';

  @override
  String greetingStreak30(int streak) {
    return '$streak दिन की स्ट्रीक। लीजेंड लेवल।';
  }

  @override
  String greetingStreak7(int streak) {
    return '$streak दिन की स्ट्रीक। ऐसे ही जारी रखो।';
  }

  @override
  String greetingStreak3(int streak) {
    return '$streak दिन लगातार। ज़्यादातर छोड़ देते हैं। तुमने नहीं छोड़ा।';
  }

  @override
  String get greetingMorning => 'सुप्रभात। नया दिन, नया मौका।';

  @override
  String get greetingAfternoon => 'स्ट्रीक शुरू करने के लिए आज बढ़िया दिन है।';

  @override
  String get greetingEvening => 'अपने काम पूरे करो, स्ट्रीक शुरू करो।';

  @override
  String get todayCompleted => 'आज पूरा ✓';

  @override
  String get todayGoals => 'आज के लक्ष्य';

  @override
  String get challengesLabel => 'चुनौतियाँ';

  @override
  String get dailyChallengesLabel => 'आज की चुनौतियाँ';

  @override
  String get expiresTonight => 'आज रात ख़त्म';

  @override
  String get allChallengesCompleted => 'सभी पूरी ✓';

  @override
  String get challengesLoading => 'नई चुनौतियाँ जल्द आ रही हैं।';

  @override
  String get challengesLoadingTitle => 'रोज़ की चुनौतियाँ';

  @override
  String get behindPace => 'पीछे चल रहे हो';

  @override
  String get growthTracking => 'बढ़त का रिकॉर्ड';

  @override
  String get growthEmptyFirst => 'शुरू करने के लिए अपनी पहली लंबाई दर्ज करो।';

  @override
  String get growthEmptySecond => 'चार्ट देखने के लिए दूसरा माप दर्ज करो।';

  @override
  String get growthSectionLabel => 'बढ़त';

  @override
  String get generalPerformance => 'कुल मिलाकर';

  @override
  String get analysisBalance => 'तुम्हारा संतुलन';

  @override
  String get analysisWeakest => 'तुम्हारी सबसे कमज़ोर कड़ी';

  @override
  String get analysisPrediction => 'लंबाई का अनुमान';

  @override
  String get analysisComparison => 'तुलना';

  @override
  String get analysisGrowth => 'बढ़त की स्थिति';

  @override
  String get analysisWeakestHint => 'स्कोर सबसे तेज़ी से यहीं से बढ़ेगा।';

  @override
  String get exploreLabel => 'और देखो';

  @override
  String get explorePosture => 'पोस्चर जांच';

  @override
  String get explorePostureSub => 'पोस्चर जांच और सुधारने के तरीके';

  @override
  String get explorePhotos => 'प्रोग्रेस फ़ोटो';

  @override
  String get explorePhotosSub => 'फ़ोटो से अपना बदलाव देखो';

  @override
  String get exploreNutrition => 'पोषण';

  @override
  String get exploreNutritionSub => 'प्रोटीन, कैल्शियम और विटामिन गाइड';

  @override
  String get exploreHealth => 'सेहत का रिकॉर्ड';

  @override
  String get exploreHealthSub => 'तनाव, कैफीन और सेहत का रिकॉर्ड';

  @override
  String get exploreRecipes => 'बढ़ने वाली रेसिपी';

  @override
  String get exploreRecipesSub => 'बढ़ने में मदद करने वाली रेसिपी';

  @override
  String get educationLabel => 'सीखो';

  @override
  String get educationTitle => 'लंबाई बढ़ने\nका विज्ञान';

  @override
  String get educationSubtitle => 'एक्सपर्ट आर्टिकल, रिसर्च और गाइड';

  @override
  String get aiAnalysisLabel => 'बढ़त का विश्लेषण';

  @override
  String get peerCompareLabel => 'हमउम्र से तुलना';

  @override
  String peerCompareText(int topPct) {
    return 'तुम हमउम्र लोगों में टॉप $topPct% में हो';
  }

  @override
  String get notifWaterTitle => '💧 पानी पीना मत भूलो!';

  @override
  String get notifWaterBody =>
      'आज का पानी का लक्ष्य पूरा हुआ? एक गिलास और पियो!';

  @override
  String get notifMorningTitle => '🌅 सुप्रभात! एक्सरसाइज़ का समय';

  @override
  String get notifMorningBody =>
      'सुबह की स्ट्रेचिंग करो! 10 मिनट रीढ़ और पैरों के लिए।';

  @override
  String get notifRoutineTitle => '🔥 अपने रूटीन पूरे करो!';

  @override
  String get notifRoutineBody =>
      'दिन ख़त्म होने से पहले रूटीन देख लो। स्ट्रीक = अनुशासन!';

  @override
  String get notifProteinTitle => '🥚 प्रोटीन का दिन!';

  @override
  String get notifProteinBody =>
      'हफ़्ते की दमदार शुरुआत करो! हर मील में प्रोटीन लो।';

  @override
  String get notifNewWeekTitle => '✨ नया हफ़्ता, नए लक्ष्य!';

  @override
  String get notifNewWeekBody =>
      'इस हफ़्ते रूटीन मत छोड़ो। छोटे कदम, बड़ा फ़र्क़!';

  @override
  String get notifSleepTitle => '😴 सोने का समय!';

  @override
  String get notifSleepBody =>
      'रात 10 से 2 बजे ग्रोथ हार्मोन सबसे ज़्यादा बनता है। फ़ोन रख दो!';

  @override
  String get notifPostureTitle => '🧍 पोस्चर जांच!';

  @override
  String get notifPostureBody =>
      'पीठ सीधी, कंधे पीछे। अच्छा पोस्चर = 2-3 cm का फ़र्क़!';

  @override
  String get notifVitaminDTitle => '☀️ विटामिन D का समय!';

  @override
  String get notifVitaminDBody =>
      '15 मिनट धूप लो! विटामिन D कैल्शियम सोखने में मदद करता है।';

  @override
  String get notifMidweekTitle => '✨ आधा हफ़्ता पूरा!';

  @override
  String get notifMidweekBody =>
      'हफ़्ते के बीच की जांच। बढ़ने में सब्र लगता है, पर नियमित रहने से जीत होती है!';

  @override
  String get notifScreenTitle => '📵 स्क्रीन बंद!';

  @override
  String get notifScreenBody =>
      'सोने से 1 घंटा पहले स्क्रीन नहीं। नीली रोशनी मेलाटोनिन रोकती है!';

  @override
  String get notifJumpTitle => '🦘 जंप का समय!';

  @override
  String get notifJumpBody =>
      'कूदने से हड्डियाँ मज़बूत बनती हैं। 3 x 20 रेप्स आज़माओ!';

  @override
  String get notifCalciumTitle => '🥛 कैल्शियम का समय!';

  @override
  String get notifCalciumBody =>
      'एक गिलास दूध या दही। हड्डियों के लिए कैल्शियम बहुत ज़रूरी है!';

  @override
  String get notifPostureCheckTitle => '🧍 पोस्चर जांच!';

  @override
  String get notifPostureCheckBody =>
      'फ़ोन पर गर्दन मत झुकाओ! सीधे बैठो, सीधे चलो।';

  @override
  String get notifWeekendTitle => '✨ वीकेंड मोटिवेशन';

  @override
  String get notifWeekendBody =>
      'वीकेंड पर भी रूटीन मत छोड़ो! अनुशासन हर दिन का है।';

  @override
  String get notifWeeklyProgressTitle => '📊 साप्ताहिक प्रगति';

  @override
  String get notifWeeklyProgressBody =>
      'हफ़्ता कैसा रहा? अपना ग्रोथ चार्ट देखो!';

  @override
  String get notifMeasureTitle => '📏 इस हफ़्ते का माप!';

  @override
  String get notifMeasureBody =>
      'लंबाई नापो और दर्ज करो! सुबह का माप सबसे सटीक होता है।';

  @override
  String get notifEarlySleepTitle => '😴 जल्दी सोओ!';

  @override
  String get notifEarlySleepBody =>
      'कल सोमवार है! अच्छी नींद से हफ़्ते की दमदार शुरुआत करो।';

  @override
  String get notifStreak3Title => '🔥 3 दिन की स्ट्रीक!';

  @override
  String get notifStreak3Body => 'शानदार शुरुआत! लगातार 3 दिन। अब 7 तक चलो!';

  @override
  String get notifStreak7Title => '🏆 1 हफ़्ते की स्ट्रीक!';

  @override
  String get notifStreak7Body => 'ज़बरदस्त! लगातार 7 दिन सारे रूटीन पूरे!';

  @override
  String get notifStreak14Title => '⭐ 2 हफ़्ते की स्ट्रीक!';

  @override
  String get notifStreak14Body =>
      '14 दिन का अनुशासन! तुम्हारा शरीर बदलने लगा है।';

  @override
  String get notifStreak30Title => '👑 1 महीने की स्ट्रीक!';

  @override
  String get notifStreak30Body => '30 दिन! तुम चैंपियन हो!';

  @override
  String get notifStreak60Title => '🌟 60 दिन की स्ट्रीक!';

  @override
  String get notifStreak60Body => '60 दिन! कमाल की उपलब्धि।';

  @override
  String get notifStreak100Title => '💎 100 दिन! लीजेंड!';

  @override
  String get notifStreak100Body => 'लगातार 100 दिन! तुम लीजेंड बन गए।';

  @override
  String get notifStreakRiskTitle => '⚠️ स्ट्रीक मत टूटने दो!';

  @override
  String notifStreakRiskBody(int streak) {
    return 'तुम्हारी $streak दिन की स्ट्रीक ख़तरे में है! रूटीन पूरे करो।';
  }

  @override
  String get paywallStat1 => 'cm, तुम्हारी संभावित लंबाई लॉक है';

  @override
  String get paywallTitle1 => 'तुम कितने cm\nऔर बढ़ सकते हो?';

  @override
  String get paywallBullet1a =>
      'तुम्हारी जेनेटिक सीमा निकल गई है, देखना चाहोगे?';

  @override
  String get paywallBullet1b => 'तुम्हारी आदतें बढ़ने पर कैसे असर डालती हैं?';

  @override
  String get paywallBullet1c => 'तुम्हारा अपना रोडमैप तैयार है';

  @override
  String get paywallStat2 => 'तुम्हारा अपना रूटीन तैयार है';

  @override
  String get paywallTitle2 => 'तुम्हारा प्लान\nतैयार है';

  @override
  String get paywallBullet2a => 'हर सुबह 8 मिनट, तुम्हारी रीढ़ के लिए';

  @override
  String get paywallBullet2b => 'नींद, पोषण, पानी: सब दर्ज';

  @override
  String get paywallBullet2c => 'हर दिन एक कदम करीब, स्ट्रीक मत तोड़ो';

  @override
  String get paywallStat3 => 'साथ-साथ बदलता ग्राफ़';

  @override
  String get paywallTitle3 => 'अपनी बढ़त\nदेखो';

  @override
  String get paywallBullet3a => 'हर महीने माप: अपनी बढ़त अपनी आँखों से देखो';

  @override
  String get paywallBullet3b => 'पोस्चर जांच से अभी 2 cm पाओ';

  @override
  String get paywallBullet3c => 'प्रोग्रेस फ़ोटो: फ़र्क़ खुद दिखेगा';

  @override
  String get paywallStat4 => 'रोज़ का प्रोग्राम, लेवल बढ़ते हुए';

  @override
  String get paywallTitle4 => 'हर दिन\nज़्यादा मज़बूत';

  @override
  String get paywallBullet4a => 'XP कमाओ, लेवल खोलो: आदतें खेल बन जाती हैं';

  @override
  String get paywallBullet4b => 'जो अपने लक्ष्य तक पहुँचे, वे यहीं से गुज़रे';

  @override
  String get paywallBullet4c => 'अभी शुरू करो, पहला हफ़्ता मुफ़्त';

  @override
  String get paywallRestore => 'पहले की कोई खरीदारी नहीं मिली';

  @override
  String get paywallRestoreNotFound => 'पहले की कोई खरीदारी नहीं मिली';

  @override
  String get paywallPromoCode => 'प्रोमो कोड है?';

  @override
  String get paywallHeightUnit => 'लक्ष्य लंबाई';

  @override
  String get paywallHeightTitle => 'तुम और कितने लंबे हो सकते हो?';

  @override
  String get paywallHeightDesc =>
      'हम तुम्हारे जेनेटिक्स, आदतों और पोस्चर को साथ देखकर साल-दर-साल अनुमान बनाते हैं। कुछ भी तय नहीं है, तुम्हारा हर कदम इसे बदलता है।';

  @override
  String get paywallGrowthUnit => 'इस साल';

  @override
  String get paywallGrowthTitle => 'हम तुम्हारी बढ़त साथ में देखते हैं';

  @override
  String get paywallGrowthDesc =>
      'हर माप तुरंत चार्ट पर आ जाता है। तुम अपनी प्रगति महीने-दर-महीने, सेंटीमीटर-दर-सेंटीमीटर देखते हो।';

  @override
  String get paywallPostureUnit => 'पोस्चर स्कोर';

  @override
  String get paywallPostureTitle => 'तुम्हारे रूटीन की कुंजी पोस्चर है';

  @override
  String get paywallPostureDesc =>
      'सिर, कंधे और कमर की 3 सवालों वाली जांच, और हर एक को ठीक करने वाली एक्सरसाइज़।';

  @override
  String get paywallReportUnit => 'रूटीन पूरे';

  @override
  String get paywallReportTitle => 'हर हफ़्ते साथ में हिसाब';

  @override
  String get paywallReportDesc =>
      'पानी, नींद, रूटीन और स्ट्रीक एक ही स्क्रीन पर। हर हफ़्ते हम साथ में देखते हैं कि कहाँ मज़बूत हो और कहाँ कमी है।';

  @override
  String get paywallNutritionUnit => 'मील रोज़';

  @override
  String get paywallNutritionTitle => 'तुम्हारा पूरा मील प्लान तैयार है';

  @override
  String get paywallNutritionDesc =>
      'नाश्ते से रात के खाने तक पूरा प्लान, प्रोटीन, कैल्शियम, ज़िंक और विटामिन D के हिसाब के साथ।';

  @override
  String get paywallScoreUnit => 'BeTaller स्कोर';

  @override
  String get paywallScoreTitle => 'वह सिस्टम जो तुम्हें आगे बढ़ाता रहता है';

  @override
  String get paywallScoreDesc =>
      'जेनेटिक्स, बढ़त, पोषण, नींद और अनुशासन एक ही स्कोर में मिलते हैं। गिरते ही दिखता है कि कहाँ सुधार चाहिए।';

  @override
  String get paywallPhotosUnit => 'दिखने वाला फ़र्क़';

  @override
  String get paywallPhotosTitle => 'अपना बदलाव फ़ोटो से साबित करो';

  @override
  String get paywallPhotosDesc =>
      'पहले और बाद की तुलना अपने आप बनती है और हर महीने की फ़ोटो तुम्हारी टाइमलाइन पर साथ रहती है।';

  @override
  String get paywallReportStat => '82%';

  @override
  String get journeyIntroTitle => 'चलो तीन कदमों में शुरू करें';

  @override
  String get journeyIntroSubtitle =>
      'हम BeTaller को साथ मिलकर तैयार करते हैं। तुम्हारा अगला कदम इंतज़ार कर रहा है।';

  @override
  String get journeyStep1Title => 'तुम्हारी जानकारी';

  @override
  String get journeyStep1Desc =>
      'हम तुम्हारी लंबाई, उम्र और आदतें लेते हैं, फिर निकालते हैं कि तुम कहाँ तक पहुँच सकते हो।';

  @override
  String get journeyStep2Title => 'ऐप का टूर';

  @override
  String get journeyStep2Desc =>
      'हम हर फ़ीचर दिखाते हैं: वह क्या करता है और उसे कैसे इस्तेमाल करना है।';

  @override
  String get journeyStep3Title => 'अब तुम चलाओ';

  @override
  String get journeyStep3Desc =>
      'तुम अपना रोज़ का रूटीन करते हो और हम तुम्हारी प्रगति पर नज़र रखते हैं।';

  @override
  String get journeyNow => 'अभी';

  @override
  String get journeyDone => 'पूरा';

  @override
  String get journeySoon => 'जल्द';

  @override
  String get tourHomeStreakTitle => 'तुम्हारी स्ट्रीक';

  @override
  String get tourHomeStreakDesc =>
      'जब तक तुम अनुशासन बनाए रखते हो, यह बढ़ती रहती है। एक दिन छूटा तो रीसेट हो जाती है।';

  @override
  String get tourHomeXpTitle => 'तुम्हारा लेवल';

  @override
  String get tourHomeXpDesc =>
      'अनुशासन से मिलने वाले XP से बढ़ता है। रास्ते से मत हटो!';

  @override
  String get tourHomeGoalsTitle => 'आज के लक्ष्य';

  @override
  String get tourHomeGoalsDesc =>
      'आज के रूटीन, काम और पानी का लक्ष्य एक नज़र में, ताकि कुछ न छूटे।';

  @override
  String get tourHomeTrackTitle => 'पानी और नींद का रिकॉर्ड';

  @override
  String get tourHomeTrackDesc =>
      'अपना रोज़ का पानी और नींद यहीं कुछ सेकंड में दर्ज करो।';

  @override
  String get tourPlanTabsTitle => 'तीन टैब: आज, अनुशासन, पोषण';

  @override
  String get tourPlanTabsDesc =>
      'तुम्हारा रोज़ का रूटीन, हफ़्ते का प्रोग्राम और मील प्लान, सब यहीं हैं।';

  @override
  String get tourPlanLevelTitle => 'तुम्हारा अनुशासन स्तर';

  @override
  String get tourPlanLevelDesc =>
      'दिखाता है कि तुम रूटीन कितने नियमित करते हो। बेहतर नतीजों के लिए ऊपर बढ़ो।';

  @override
  String get tourPlanTodayTitle => 'आज का प्लान';

  @override
  String get tourPlanTodayDesc =>
      'स्ट्रीक बढ़ाने के लिए रोज़ के रूटीन यहाँ टिक करो।';

  @override
  String get tourPlanTodayListTitle => 'आज के तुम्हारे रूटीन';

  @override
  String get tourPlanTodayListDesc =>
      'जैसे-जैसे करो, टिक करते जाओ। पूरी जानकारी के लिए रूटीन पर टैप करो।';

  @override
  String get tourPlanWeekGoalsTitle => 'इस हफ़्ते';

  @override
  String get tourPlanWeekGoalsDesc =>
      'पूरे दिन, वर्कआउट और इस हफ़्ते का माप, ज़रूरी वाला भी।';

  @override
  String get tourPlanMonthGoalsTitle => 'इस महीने';

  @override
  String get tourPlanMonthGoalsDesc =>
      'प्रोग्रेस फ़ोटो, पोस्चर जांच और इस महीने के माप: इन्हें छोड़ना नहीं चाहिए।';

  @override
  String get tourProgressHeightTitle => 'तुम्हारी अभी की लंबाई';

  @override
  String get tourProgressHeightDesc =>
      'तुम्हारी अभी की लंबाई और कुल बढ़त दिखाता है। नया माप यहीं से जोड़ो।';

  @override
  String get tourProgressPhotosTitle => 'प्रोग्रेस फ़ोटो';

  @override
  String get tourProgressPhotosDesc => 'नियमित फ़ोटो लेकर अपना बदलाव देखो।';

  @override
  String get tourProgressPostureTitle => 'पोस्चर जांच';

  @override
  String get tourProgressPostureDesc =>
      'फ़ोटो से अपना पोस्चर जांचो और जानो किस पर काम करना है।';

  @override
  String get tourAnalysisScoreTitle => 'तुम्हारा BeTaller स्कोर';

  @override
  String get tourAnalysisScoreDesc =>
      'तुम्हारा कुल स्कोर: जेनेटिक्स, बढ़ने की रफ़्तार, पोषण और नींद से बना।';

  @override
  String get tourAnalysisPredictionTitle => 'तुम्हारी लंबाई का अनुमान';

  @override
  String get tourAnalysisPredictionDesc =>
      'तुम्हारी अनुमानित आख़िरी लंबाई और साल-दर-साल का रास्ता दिखाता है।';

  @override
  String get tourAnalysisPeerTitle => 'हमउम्र से तुलना';

  @override
  String get tourAnalysisPeerDesc =>
      'देखो तुम कहाँ हो और अपनी उम्र के लोगों से तुलना करो।';

  @override
  String get tourHomeGoalsRoutinesTitle => 'तुम्हारे रूटीन';

  @override
  String get tourHomeGoalsRoutinesDesc =>
      'देखो आज कितने एक्सरसाइज़ रूटीन बाकी हैं।';

  @override
  String get tourHomeGoalsChallengesTitle => 'तुम्हारे काम';

  @override
  String get tourHomeGoalsChallengesDesc =>
      'अपनी सक्रिय चुनौतियों की प्रगति यहीं देखो।';

  @override
  String get tourHomeGoalsWaterTitle => 'तुम्हारा पानी का लक्ष्य';

  @override
  String get tourHomeGoalsWaterDesc =>
      'देखो तुम रोज़ के पानी के लक्ष्य के कितने करीब हो।';

  @override
  String get tourHomeReminderTitle => 'तुम्हारा अगला रिमाइंडर';

  @override
  String get tourHomeReminderDesc =>
      'देखो अगला रिमाइंडर कब आएगा, और यहीं से उसे बदलो।';

  @override
  String get tourHomeChallengesTitle => 'तुम्हारी चुनौतियाँ';

  @override
  String get tourHomeChallengesDesc =>
      'ज़्यादा XP कमाने के लिए चुनौतियाँ पूरी करो।';

  @override
  String get tourHomeGrowthTitle => 'तुम्हारी बढ़त की स्थिति';

  @override
  String get tourHomeGrowthDesc =>
      'देखो कुल कितने बढ़े, पिछला माप क्या था और कितने माप दर्ज किए।';

  @override
  String get tourHomeExploreTitle => 'और देखो';

  @override
  String get tourHomeExploreDesc =>
      'पोषण गाइड, रेसिपी और बहुत कुछ यहाँ तुम्हारा इंतज़ार कर रहा है।';

  @override
  String get tourPlanProgramHeaderTitle => 'तुम्हारा 70 दिन का प्रोग्राम';

  @override
  String get tourPlanProgramHeaderDesc =>
      'इस रिंग में अपनी कुल प्रगति, लेवल और दिन देखो।';

  @override
  String get tourPlanProgramLevelsTitle => 'लेवल';

  @override
  String get tourPlanProgramLevelsDesc =>
      'देखो तुम 10 में से किस लेवल पर हो और कौन से अभी लॉक हैं।';

  @override
  String get tourPlanNutritionHeaderTitle => 'तुम्हारी पोषण प्रगति';

  @override
  String get tourPlanNutritionHeaderDesc =>
      'देखो आज के कितने पोषण रूटीन पूरे हुए।';

  @override
  String get tourPlanNutritionFirstTitle => 'पोषण रूटीन';

  @override
  String get tourPlanNutritionFirstDesc =>
      'बढ़ने में मदद करने वाली खाने की आदतें यहाँ टिक करो।';

  @override
  String get tourProgressChartTitle => 'ग्रोथ कर्व';

  @override
  String get tourProgressChartDesc =>
      'अपने पिछले माप चार्ट पर देखो और जानो कि तुम कहाँ जा रहे हो।';

  @override
  String get tourProgressReportTitle => 'साप्ताहिक रिपोर्ट';

  @override
  String get tourProgressReportDesc => 'अपने हफ़्ते की प्रगति की रिपोर्ट देखो।';

  @override
  String get tourProgressHistoryTitle => 'तुम्हारे पिछले माप';

  @override
  String get tourProgressHistoryDesc =>
      'अपना दर्ज किया हर माप टाइमलाइन पर देखो।';

  @override
  String get tourAnalysisRadarTitle => 'तुम्हारा संतुलन चार्ट';

  @override
  String get tourAnalysisRadarDesc =>
      'जेनेटिक्स, बढ़ने की रफ़्तार, पोषण, नींद और अनुशासन का संतुलन रडार चार्ट पर देखो और अपनी सबसे कमज़ोर कड़ी जानो।';

  @override
  String get tourAnalysisDailyNeedsTitle => 'तुम्हारी रोज़ की ज़रूरत';

  @override
  String get tourAnalysisDailyNeedsDesc =>
      'अपनी लंबाई और वज़न के हिसाब से रोज़ का प्रोटीन, कैलोरी, नींद और पानी देखो।';

  @override
  String get journeyDataDoneTitle => 'पहला कदम पूरा';

  @override
  String get journeyDataDoneSubtitle =>
      'तुम्हारी जानकारी और संभावित लंबाई तैयार है। अब ऐप का टूर।';

  @override
  String get journeyContinue => 'जारी रखो';

  @override
  String get journeyEnterApp => 'ऐप खोलो';

  @override
  String get journeyProgressLabel => 'शुरुआत';

  @override
  String get journeyTourDoneTitle => 'BeTaller में तुम्हारा स्वागत है!';

  @override
  String get journeyTourDoneSubtitle =>
      'तुमने तीनों कदम पूरे कर लिए। अब तुम्हारी बारी है: अपना पहला रूटीन पूरा करके शुरुआत करो।';

  @override
  String get journeyViewPlansButton => 'शुरू करने के लिए प्लान देखो';

  @override
  String get paywallRestoreLabel => 'खरीदारी रीस्टोर करो';

  @override
  String get paywallYearly => 'सालाना';

  @override
  String get paywallBestValue => 'सबसे फ़ायदेमंद';

  @override
  String paywallSavePercent(String percent) {
    return '$percent% बचाओ';
  }

  @override
  String paywallPerWeek(String price) {
    return '$price/हफ़्ता';
  }

  @override
  String paywallPerMonth(String price) {
    return '$price/महीना';
  }

  @override
  String paywallPerYear(String price) {
    return '$price/साल';
  }

  @override
  String get paywallMonthly => 'महीने का';

  @override
  String get paywallWeekly => 'हफ़्ते का';

  @override
  String get paywallFreeTrial => '3 दिन मुफ़्त';

  @override
  String get paywallLoadError => 'प्लान लोड नहीं हुए, फिर कोशिश करो';

  @override
  String get paywallCtaAlt => 'जारी रखो';

  @override
  String get paywallTrialDisclaimer =>
      '3 दिन मुफ़्त · फिर अपने आप रिन्यू · कभी भी रद्द करो';

  @override
  String get paywallYearlyDisclaimer =>
      'हर साल अपने आप रिन्यू · कभी भी रद्द करो';

  @override
  String paywallTrialThenWeekly(String days, String price) {
    return '$days दिन मुफ़्त, फिर $price/हफ़्ता · कभी भी रद्द करो';
  }

  @override
  String paywallTrialThenMonthly(String days, String price) {
    return '$days दिन मुफ़्त, फिर $price/महीना · कभी भी रद्द करो';
  }

  @override
  String paywallTrialThenYearly(String days, String price) {
    return '$days दिन मुफ़्त, फिर $price/साल · कभी भी रद्द करो';
  }

  @override
  String get paywallRenewsWeekly =>
      'हर हफ़्ते अपने आप रिन्यू · कभी भी रद्द करो';

  @override
  String get paywallRenewsMonthly =>
      'हर महीने अपने आप रिन्यू · कभी भी रद्द करो';

  @override
  String get resultCardTitle => 'बड़े होने पर तुम्हारी अनुमानित लंबाई';

  @override
  String resultRange(String min, String max) {
    return 'संभावित दायरा: $min से $max';
  }

  @override
  String resultPercentile(String percent) {
    return 'तुम अपनी उम्र के $percent% लोगों से लंबे हो';
  }

  @override
  String resultGrowthLeft(String amount) {
    return 'अनुमान से बाकी बढ़त: $amount';
  }

  @override
  String get resultFootnote =>
      'अनुमान तुम्हारे माता-पिता की लंबाई और ग्रोथ चार्ट के डेटा पर आधारित है। यह डॉक्टरी सलाह नहीं है।';

  @override
  String get postureCheckTitle => 'पोस्चर की जल्दी जांच';

  @override
  String get postureCheckIntro =>
      'एड़ी, कूल्हे और कंधों की हड्डियाँ दीवार से सटाकर खड़े हो, फिर तीन सवालों के जवाब दो। तुम्हारा स्कोर जवाबों से बनता है; फ़ोटो पहले और बाद की तुलना के लिए रखी जाती है।';

  @override
  String get postureQHead =>
      'क्या ठुड्डी उठाए बिना तुम्हारे सिर का पिछला हिस्सा दीवार को छूता है?';

  @override
  String get postureQHeadA1 => 'हाँ, आसानी से';

  @override
  String get postureQHeadA2 => 'सिर्फ़ पीछे धकेलने पर';

  @override
  String get postureQHeadA3 => 'नहीं, बीच में जगह रहती है';

  @override
  String get postureQShoulders =>
      'साइड फ़ोटो में तुम्हारे कंधे कानों के मुकाबले कहाँ हैं?';

  @override
  String get postureQShouldersA1 => 'कानों की सीध में';

  @override
  String get postureQShouldersA2 => 'थोड़ा आगे';

  @override
  String get postureQShouldersA3 => 'साफ़ तौर पर आगे झुके हुए';

  @override
  String get postureQLowerBack => 'कमर के पीछे अपना हाथ डालो। कितनी जगह है?';

  @override
  String get postureQLowerBackA1 => 'बस सपाट हाथ जाता है';

  @override
  String get postureQLowerBackA2 => 'बिल्कुल जगह नहीं';

  @override
  String get postureQLowerBackA3 => 'मुट्ठी चली जाती है';

  @override
  String get postureCheckSave => 'मेरा स्कोर देखो';

  @override
  String get postureCheckNote => 'यह खुद की जांच है, डॉक्टरी जांच नहीं।';

  @override
  String get paywallTester => 'टेस्टर';

  @override
  String get introTag1 => 'अनुमान';

  @override
  String get introTag2 => 'बढ़त';

  @override
  String get introTag3 => 'रिकॉर्ड';

  @override
  String get introTag4 => 'लेवल और इनाम';

  @override
  String get introTag5 => 'साथी';

  @override
  String get introTitle1 => 'जानो कि तुम\nकितने लंबे हो सकते हो';

  @override
  String get introSubtitle1 =>
      'जेनेटिक्स, उम्र और आदतों से\nहम निकालते हैं कि तुम कहाँ तक पहुँचोगे।';

  @override
  String get introTitle2 => 'हर दिन\nएक कदम ऊँचे';

  @override
  String get introSubtitle2 =>
      'अपने एक्सरसाइज़ और मील प्लान के साथ\nजितना बढ़ सकते हो, बढ़ो।';

  @override
  String get introTitle3 => 'हर सेंटीमीटर\nपर नज़र रखो';

  @override
  String get introSubtitle3 =>
      'हर महीने नापकर देखो\nकि असली प्रगति कैसे होती है।';

  @override
  String get introTitle4 => 'लेवल बढ़ाओ,\nइनाम पाओ';

  @override
  String get introSubtitle4 =>
      '70 दिन के प्रोग्राम पूरे करो,\nXP कमाओ और नए लेवल खोलो।';

  @override
  String get introTitle5 => 'हज़ारों लोग पहले ही\nलंबे हो चुके हैं';

  @override
  String get introSubtitle5 => 'उन लोगों से जुड़ो\nजो अपने लक्ष्य तक पहुँचे।';

  @override
  String get criticalWindow => 'यही सही समय है';

  @override
  String get heightPotentialFading => 'तुम कितने लंबे हो सकते हो,';

  @override
  String get fadingAway => 'इसका सच';

  @override
  String get painHookDesc =>
      'सही आदतों के बिना हर बीतते दिन सेंटीमीटर हमेशा के लिए खो जाते हैं। पर इसे अभी भी बदला जा सकता है।';

  @override
  String get painGeneticTitle => 'जेनेटिक्स ही सब कुछ नहीं है';

  @override
  String get painGeneticDesc =>
      'जेनेटिक्स 60% तय करती है, बाकी 40% तुम तय करते हो। BeTaller ठीक उसी 40% के लिए है।';

  @override
  String get painGeneticTag => 'विश्लेषण';

  @override
  String get painSleepTitle => 'अपनी नींद सुधारो';

  @override
  String get painSleepDesc =>
      'हर रात सही नींद ग्रोथ हार्मोन को 70% तक बढ़ा सकती है। नींद का हिसाब BeTaller रखता है, तुम बस सोओ।';

  @override
  String get painSleepTag => 'ट्रैकिंग';

  @override
  String get painPostureTitle => 'पोस्चर से अभी सेंटीमीटर पाओ';

  @override
  String get painPostureDesc =>
      'सही पोस्चर तुरंत 1.5-3 cm जोड़ सकता है। BeTaller का रोज़ का पोस्चर रूटीन कुछ हफ़्तों में इसे आदत बना देता है।';

  @override
  String get painPostureTag => 'पोस्चर';

  @override
  String get painExerciseTitle => 'तुम्हारा अपना एक्सरसाइज़ प्लान तैयार है';

  @override
  String get painExerciseDesc =>
      'सुबह की स्ट्रेचिंग, लटकना, रीढ़ के रूटीन: BeTaller ने सब तुम्हारे लिए तैयार करके समय पर रख दिया है। रोज़ बस 8-12 मिनट।';

  @override
  String get painExerciseTag => 'रूटीन';

  @override
  String get painNutritionTitle => 'तुम्हारा खाना सीधे बढ़त पर असर डालता है';

  @override
  String get painNutritionDesc =>
      'प्रोटीन, कैल्शियम, विटामिन D: BeTaller हर दिन याद दिलाता है कि कौन सा पोषक तत्व कब लेना है।';

  @override
  String get painNutritionTag => 'पोषण';

  @override
  String get painTrackingTitle => 'अपनी बढ़त अपनी आँखों से देखो';

  @override
  String get painTrackingDesc =>
      'हर महीने माप, प्रोग्रेस फ़ोटो, ग्रोथ चार्ट: अपना हर बढ़ा हुआ सेंटीमीटर देखो।';

  @override
  String get painTrackingTag => 'प्रगति';

  @override
  String get selectYourGender => 'तुम लड़के हो या लड़की?';

  @override
  String get onboardingPredictSubtitle =>
      'इससे हम तुम्हारी संभावित लंबाई का अनुमान लगाएँगे और तुम्हारा प्लान बनाएँगे।';

  @override
  String get other => 'अन्य';

  @override
  String get whenWereYouBorn => 'तुम्हारा जन्म कब हुआ था?';

  @override
  String get heightAndWeight => 'लंबाई और वज़न';

  @override
  String get parentsHeight => 'माता-पिता की लंबाई';

  @override
  String get weeklyWorkout => 'हफ़्ते के वर्कआउट';

  @override
  String get workoutsPerWeek => 'हफ़्ते में कितने वर्कआउट';

  @override
  String get whatsYourEthnicity => 'तुम किस मूल के हो?';

  @override
  String get whiteCaucasian => 'श्वेत / कॉकेशियन';

  @override
  String get blackAfricanAmerican => 'अश्वेत / अफ्रीकी-अमेरिकी';

  @override
  String get hispanicLatino => 'हिस्पैनिक / लातीनी';

  @override
  String get asian => 'एशियाई';

  @override
  String get middleEasternIndigenous => 'मध्य पूर्वी / मूल निवासी';

  @override
  String get dontWantToAnswer => 'जवाब नहीं देना';

  @override
  String get footSizeLabel => 'जूते का साइज़';

  @override
  String get selectYourSize => 'अपना साइज़ चुनो';

  @override
  String get whatsYourDreamHeight => 'तुम्हारे सपनों की लंबाई क्या है?';

  @override
  String get dreamHeightCalcSubtitle =>
      'तुम्हारे जवाबों से हम बताएँगे कि यह लंबाई पाना कितना संभव है।';

  @override
  String get dreamHeightLabel => 'सपनों की लंबाई';

  @override
  String get sleepQuestion => 'तुम हर रात कितने\nघंटे सोते हो?';

  @override
  String get thousandsSucceeded => 'हज़ारों लोग\nकामयाब हुए';

  @override
  String get youCanToo => 'तुम भी कर सकते हो';

  @override
  String get yearsOld => 'साल';

  @override
  String get verifiedLabel => 'सत्यापित';

  @override
  String get scientificData => 'वैज्ञानिक डेटा';

  @override
  String get longTermResults => 'BeTaller के नतीजे\nलंबे समय तक रहते हैं';

  @override
  String get longTermResultsSubtitle =>
      'बुरी आदतों की वजह से कई लोग अपनी पूरी लंबाई तक नहीं पहुँच पाते।';

  @override
  String get yourFinalHeight => 'तुम्हारी आख़िरी लंबाई';

  @override
  String get badHabitsLegend => 'बुरी आदतें';

  @override
  String get optimizedLegend => 'सही आदतें';

  @override
  String get chartFact1Pct => '30%';

  @override
  String get chartFact1Desc => 'आदतों से लंबाई\nबदली जा सकती है';

  @override
  String get chartFact2Pct => '9-10 घं';

  @override
  String get chartFact2Desc => 'सही नींद ग्रोथ हार्मोन\nबढ़ाती है';

  @override
  String get chartFact3Pct => '3 cm';

  @override
  String get chartFact3Desc => 'पोस्चर सुधारकर\nपा सकते हो';

  @override
  String get didYouKnow => 'क्या तुम जानते हो?';

  @override
  String get didYouKnowFact1 =>
      'रोज़ की आदतें तुम्हारी लंबाई के 30% पर असर डालती हैं';

  @override
  String get didYouKnowFact2 => 'रीढ़ का दबाव 1.5-3 cm लंबाई छीन लेता है';

  @override
  String get didYouKnowFact3 => 'नींद की कमी HGH को 70% तक घटा देती है';

  @override
  String get transformJourneyBegins => 'तुम्हारे बदलाव का\nसफ़र शुरू होता है';

  @override
  String get transformJourneySubtitle =>
      'एक पूरा प्रोग्राम जो कदम-दर-कदम\nसेहत के साथ बढ़ने में मदद करता है।';

  @override
  String get week1Label => '1 हफ़्ता';

  @override
  String get week1Title => 'हफ़्ता 1';

  @override
  String get week1Desc => 'रीढ़ सीध में आती है, पोस्चर सुधरता है';

  @override
  String get month1Label => '1माह';

  @override
  String get month1Title => 'महीना 1';

  @override
  String get month1Desc => 'पहले दिखने वाले सेंटीमीटर, नींद बेहतर होती है';

  @override
  String get month3Label => '3माह';

  @override
  String get month3Title => 'महीना 3';

  @override
  String get month3Desc => 'औसतन +1.5–2.5 cm बढ़त, मांसपेशियाँ बनती हैं';

  @override
  String get month6Label => '6माह';

  @override
  String get month6Title => 'महीना 6';

  @override
  String get month6Desc => 'पूरी संभावित लंबाई तक पहुँचो, नई लंबाई के साथ जियो';

  @override
  String get reachYourGoal => 'अपने लक्ष्य तक पहुँचो';

  @override
  String get journeyBullet1 => 'जितना बढ़ सकते हो, उतना बढ़ो';

  @override
  String get journeyBullet2 => 'अपनी नई लंबाई के साथ जीना शुरू करो';

  @override
  String get journeyBullet3 => 'अपनी कामयाबी की कहानी लिखो';

  @override
  String get unlockButton => 'सब अनलॉक करो';

  @override
  String get dreamHeightOdds => 'सपनों की लंबाई की\nसंभावना';

  @override
  String get growthCompleteLabel => 'बढ़त\nपूरी';

  @override
  String get tallerThanPct => 'अपनी उम्र के 76.7% से लंबे';

  @override
  String get levelNovice => 'नया खिलाड़ी';

  @override
  String get levelBuilder => 'बिल्डर';

  @override
  String get levelGrinder => 'मेहनती';

  @override
  String get levelWarrior => 'योद्धा';

  @override
  String get levelGodTier => 'गॉड लेवल';

  @override
  String get levelDesc0 => 'अपनी नींव बनाओ';

  @override
  String get levelDesc1 => 'बढ़त तेज़ करो';

  @override
  String get levelDesc2 => 'ट्रेनिंग बढ़ाओ';

  @override
  String get levelDesc3 => 'अपनी हदें तोड़ो';

  @override
  String get levelDesc4 => 'मेहनत बिना कुछ नहीं';

  @override
  String get levelDesc5 => 'चैंपियन वाली सोच';

  @override
  String get levelDesc6 => 'एलीट परफ़ॉर्मेंस';

  @override
  String get levelDesc7 => 'अपने शरीर के मास्टर बनो';

  @override
  String get levelDesc8 => 'लीजेंड वाला अनुशासन';

  @override
  String get levelDesc9 => 'पूरी क्षमता';

  @override
  String levelLabel(int level) {
    return 'लेवल $level';
  }

  @override
  String daysLeftProgram(int days) {
    return 'तुम्हारे प्रोग्राम में $days दिन बाकी';
  }

  @override
  String get tapLabel => 'टैप करो';

  @override
  String kcalPer100g(int calories) {
    return '$calories kcal / 100g';
  }

  @override
  String get dayShort => 'दिन';

  @override
  String get legendShort => 'छोटा';

  @override
  String get legendBelowAvg => 'औसत से नीचे';

  @override
  String get legendAverage => 'औसत';

  @override
  String get legendTall => 'लंबा';

  @override
  String get legendVeryTall => 'बहुत लंबा';

  @override
  String get pctBottom5 => 'सबसे नीचे के 5%';

  @override
  String get pctBottom25 => 'सबसे नीचे के 25%';

  @override
  String get pctMedian => 'बीच में';

  @override
  String get pctTop25 => 'टॉप 25%';

  @override
  String get pctTop5 => 'टॉप 5%';

  @override
  String get fallingBehind => 'पीछे रह रहे हो';

  @override
  String readTimeMinutes(int minutes) {
    return '$minutes मिनट';
  }

  @override
  String get inThisArticle => 'इस आर्टिकल में';

  @override
  String get nextArticle => 'अगला आर्टिकल';

  @override
  String get purchaseUnavailable => 'खरीदारी पूरी नहीं हुई। फिर कोशिश करो।';

  @override
  String get viewPlan => 'प्लान देखो';

  @override
  String get viewPlanSubtitle => 'अपने सब्सक्रिप्शन की जानकारी देखो';

  @override
  String predictionConfidenceHint(String percent) {
    return 'लंबाई के माप जोड़ने से अनुमान $percent% तक पहुँचता है';
  }

  @override
  String get paywallSlideHomeTitle => 'तुम्हारा दिन, एक स्क्रीन';

  @override
  String get paywallSlideHomeCaption =>
      'रूटीन, पानी, नींद: तीन रिंग पूरी करनी हैं।';

  @override
  String get paywallSlideProgressTitle => 'हर सेंटीमीटर देखो';

  @override
  String get paywallSlideProgressCaption => 'हर माप तुरंत ग्राफ़ पर आ जाता है।';

  @override
  String get paywallSlideAnalysisTitle => 'पाँच पैमाने, एक आकार';

  @override
  String get paywallSlideAnalysisCaption =>
      'रडार तुम्हारी सबसे कमज़ोर कड़ी बताता है।';

  @override
  String get paywallSlidePotentialTitle => 'जानो कहाँ तक पहुँच सकते हो';

  @override
  String get paywallSlidePotentialCaption =>
      'देखो तुम अपने हमउम्र लोगों में कहाँ हो।';

  @override
  String get paywallSlideDisciplineTitle => 'स्ट्रीक मत तोड़ो';

  @override
  String get paywallSlideDisciplineCaption =>
      'हर दिन तुम्हारा लेवल ऊपर ले जाता है।';

  @override
  String get paywallSlideRemindersTitle => 'सही समय पर याद दिलाना';

  @override
  String get paywallSlideRemindersCaption => 'समय तय करो, बाकी ऐप संभालेगा।';

  @override
  String get paywallSlidePostureTitle => 'अपना पोस्चर सुधारो';

  @override
  String get paywallSlidePostureCaption =>
      'एक साइड फ़ोटो, खुद की छोटी जांच, एक साफ़ रूटीन।';

  @override
  String paywallTrialHeadline(String days) {
    return '$days दिन मुफ़्त';
  }

  @override
  String paywallTrialThen(String price) {
    return 'फिर $price · कभी भी रद्द करो';
  }

  @override
  String paywallYearlyBilled(String price) {
    return '$price / साल · कभी भी रद्द करो';
  }

  @override
  String get obBedtimeTitle => 'तुम आमतौर पर कितने बजे सोते हो?';

  @override
  String get obBedtimeSubtitle => 'नींद का रिमाइंडर इसी समय के हिसाब से लगेगा।';

  @override
  String get obWorkoutTimeTitle => 'तुम कितने बजे वर्कआउट करते हो?';

  @override
  String get obWorkoutTimeSubtitle => 'ताकि वर्कआउट का रिमाइंडर ठीक समय पर आए।';

  @override
  String get obMealsTitle => 'दिन में कितने मील?';

  @override
  String get obMealsSubtitle => 'समय पर टैप करके उसे अपने हिसाब से बदलो।';

  @override
  String obMealsCount(String count) {
    return '$count मील';
  }

  @override
  String obMealLabel(String n) {
    return 'मील $n';
  }

  @override
  String get obProteinTitle => 'दिन में कितने ग्राम प्रोटीन लेते हो?';

  @override
  String get obProteinSubtitle => 'मोटा अंदाज़ा काफ़ी है। प्लान उसी पर बनेगा।';

  @override
  String get obCaloriesTitle => 'दिन में औसतन कितनी कैलोरी लेते हो?';

  @override
  String get obCaloriesSubtitle =>
      'अंदाज़ा काफ़ी है, बाद में साथ मिलकर ठीक कर लेंगे।';

  @override
  String get obNotSure => 'मुझे ठीक से पता नहीं';

  @override
  String get silNow => 'अभी';

  @override
  String get silPotential => 'संभावित';

  @override
  String get chartMeasured => 'तुम्हारे माप';

  @override
  String chartPotential(String height) {
    return 'संभावित $height';
  }

  @override
  String chartDream(String height) {
    return 'तुम्हारा लक्ष्य $height';
  }

  @override
  String get targetsTitle => 'आज, तुम्हारे लिए';

  @override
  String get targetsSubtitle =>
      'तुम्हारी उम्र, वज़न और ट्रेनिंग से निकाला गया।';

  @override
  String get targetProtein => 'प्रोटीन';

  @override
  String get targetCalcium => 'कैल्शियम';

  @override
  String get targetVitaminD => 'विटामिन D';

  @override
  String get targetWater => 'पानी';

  @override
  String get targetSleep => 'नींद';

  @override
  String get targetMove => 'ट्रेनिंग';

  @override
  String targetPerMeal(String g) {
    return 'हर मील में $g g';
  }

  @override
  String get unitHours => 'घं';

  @override
  String get unitMinutes => 'मिनट';

  @override
  String get planStrength => 'ताकत';

  @override
  String get planJump => 'जंप और स्प्रिंट';

  @override
  String get planMobility => 'स्ट्रेचिंग';

  @override
  String get planSport => 'खेल';

  @override
  String get planPosture => 'पोस्चर';

  @override
  String get planRest => 'आराम';

  @override
  String planWeekTitle(int days) {
    return 'तुम्हारा हफ़्ता: $days ट्रेनिंग दिन';
  }

  @override
  String get planPreviewTitle => 'तुम्हारा प्लान तैयार है';

  @override
  String planPreviewTraining(int days) {
    return 'हफ़्ते में $days दिन ट्रेनिंग, बढ़ने के लिए बनी';
  }

  @override
  String planPreviewProtein(int grams) {
    return 'रोज़ $grams g प्रोटीन, सभी मील में बाँटकर';
  }

  @override
  String planPreviewSleep(String hours) {
    return '$hours घंटे नींद, सोने के रिमाइंडर के साथ';
  }

  @override
  String nTrainTitle(String plan, int minutes) {
    return 'आज: $plan · $minutes मिनट';
  }

  @override
  String get nRestTitle => 'आज आराम का दिन';

  @override
  String get nRestBody =>
      'दस मिनट स्ट्रेचिंग काफ़ी है। आराम भी प्लान का हिस्सा है।';

  @override
  String nProteinTitle(int grams) {
    return 'आज का प्रोटीन लक्ष्य: $grams g';
  }

  @override
  String nProteinBody(int grams) {
    return 'हर मील में लगभग $grams g: अंडे, दही, चिकन, दाल।';
  }

  @override
  String nWaterTitle(String liters) {
    return 'पानी का लक्ष्य: $liters';
  }

  @override
  String get nWaterBody => 'अभी एक गिलास पियो और आज के लक्ष्य पर बने रहो।';

  @override
  String get nSleepTitle => 'सोने का समय';

  @override
  String nSleepBody(String hours) {
    return 'तुम्हारा लक्ष्य $hours घंटे है। स्क्रीन बंद, रोशनी कम।';
  }

  @override
  String nMeasureBody(String potential) {
    return 'तुम्हारी संभावित लंबाई: $potential। सुबह नापो और चार्ट बढ़ता देखो।';
  }

  @override
  String get nTrialDay1Title => 'तुम्हारा प्लान इंतज़ार कर रहा है';

  @override
  String nTrialDay1Body(String plan, int minutes) {
    return 'आज: $plan, $minutes मिनट। अपनी लंबाई दर्ज करो ताकि चार्ट शुरू हो।';
  }

  @override
  String get nTrialEndTitle => 'तुम्हारा मुफ़्त ट्रायल कल ख़त्म होगा';

  @override
  String nTrialEndBody(String price) {
    return 'इसके बाद यह $price पर जारी रहेगा। तुम्हारा प्लान और प्रगति दोनों हाल में सेव रहेंगे।';
  }

  @override
  String get trophyContinue => 'चलते रहो';

  @override
  String get guideSteps => 'कदम-दर-कदम';

  @override
  String get guideMistakes => 'आम गलतियाँ';

  @override
  String get guideTip => 'सलाह';

  @override
  String get homeHeroTitle => 'तुम्हारी लंबाई और तुम कहाँ तक पहुँच सकते हो';

  @override
  String homeHeroGap(String cm) {
    return 'अभी $cm और बाकी';
  }

  @override
  String get anSubtitle =>
      'तुम्हारा स्कोर, उसे क्या बढ़ाता है, और तुम किस ओर जा रहे हो';

  @override
  String get anScoreLabel => 'BeTaller स्कोर';

  @override
  String get anTierStarting => 'शुरुआत';

  @override
  String get anTierBuilding => 'बन रहा है';

  @override
  String get anTierRising => 'ऊपर जा रहा है';

  @override
  String get anTierStrong => 'मज़बूत';

  @override
  String get anTierPeak => 'शिखर';

  @override
  String anTrendUp(int n) {
    return 'पिछले हफ़्ते से +$n';
  }

  @override
  String anTrendDown(int n) {
    return 'पिछले हफ़्ते से -$n';
  }

  @override
  String get anTrendFlat => 'पिछले हफ़्ते जितना';

  @override
  String get anTrendFirst => 'तुम्हारा साप्ताहिक ट्रेंड अगले हफ़्ते शुरू होगा';

  @override
  String anNextTier(int n, String tier) {
    return '$tier तक $n अंक';
  }

  @override
  String get anTopTier => 'सबसे ऊपर का स्तर। इसे बनाए रखो';

  @override
  String anCoverage(int n, int total) {
    return '$total में से $n संकेतों पर आधारित';
  }

  @override
  String get anNoScoreTitle => 'अभी डेटा कम है';

  @override
  String get anNoScoreBody =>
      'आज अपनी नींद, थोड़ा पानी या एक वर्कआउट दर्ज करो, तुम्हारा पहला स्कोर दिखेगा।';

  @override
  String get anFastestWin => 'सबसे तेज़ फ़ायदा';

  @override
  String get anBreakdownTitle => 'तुम्हारा स्कोर किससे बनता है';

  @override
  String get anBreakdownHint =>
      'हर संकेत को तुम्हारे अपने डेटा से 0 से 100 तक अंक मिलते हैं। प्रतिशत बताता है कि वह कितना गिना जाता है।';

  @override
  String anWeight(int n) {
    return '$n%';
  }

  @override
  String get anNoData => 'अभी कोई डेटा नहीं';

  @override
  String get anNotCounted => 'गिना नहीं जाता';

  @override
  String get anFTraining => 'ट्रेनिंग';

  @override
  String get anFConsistency => 'नियमितता';

  @override
  String get anFSleep => 'नींद';

  @override
  String get anFHydration => 'पानी';

  @override
  String get anFNutrition => 'पोषण';

  @override
  String get anFPosture => 'पोस्चर';

  @override
  String get anFMeasuring => 'माप';

  @override
  String get anFGrowth => 'बढ़ने की रफ़्तार';

  @override
  String get anFHeadroom => 'बढ़ने की गुंजाइश';

  @override
  String anBTraining(int done, int planned) {
    return 'पिछले 7 दिनों में $planned तय ट्रेनिंग दिनों में से $done';
  }

  @override
  String get anBTrainingNone =>
      'तुम्हारे ट्रेनिंग वाले दिनों को साप्ताहिक प्लान से मिलाता है।';

  @override
  String anBConsistency(int streak, int active, int days) {
    return '$streak दिन की स्ट्रीक, $days में से $active दिन आधा प्लान पूरा';
  }

  @override
  String get anBConsistencyNone =>
      'तुम्हारी स्ट्रीक और वे दिन गिनता है जब तुम कम से कम आधा प्लान पूरा करते हो।';

  @override
  String anBSleep(String hours, String target, int days) {
    return 'औसतन हर रात $hours घंटे, लक्ष्य $target घंटे, $days रातें दर्ज';
  }

  @override
  String get anBSleepNone => 'पिछले 7 दिनों में कोई नींद दर्ज नहीं।';

  @override
  String anBHydration(String litres, String target, int days) {
    return 'औसतन रोज़ $litres, लक्ष्य $target, $days दिन दर्ज';
  }

  @override
  String get anBHydrationNone => 'पिछले 7 दिनों में कोई पानी दर्ज नहीं।';

  @override
  String anBNutrition(int done, int planned) {
    return 'पिछले 7 दिनों में $planned पोषण आदतों में से $done पूरी';
  }

  @override
  String get anBNutritionNone =>
      'तुम्हारे प्लान की प्रोटीन, कैल्शियम, ज़िंक और विटामिन D आदतें गिनता है।';

  @override
  String anBPosture(int raw, int days) {
    return 'दीवार पर पोस्चर जांच $raw/100, $days दिन पहले';
  }

  @override
  String anBPostureToday(int raw) {
    return 'दीवार पर पोस्चर जांच $raw/100, आज';
  }

  @override
  String get anBPostureNone => 'अभी कोई पोस्चर जांच नहीं।';

  @override
  String anBMeasuring(int days) {
    return 'आख़िरी माप $days दिन पहले';
  }

  @override
  String get anBMeasuringToday => 'आज नापा';

  @override
  String get anBMeasuringNone => 'अभी कोई माप नहीं।';

  @override
  String anBGrowth(String v, String e) {
    return 'साल में $v, तुम्हारी उम्र में आम $e';
  }

  @override
  String get anBGrowthNone => 'करीब छह महीने के अंतर पर दो माप चाहिए।';

  @override
  String get anBGrowthAdult =>
      'ग्रोथ प्लेट आमतौर पर 21 तक बंद हो जाती हैं, इसलिए तुम्हारे स्कोर में बढ़ने की रफ़्तार नहीं गिनी जाती।';

  @override
  String anBHeadroom(String cm) {
    return 'आज और तुम्हारी संभावित लंबाई के बीच $cm';
  }

  @override
  String get anATraining => 'आज की ट्रेनिंग शुरू करो';

  @override
  String get anAConsistency => 'आज का आधा प्लान पूरा करो';

  @override
  String get anASleepLog => 'कल रात की नींद दर्ज करो';

  @override
  String anASleep(String target) {
    return 'आज रात $target घंटे सोओ';
  }

  @override
  String get anAHydrationLog => 'एक गिलास पानी दर्ज करो';

  @override
  String anAHydration(String left) {
    return 'आज $left और पियो';
  }

  @override
  String get anAHydrationDone => 'आज का लक्ष्य पूरा। कल भी ऐसे ही';

  @override
  String get anANutrition => 'आज की पोषण आदतें पूरी करो';

  @override
  String get anAPostureFirst => '1 मिनट की पोस्चर जांच करो';

  @override
  String get anAPostureRedo => 'पोस्चर जांच दोबारा करो';

  @override
  String get anAPostureKeep => 'रोज़ का पोस्चर रूटीन जारी रखो';

  @override
  String get anAMeasure => 'अभी अपनी लंबाई नापो';

  @override
  String get anAMeasureKeep => 'अगले हफ़्ते फिर नापो';

  @override
  String anAGrowthWait(int days) {
    return '$days दिन बाद फिर नापो';
  }

  @override
  String get anAGrowth => 'नज़र रखने के लिए हर 2 हफ़्ते में नापो';

  @override
  String get anAHeadroom => 'अपनी संभावित लंबाई देखो';

  @override
  String get anPotentialTitle => 'तुम्हारी संभावित लंबाई';

  @override
  String get anPotentialLabel => 'बड़े होने पर अनुमानित लंबाई';

  @override
  String anPotentialToGo(String cm) {
    return '+$cm बाकी';
  }

  @override
  String get anPotentialReached => 'तुम अपनी अनुमानित लंबाई तक पहुँच गए';

  @override
  String get anPotentialNote =>
      'पूरे ऐप में यही एक नंबर। यह सिर्फ़ ऊपर जाता है।';

  @override
  String anDreamLine(String h) {
    return 'तुम्हारा लक्ष्य: $h';
  }

  @override
  String get anSourcesTitle => 'ये सेंटीमीटर कहाँ से आते हैं';

  @override
  String get anSourcesGenes => 'जीन और उम्र';

  @override
  String get anSourcesHabits => 'नींद, खाना, ट्रेनिंग';

  @override
  String get anSourcesPosture => 'पोस्चर';

  @override
  String get anPctTitle => 'तुम्हारी उम्र के हिसाब से लंबाई';

  @override
  String anPctValue(int p) {
    return 'अपनी उम्र के $p% लोगों से लंबे';
  }

  @override
  String get anPctBasis => 'अमेरिकी CDC ग्रोथ चार्ट, वही उम्र और लिंग';

  @override
  String get anPctMore => 'पूरी तुलना';

  @override
  String get anNeedsBasis => 'तुम्हारी उम्र, वज़न और ट्रेनिंग से निकाला गया';

  @override
  String get anCalcium => 'कैल्शियम';

  @override
  String get anVitaminD => 'विटामिन D';

  @override
  String get anMovement => 'हलचल';

  @override
  String get anUnitMin => 'मिनट';

  @override
  String get anUnitHours => 'घंटे';

  @override
  String get anPerDay => 'रोज़';

  @override
  String get anPerNight => 'हर रात';

  @override
  String get anUnlockScoreTitle => 'तुम्हारा पूरा BeTaller स्कोर';

  @override
  String get anUnlockScoreBody =>
      'स्कोर, उसके पीछे के नौ संकेत और आगे क्या करना है।';

  @override
  String get anUnlockSourcesTitle => 'देखो तुम्हारे सेंटीमीटर कहाँ से आते हैं';

  @override
  String get anUnlockNeedsTitle => 'तुम्हारी रोज़ की ज़रूरत, तुम्हारे हिसाब से';

  @override
  String get anUnlockCta => 'अनलॉक करो';

  @override
  String get anFlowResultTitle => 'तुम्हारे चार्ट में सेव हो गया';

  @override
  String get anFlowResultBody =>
      'तुम्हारी पिछली लंबाइयाँ अब उसी लाइन पर हैं जिस पर तुम्हारे माप और संभावित लंबाई हैं।';

  @override
  String get anFlowOpenAnalysis => 'अपना विश्लेषण खोलो';

  @override
  String anTopPct(int p) {
    return 'टॉप $p%';
  }

  @override
  String get anNeedsTitle => 'तुम्हारी रोज़ की ज़रूरत';

  @override
  String get pgUnlockPro => 'Pro से अनलॉक करो';

  @override
  String get pgPhotosLockedTitle => 'अपना बदलाव देखो';

  @override
  String get pgPhotosLockedBody =>
      'हर दो हफ़्ते अपनी लंबाई के साथ एक फ़ोटो सेव करो और किन्हीं दो की स्लाइडर से तुलना करो।';

  @override
  String get pgTransformationTitle => 'तुम्हारा बदलाव';

  @override
  String get pgHeightChange => 'लंबाई में बदलाव';

  @override
  String get pgDaysApart => 'दिनों का अंतर';

  @override
  String pgCompareMeaningGrew(String delta, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days दिन',
    );
    return 'इन दो फ़ोटो के बीच $delta, $_temp0 के अंतर पर।';
  }

  @override
  String pgCompareMeaningSame(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days दिन',
    );
    return 'वही लंबाई, $_temp0 के अंतर पर। पहले पोस्चर और शरीर बदलता है, लंबाई महीनों में बढ़ती है।';
  }

  @override
  String get pgModeSlider => 'स्लाइडर';

  @override
  String get pgModeSideBySide => 'साथ-साथ';

  @override
  String get pgDragToReveal => 'तुलना के लिए खींचो';

  @override
  String get pgOnePhotoTitle => 'तुम्हारी पहले वाली फ़ोटो सेव है';

  @override
  String pgOnePhotoBody(String date) {
    return 'पहली तुलना देखने के लिए अगली फ़ोटो $date को उसी पोज़ में लो।';
  }

  @override
  String get pgEmptyTitle => 'अपना बदलाव शुरू करो';

  @override
  String get pgEmptyBody =>
      'हर दो हफ़्ते एक फ़ोटो, वही पोज़, वही जगह, साथ में तुम्हारी लंबाई। कुछ महीनों में तुम दिन 1 और आज के बीच स्लाइड कर पाओगे।';

  @override
  String get pgTakeFirstPhoto => 'अपनी पहली फ़ोटो लो';

  @override
  String get pgPhotoDueNow => 'नई फ़ोटो का समय';

  @override
  String pgNextPhotoOn(String date) {
    return 'अगली फ़ोटो $date';
  }

  @override
  String pgDayN(int n) {
    return 'दिन $n';
  }

  @override
  String get pgNewPhoto => 'नई फ़ोटो';

  @override
  String get pgGuideTitle => 'हर बार वही पोज़';

  @override
  String get pgGuideSubtitle =>
      'फ़ोटो की तुलना तभी ठीक होती है जब वे एक ही तरह से ली जाएँ।';

  @override
  String get pgGuideGhost =>
      'तुम्हारी पिछली फ़ोटो हल्की दिख रही है। खुद को उसके साथ मिलाओ।';

  @override
  String get pgGuideStep1 => '2 मीटर दूर खड़े हो, फ़ोन सीने की ऊँचाई पर';

  @override
  String get pgGuideStep2 => 'कैमरे की ओर मुँह, पैर मिले हुए, हाथ ढीले';

  @override
  String get pgGuideStep3 => 'वही जगह, वही रोशनी, फ़िट कपड़े';

  @override
  String get pgGuideDistance => '2 m';

  @override
  String get pgChestHeight => 'सीने की ऊँचाई';

  @override
  String get pgTakePhoto => 'फ़ोटो लो';

  @override
  String get pgFromGallery => 'गैलरी से चुनो';

  @override
  String get pgChoosePhoto => 'एक फ़ोटो चुनो';

  @override
  String get pgPostureTitle => 'पोस्चर जांच';

  @override
  String get pgPostureLockedTitle => 'अपने कमज़ोर हिस्से ढूँढो';

  @override
  String get pgPostureLockedBody =>
      'सिर, कंधे और कमर को स्कोर दो, हर एक के लिए दो एक्सरसाइज़ पाओ और हफ़्ते-दर-हफ़्ते स्कोर देखो।';

  @override
  String get pgAreaHead => 'सिर';

  @override
  String get pgAreaShoulders => 'कंधे';

  @override
  String get pgAreaLowerBack => 'कमर';

  @override
  String get pgHeadMeaning0 =>
      'तुम्हारा सिर ठीक कंधों के ऊपर है। रोज़ थोड़े अभ्यास से इसे वहीं रखो।';

  @override
  String get pgHeadMeaning1 =>
      'ढीले खड़े होने पर तुम्हारा सिर आगे खिसक जाता है। ज़्यादा फ़ोन चलाने से यह आम है और जल्दी सुधरता है।';

  @override
  String get pgHeadMeaning2 =>
      'तुम्हारा सिर कंधों से आगे रहता है। पहले इसे ठीक करो: इससे तुम हर फ़ोटो में छोटे दिखते हो।';

  @override
  String get pgShouldersMeaning0 =>
      'कंधे कानों की सीध में हैं। तुम्हारी ऊपरी पीठ अपना काम कर रही है।';

  @override
  String get pgShouldersMeaning1 =>
      'कंधे थोड़े आगे हैं। जकड़ी छाती उन्हें अंदर खींचती है; छाती खोलने से वे वापस आते हैं।';

  @override
  String get pgShouldersMeaning2 =>
      'कंधे गोल हैं। ऊपरी पीठ आगे झुकती है, जिससे खड़े होने पर लंबाई कम दिखती है।';

  @override
  String get pgLowerBackMeaning0 =>
      'सही घुमाव। तुम्हारे कूल्हे और कोर रीढ़ को सही जगह पर रखते हैं।';

  @override
  String get pgLowerBackMeaning1 =>
      'कमर सपाट है। हल्का पीछे झुकना और मोबिलिटी सही घुमाव वापस लाते हैं।';

  @override
  String get pgLowerBackMeaning2 =>
      'कमर में ज़्यादा घुमाव है। जकड़े हिप फ़्लेक्सर्स पेल्विस को आगे झुकाते हैं; उन्हें स्ट्रेच करना और मज़बूत कोर इसे संतुलित करता है।';

  @override
  String get pgLegacyMeaning =>
      'यह पुराने वर्शन में सेव हुआ था, जिसमें ये सवाल नहीं थे। इस हिस्से की सलाह के लिए फिर जांचो।';

  @override
  String get pgHowItWorks => 'जांच कैसे होती है';

  @override
  String get pgYourPosture => 'तुम्हारा पोस्चर';

  @override
  String pgCheckedOn(String date) {
    return '$date को जांचा';
  }

  @override
  String get pgOutOf100 => '100 में से';

  @override
  String get pgAllAreasGood => 'तीनों हिस्से अच्छे हैं। इन्हें ऐसा ही रखो।';

  @override
  String pgStartWith(String area) {
    return 'यहाँ से शुरू करो: $area';
  }

  @override
  String pgVsLastCheck(String delta) {
    return 'पिछली जांच से $delta';
  }

  @override
  String get pgStatusGood => 'अच्छा';

  @override
  String get pgStatusFair => 'बेहतर हो सकता है';

  @override
  String get pgStatusFix => 'पहले इसे सुधारो';

  @override
  String get pgKeepItWith => 'बनाए रखने के लिए';

  @override
  String get pgFixItWith => 'सुधारने के लिए';

  @override
  String get pgRetakeNow => 'साप्ताहिक जांच का समय';

  @override
  String pgRetakeIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'अगली जांच $n दिन में',
      one: 'अगली जांच कल',
    );
    return '$_temp0';
  }

  @override
  String get pgRetakeBodyDue =>
      'वही दीवार, वही तीन सवाल। हर हफ़्ते की जांच बताती है कि एक्सरसाइज़ काम कर रही हैं या नहीं।';

  @override
  String pgRetakeBodyWait(String date) {
    return '$date तक ऊपर की एक्सरसाइज़ करो, फिर जांचकर देखो कि असर हुआ या नहीं।';
  }

  @override
  String get pgRetakeCheck => 'फिर जांचो';

  @override
  String get pgRetakeAnyway => 'अभी फिर जांचो';

  @override
  String get pgHistoryTitle => 'तुम्हारे स्कोर';

  @override
  String pgSinceFirst(String delta) {
    return 'पहली से $delta';
  }

  @override
  String get pgHistoryOne =>
      'यह तुम्हारी पहली जांच है। 7 दिन बाद फिर जांचो, तुम्हारी लाइन यहीं से शुरू होगी।';

  @override
  String get pgPostureIntroTitle => 'तुम कितने सीधे खड़े होते हो?';

  @override
  String get pgPostureIntroBody =>
      'दीवार के सहारे तीन सवाल, करीब एक मिनट। तुम्हें एक स्कोर और हर कमज़ोर हिस्से के लिए दो एक्सरसाइज़ मिलेंगी।';

  @override
  String get pgPostureStep1 =>
      'एड़ी, कूल्हे और कंधों की हड्डियाँ दीवार से सटाकर खड़े हो।';

  @override
  String get pgPostureStep2 =>
      'साइड से पूरे शरीर की फ़ोटो लो, ताकि बाद में देख सको।';

  @override
  String get pgPostureStep3 =>
      'तीन सवालों के सच्चे जवाब दो। तुम्हारा स्कोर इन्हीं से बनता है।';

  @override
  String get pgPostureStep4 => 'हफ़्ते में एक बार, दिन के उसी समय दोबारा करो।';

  @override
  String get pgStartCheck => 'पोस्चर जांच शुरू करो';

  @override
  String pgWeekRange(String start, String end) {
    return '$start से $end';
  }

  @override
  String get pgGradeGreat => 'चैंपियन वाला हफ़्ता';

  @override
  String get pgGradeGood => 'दमदार हफ़्ता';

  @override
  String get pgGradeOk => 'शुरुआत हो रही है';

  @override
  String get pgGradeStart => 'नई शुरुआत';

  @override
  String get pgTopWeek => 'टॉप हफ़्ता';

  @override
  String pgVsLastWeek(String delta) {
    return 'पिछले हफ़्ते से $delta';
  }

  @override
  String get pgDaysCompleted => 'पूरे प्लान वाले दिन';

  @override
  String get pgDayStreak => 'दिन लगातार';

  @override
  String pgBestDay(String day) {
    return 'सबसे अच्छा: $day';
  }

  @override
  String get pgNextWeekFocus => 'अगले हफ़्ते का ध्यान';

  @override
  String pgFocusPlan(int n, int done) {
    return '$n दिन पूरा प्लान करो। इस हफ़्ते तुमने $done दिन किया।';
  }

  @override
  String pgFocusWorkouts(int n, int done) {
    return '$n ट्रेनिंग सेशन करो। इस हफ़्ते तुमने $done किए।';
  }

  @override
  String get pgFocusMeasure =>
      'एक बार लंबाई नापो: सुबह, नंगे पैर, उसी जगह। असली बदलाव ऐसे ही दिखता है।';

  @override
  String pgFocusKeepDay(String day) {
    return 'सारे लक्ष्य पूरे। अब $day को भी पूरा दिन बनाओ।';
  }

  @override
  String get pgFocusKeep =>
      'सारे लक्ष्य पूरे और हर दिन पूरा। वही प्लान, वही रफ़्तार।';

  @override
  String get pgHeightThisWeek => 'इस हफ़्ते की लंबाई';

  @override
  String pgHeightNow(String height) {
    return 'अभी $height';
  }

  @override
  String get pgNoMeasurementWeek => 'इस हफ़्ते अभी कोई माप नहीं';

  @override
  String get pgFirstMeasurement => 'तुम्हारा पहला माप';

  @override
  String pgStartedAt(String height) {
    return 'शुरुआत $height';
  }

  @override
  String pgPotentialAt(String height) {
    return 'संभावित $height';
  }

  @override
  String pgToPotential(String cm) {
    return 'तुम्हारी संभावित लंबाई तक $cm बाकी।';
  }

  @override
  String get pgPotentialReached =>
      'तुम अपनी संभावित लंबाई पर हो। पोस्चर पर काम करके अब भी और लंबे दिख सकते हो।';

  @override
  String get pgHabitsToday => 'आज दर्ज';

  @override
  String plWorkoutMeta(int moves, int minutes) {
    return '$moves एक्सरसाइज़ · $minutes मिनट';
  }

  @override
  String plDoneCount(int done, int total) {
    return '$done/$total पूरे';
  }

  @override
  String get plStartWorkout => 'वर्कआउट शुरू करो';

  @override
  String get plContinueWorkout => 'वर्कआउट जारी रखो';

  @override
  String get plWorkoutDoneToday => 'आज का वर्कआउट पूरा';

  @override
  String get plTraining => 'ट्रेनिंग';

  @override
  String get plHabits => 'रोज़ की आदतें';

  @override
  String get plRestDayNote =>
      'हल्का दिन: एक छोटा योग सेशन तुम्हें कल के लिए लचीला रखता है।';

  @override
  String plDoseReps(int sets, int reps) {
    return '$sets x $reps रेप्स';
  }

  @override
  String plDoseSeconds(int sets, int seconds) {
    return '$sets x $seconds सेकंड';
  }

  @override
  String plDoseSecondsSide(int sets, int seconds) {
    return '$sets x $seconds सेकंड, हर साइड';
  }

  @override
  String plDoseMinutes(int minutes) {
    return '$minutes मिनट';
  }

  @override
  String plHabitProtein(int grams) {
    return '$grams g, सभी मील में बाँटकर';
  }

  @override
  String plHabitWater(String liters) {
    return 'दिन भर में $liters';
  }

  @override
  String plHabitSleep(String hours) {
    return 'आज रात $hours घंटे';
  }

  @override
  String get plYourRoutines => 'तुम्हारे रूटीन';

  @override
  String get plNewRoutine => 'नया रूटीन';

  @override
  String get plCustomEmpty => 'अपना खुद का रूटीन बनाओ और रोज़ यहाँ टिक करो।';

  @override
  String plDeleteRoutineQ(String name) {
    return '\"$name\" हटाना है?';
  }

  @override
  String get plHoldToDelete => 'हटाने के लिए रूटीन को दबाकर रखो।';

  @override
  String plSetOf(int current, int total) {
    return 'सेट $current / $total';
  }

  @override
  String get plRest => 'आराम';

  @override
  String get plStartSet => 'सेट शुरू करो';

  @override
  String get plSetDone => 'सेट पूरा';

  @override
  String get plSkipRest => 'आराम छोड़ो';

  @override
  String get plNextMove => 'अगली एक्सरसाइज़';

  @override
  String get plSkipMove => 'छोड़ो';

  @override
  String plUpNext(String name) {
    return 'अगला: $name';
  }

  @override
  String get plLastMove => 'आख़िरी एक्सरसाइज़';

  @override
  String get plWorkoutComplete => 'वर्कआउट पूरा';

  @override
  String plWorkoutSummary(int moves, int minutes) {
    return 'करीब $minutes मिनट में $moves एक्सरसाइज़। हर सेशन मायने रखता है।';
  }

  @override
  String get plEachSide => 'हर साइड';

  @override
  String get plMoveDone => 'एक्सरसाइज़ पूरी';

  @override
  String plRepsBig(int reps) {
    return '$reps रेप्स';
  }

  @override
  String get plSessionHint =>
      'अपनी रफ़्तार से करो, ख़त्म होने पर \"हो गया\" दबाओ।';

  @override
  String plProgramDayOf(int day, int total) {
    return 'दिन $day / $total';
  }

  @override
  String get plTodayStep => 'आज का कदम';

  @override
  String get plTickToComplete => 'दिन पूरा करने के लिए हर एक्सरसाइज़ टिक करो';

  @override
  String plNextDayTomorrow(int day) {
    return 'दिन $day कल खुलेगा। आराम भी बढ़ने का हिस्सा है।';
  }

  @override
  String plNextLevelIn(int days, int level) {
    return 'लेवल $level तक $days दिन';
  }

  @override
  String get plProgramFinished =>
      'सारे 70 दिन पूरे। तुमने प्रोग्राम ख़त्म कर लिया।';

  @override
  String plDayCompleteToast(int day) {
    return 'दिन $day पूरा';
  }

  @override
  String get plLevelWeek => 'इस लेवल का हफ़्ता';

  @override
  String get plProgressionTitle => 'यह कैसे मुश्किल होता है';

  @override
  String get plNow => 'अभी';

  @override
  String plLevelN(int n) {
    return 'लेवल $n';
  }

  @override
  String get plUnlockProgram => '70 दिन का प्रोग्राम अनलॉक करो';

  @override
  String get plProgramPitch =>
      '10 लेवल, हर हफ़्ते एक। हर लेवल होल्ड में सेकंड, जंप में रेप्स और तैयार होने पर एक सेट जोड़ता है।';

  @override
  String plDayLocked(int day) {
    return 'पहले दिन $day पूरा करो';
  }

  @override
  String plCurrentDay(int day) {
    return 'दिन $day';
  }

  @override
  String get plTodaysTargets => 'आज के तुम्हारे लक्ष्य';

  @override
  String get plTargetsBasis => 'तुम्हारी उम्र, वज़न और ट्रेनिंग से निकाले गए';

  @override
  String plProteinSplit(int meals, int grams) {
    return '$meals मील x $grams g';
  }

  @override
  String get plZinc => 'ज़िंक';

  @override
  String get plMagnesium => 'मैग्नीशियम';

  @override
  String get plEnergy => 'ऊर्जा';

  @override
  String get plChecklist => 'आज की चेकलिस्ट';

  @override
  String plCheckProtein(int grams) {
    return 'प्रोटीन $grams g';
  }

  @override
  String plCheckCalcium(String mg) {
    return 'कैल्शियम $mg mg';
  }

  @override
  String plCheckVitaminD(String iu) {
    return 'विटामिन D $iu IU';
  }

  @override
  String plCheckWater(String liters) {
    return 'पानी $liters';
  }

  @override
  String plFromMeals(String amount) {
    return 'टिक किए मील से $amount';
  }

  @override
  String get plVitaminDNote =>
      'दोपहर की 15 मिनट धूप बाँहों और चेहरे पर, या डॉक्टर की सलाह से सप्लीमेंट';

  @override
  String plWaterLogged(String liters) {
    return 'अब तक $liters दर्ज';
  }

  @override
  String get plMealPlan => 'तुम्हारा मील प्लान';

  @override
  String get plMealPlanSub =>
      'असली खाना, असली ग्राम, तुम्हारे लक्ष्यों के हिसाब से';

  @override
  String get plSnack => 'स्नैक';

  @override
  String plMealSum(int protein, String calcium, String kcal) {
    return '$protein g प्रोटीन · $calcium mg कैल्शियम · $kcal kcal';
  }

  @override
  String plMealGoal(int grams) {
    return 'लक्ष्य $grams g';
  }

  @override
  String get plMarkEaten => 'खा लिया मार्क करो';

  @override
  String get plEaten => 'खा लिया';

  @override
  String get plPlanTotal => 'दिन का कुल';

  @override
  String plFillEnergy(String planKcal, String kcal) {
    return 'ये मील तुम्हारी $kcal kcal में से करीब $planKcal देते हैं। बाकी फल, सब्ज़ी, रोटी या चावल से पूरा करो।';
  }

  @override
  String get plWeeklyMenu => 'हफ़्ते का मेन्यू';

  @override
  String get plWeeklyMenuSub => 'हर दिन अलग थाली, वही लक्ष्य';

  @override
  String get plUnlockMenu => 'पूरा हफ़्ते का मेन्यू अनलॉक करो';

  @override
  String get plRecipes => 'रेसिपी';

  @override
  String get plRecipesSub => 'जल्दी बनने वाली हाई प्रोटीन डिश';

  @override
  String get plNutritionGuide => 'पोषण गाइड';

  @override
  String get plNutritionGuideSub => 'पोषक तत्व, खाना और सप्लीमेंट';

  @override
  String plPieces(int n) {
    return '$n पीस';
  }

  @override
  String get plFoodOats => 'ओट्स';

  @override
  String get plFoodMilk => 'दूध';

  @override
  String get plFoodBanana => 'केला';

  @override
  String get plFoodWalnuts => 'अखरोट';

  @override
  String get plFoodGreekYogurt => 'ग्रीक योगर्ट';

  @override
  String get plFoodYogurt => 'दही';

  @override
  String get plFoodEggs => 'अंडे';

  @override
  String get plFoodBread => 'होल व्हीट ब्रेड';

  @override
  String get plFoodWhiteCheese => 'फ़ेटा चीज़';

  @override
  String get plFoodHardCheese => 'चेडर चीज़';

  @override
  String get plFoodSalad => 'टमाटर खीरा सलाद';

  @override
  String get plFoodOrange => 'संतरा';

  @override
  String get plFoodPeanutButter => 'पीनट बटर';

  @override
  String get plFoodSpinach => 'पालक';

  @override
  String get plFoodCottageCheese => 'कॉटेज चीज़';

  @override
  String get plFoodChicken => 'चिकन ब्रेस्ट';

  @override
  String get plFoodBulgur => 'बल्गर';

  @override
  String get plFoodAyran => 'छाछ';

  @override
  String get plFoodTuna => 'टूना (डिब्बाबंद)';

  @override
  String get plFoodPasta => 'पास्ता';

  @override
  String get plFoodBeef => 'लीन बीफ़';

  @override
  String get plFoodRice => 'चावल';

  @override
  String get plFoodChickpeas => 'छोले';

  @override
  String get plFoodSalmon => 'सैल्मन';

  @override
  String get plFoodBroccoli => 'ब्रोकली';

  @override
  String get plFoodPotato => 'आलू';

  @override
  String get plFoodLentils => 'दाल';

  @override
  String get plFoodSardines => 'सार्डिन';

  @override
  String get plFoodAlmonds => 'बादाम';

  @override
  String get plFoodKefir => 'केफ़िर';

  @override
  String get plFoodPumpkinSeeds => 'कद्दू के बीज';

  @override
  String get wtCoffee => 'कॉफ़ी';

  @override
  String get wtTea => 'चाय';

  @override
  String get wtCola => 'कोला';

  @override
  String get wtEnergyDrink => 'एनर्जी ड्रिंक';

  @override
  String get crCustomBadge => 'अपनी';

  @override
  String get crNameHint => 'जैसे: सुबह का पावर स्ट्रेच';

  @override
  String get crDoseHint => 'जैसे: 3x10 रेप्स या 3x30 सेकंड';

  @override
  String get paywallLifetime => 'लाइफ़टाइम';

  @override
  String paywallOnce(String price) {
    return '$price एक बार';
  }

  @override
  String get paywallLifetimeBadge => 'कोई सब्सक्रिप्शन नहीं';

  @override
  String get paywallLifetimeDisclaimer =>
      'एक बार का भुगतान · कोई सब्सक्रिप्शन नहीं, कुछ भी रिन्यू नहीं होता';

  @override
  String get pwSlidePotentialTitle => 'देखो कहाँ तक पहुँच सकते हो';

  @override
  String get pwSlidePotentialCaption =>
      'तुम्हारी उम्र, तुम्हारी लंबाई और माता-पिता की लंबाई से निकाला गया।';

  @override
  String get pwSlideTodayTitle => 'हर दिन का प्लान';

  @override
  String get pwSlideTodayCaption => 'वीडियो गाइड के साथ रोज़ के छोटे वर्कआउट।';

  @override
  String get pwSlideProgramTitle => '70 दिन, 10 लेवल';

  @override
  String get pwSlideProgramCaption =>
      'हर हफ़्ते एक्सरसाइज़ थोड़ी और मुश्किल होती जाती है।';

  @override
  String get pwSlideNutritionTitle => 'बढ़ने के लिए खाओ';

  @override
  String get pwSlideNutritionCaption =>
      'तुम्हारे लिए रोज़ के प्रोटीन, कैल्शियम और विटामिन D के लक्ष्य।';

  @override
  String get pwSlideChartTitle => 'अपना ग्राफ़ ऊपर जाते देखो';

  @override
  String get pwSlideChartCaption =>
      'हर माप तुम्हारी संभावित लंबाई की राह में जुड़ता है।';

  @override
  String get pwSlideScoreTitle => 'तुम्हारी आदतों का एक स्कोर';

  @override
  String get pwSlideScoreCaption => 'देखो पहले कौन-सी आदत सुधारनी है।';

  @override
  String get pwSlidePostureTitle => 'आज से सीधे खड़े हो';

  @override
  String get pwSlidePostureCaption =>
      'पोस्चर की जल्दी जांच, और उसे ठीक करने वाली एक्सरसाइज़।';

  @override
  String get pwExample => 'उदाहरण';

  @override
  String pwYouLine(String now, String potential) {
    return 'तुम: $now → संभावित $potential';
  }

  @override
  String pwExampleLine(String now, String potential) {
    return 'उदाहरण: $now → संभावित $potential';
  }

  @override
  String get tv3NewEyebrow => 'नया क्या है';

  @override
  String get tv3NewTitle => 'BeTaller में बड़ा अपडेट आया है';

  @override
  String get tv3NewDesc =>
      'नया प्लान, नया प्रोग्राम, नया लुक। देखो क्या नया है।';

  @override
  String get tv3PotentialTitle => 'तुम यहाँ तक पहुँच सकते हो';

  @override
  String get tv3PotentialDesc =>
      'आज की तुम्हारी लंबाई और जहाँ तक तुम पहुँच सकते हो। प्लान यह फ़ासला कम करता है।';

  @override
  String get tv3TodayTitle => 'आज का प्लान';

  @override
  String tv3TodayDesc(String button) {
    return 'आज के लिए एक छोटा वर्कआउट। $button पर टैप करो और साथ चलो।';
  }

  @override
  String get tv3ProgramTitle => '70 दिन का अनुशासन';

  @override
  String get tv3ProgramDesc =>
      '10 लेवल में हर दिन एक कदम। हर दिन पिछले दिन पर बनता है।';

  @override
  String get tv3NutritionTitle => 'तुम्हारे रोज़ के लक्ष्य';

  @override
  String get tv3NutritionDesc =>
      'प्रोटीन, कैल्शियम, विटामिन D और पानी, तुम्हारे शरीर के हिसाब से।';

  @override
  String get tv3ChartTitle => 'अपना ग्राफ़ देखो';

  @override
  String get tv3ChartDesc =>
      'हर एक-दो हफ़्ते में नापो और अपनी लाइन को संभावित लंबाई की ओर बढ़ते देखो।';

  @override
  String get tv3ScoreTitle => 'तुम्हारा BeTaller स्कोर';

  @override
  String get tv3ScoreDesc =>
      'एक नंबर जो बताता है कि तुम कैसा कर रहे हो। पहले सबसे कमज़ोर हिस्सा सुधारो।';

  @override
  String get tv3Next => 'आगे';

  @override
  String get tv3ShowMe => 'दिखाओ';

  @override
  String get tv3Done => 'चलो शुरू करें';

  @override
  String get obWhyTitle => 'तुम्हें लंबाई क्यों बढ़ानी है?';

  @override
  String get obWhySubtitle => 'जो भी सही लगे, सब चुनो। प्लान इसी से शुरू होगा।';

  @override
  String get obWhyConfidence => 'खुद पर ज़्यादा भरोसा';

  @override
  String get obWhyImpression => 'पहली मुलाकात में बेहतर असर छोड़ना';

  @override
  String get obWhySports => 'खेल में बेहतर करना';

  @override
  String get obWhyClothes => 'कपड़े बेहतर फिट हों';

  @override
  String get obWhyPhotos => 'फ़ोटो में बेहतर दिखना';

  @override
  String get obWhyPotential => 'बस जानना है कि कितना लंबा हो सकता हूँ';

  @override
  String get obTriedTitle => 'क्या तुमने पहले कोई और लंबाई वाला ऐप आज़माया है?';

  @override
  String get obTriedSubtitle =>
      'कोई जवाब गलत नहीं है। इससे हम तुम्हें दिखा पाएँगे कि यहाँ क्या अलग है।';

  @override
  String get obTriedStopped => 'हाँ, पर छोड़ दिया';

  @override
  String get obTriedStill => 'हाँ, एक अभी भी इस्तेमाल में है';

  @override
  String get obTriedFirst => 'नहीं, यह मेरा पहला है';

  @override
  String get obTriedStoppedTitle => 'सिर्फ़ एक नंबर से तुम आगे नहीं बढ़ते';

  @override
  String get obTriedStoppedBody =>
      'ज़्यादातर ऐप तुम्हें बस एक नंबर देते हैं। BeTaller उसे रोज़ का प्लान बनाता है जिसे तुम टिक कर सको, और रिमाइंडर तुम्हारे समय पर आते हैं।';

  @override
  String get obTriedStillTitle => 'जो काम आ रहा है, उसे मत छोड़ो';

  @override
  String get obTriedStillBody =>
      'BeTaller रोज़ का हिस्सा जोड़ता है: तुम्हारे अपने जवाबों से बना प्लान, जिसे तुम एक-एक कदम टिक कर सको।';

  @override
  String get obTriedFirstTitle => 'शुरुआत के लिए सही जगह';

  @override
  String get obTriedFirstBody =>
      'यहाँ तुम्हें सिर्फ़ एक नंबर नहीं मिलेगा। BeTaller तुम्हारे जवाबों को रोज़ के प्लान में बदलता है जिसे तुम टिक कर सको।';

  @override
  String get obTriedCardTitle => 'हर दिन तुम ये टिक करोगे';

  @override
  String get obTriedItem1 => 'तुम्हारे हफ़्ते के हिसाब से एक छोटा वर्कआउट';

  @override
  String get obTriedItem2 => 'तुम्हारा प्रोटीन लक्ष्य';

  @override
  String get obTriedItem3 => 'समय पर सोना';

  @override
  String get obBlockTitle => 'तुम्हें क्या रोकता है?';

  @override
  String get obBlockSubtitle =>
      'जो भी सही लगे, सब चुनो। तुम्हारा प्लान इन्हीं के हिसाब से बनेगा।';

  @override
  String get obBlockForget => 'याद नहीं रहता';

  @override
  String get obBlockTime => 'समय कम पड़ता है';

  @override
  String get obBlockExercises => 'पता नहीं कौन-सी एक्सरसाइज़ करूँ';

  @override
  String get obBlockMotivation => 'मोटिवेशन चला जाता है';

  @override
  String get obBlockBedtime => 'रात को देर से सोना';

  @override
  String get obBlockMeals => 'मील छूट जाते हैं';

  @override
  String get obFirstTitle => 'लंबाई बढ़ने पर सबसे पहले क्या करोगे?';

  @override
  String get obFirstSubtitle => 'सोचकर देखो। यही तुम्हारा लक्ष्य है।';

  @override
  String get obFirstWardrobe => 'नए कपड़े लेना';

  @override
  String get obFirstMuscle => 'मसल्स बनाना';

  @override
  String get obFirstPhotos => 'ज़्यादा फ़ोटो पोस्ट करना';

  @override
  String get obFirstTeam => 'किसी टीम का ट्रायल देना';

  @override
  String get obFirstFeelGood => 'कुछ ख़ास नहीं, बस अच्छा महसूस करना';

  @override
  String get obBuiltChip => 'तुम्हारे लिए बना';

  @override
  String get obBuiltTitle => 'तुम्हारा प्लान, बिल्कुल तुम्हारे हिसाब से';

  @override
  String get obBuiltReason => 'तुम्हारी वजह';

  @override
  String get obBuiltGoal => 'लक्ष्य';

  @override
  String get obBuiltWhen => 'वहाँ पहुँचकर';

  @override
  String get obBuiltBlockers => 'तुम्हारी रुकावटें, और उनका हल';

  @override
  String get obFixForget => 'तुम्हारे चुने समय पर रिमाइंडर';

  @override
  String get obFixTime => 'छोटे सेशन, ज़्यादातर करीब 15 मिनट के';

  @override
  String get obFixExercises => 'वीडियो के साथ एक्सरसाइज़, कदम-दर-कदम';

  @override
  String get obFixMotivation => 'स्ट्रीक और लेवल जो तुम्हें चलते रखें';

  @override
  String get obFixBedtime => 'नींद का लक्ष्य और सोने से पहले रिमाइंडर';

  @override
  String get obFixMeals => 'प्रोटीन का लक्ष्य और मील प्लान';

  @override
  String get obNotifTitle => 'BeTaller तुम्हें सही समय पर याद दिलाता है';

  @override
  String get obNotifSubtitle =>
      'तुम्हारे बताए समय के हिसाब से। इन्हें कभी भी बदल सकते हो।';

  @override
  String get obNotifWorkout => 'वर्कआउट';

  @override
  String obNotifWorkoutDetail(String time) {
    return '$time के वर्कआउट से 30 मिनट पहले';
  }

  @override
  String get obNotifMeal => 'मील और प्रोटीन';

  @override
  String obNotifMealDetail(String time) {
    return '$time के मील के समय';
  }

  @override
  String get obNotifWater => 'पानी';

  @override
  String get obNotifWaterDetail => 'दोपहर में पानी का ब्रेक';

  @override
  String get obNotifSleep => 'सोने की तैयारी';

  @override
  String obNotifSleepDetail(String time) {
    return '$time पर सोने से एक घंटा पहले';
  }

  @override
  String get obNotifAllow => 'रिमाइंडर चालू करो';

  @override
  String get obNotifNotNow => 'अभी नहीं';

  @override
  String get obNotifNow => 'अभी';

  @override
  String get ftOneFree => '1 मुफ़्त';

  @override
  String get ftFreeToday => 'आज मुफ़्त';

  @override
  String get ftContinuePro => 'Pro के साथ जारी रखो';

  @override
  String get ftNotNow => 'अभी नहीं';

  @override
  String get ftOutWorkoutTitle => 'तुमने अपना मुफ़्त वर्कआउट इस्तेमाल कर लिया';

  @override
  String get ftOutWorkoutBody =>
      'Pro के साथ अपनी स्ट्रीक बनाए रखो: हर दिन वीडियो वाला वर्कआउट, हर एक्सरसाइज़ का समय तुम्हारे हिसाब से।';

  @override
  String get ftOutDayTitle => 'तुम्हारा मुफ़्त पहला दिन पूरा हो गया';

  @override
  String get ftOutDayBody =>
      'तुम्हारा प्लान, लक्ष्य और प्रगति यहीं पढ़ने के लिए रहेंगे। Pro के साथ स्ट्रीक बनाए रखो: हर दिन प्लान टिक करो, पानी और नींद दर्ज करो।';

  @override
  String get ftOutPostureTitle =>
      'तुमने अपनी मुफ़्त पोस्चर जांच इस्तेमाल कर ली';

  @override
  String get ftOutPostureBody =>
      'तुम्हारा नतीजा यहीं रहेगा। Pro के साथ हर हफ़्ते फिर जांचो और पोस्चर सुधरते देखो।';

  @override
  String get ftOutPhotosTitle => 'तुमने अपनी मुफ़्त फ़ोटो तुलना इस्तेमाल कर ली';

  @override
  String get ftOutPhotosBody =>
      'वह जोड़ी तुम्हारे पास रहेगी। Pro के साथ और फ़ोटो जोड़ो और किन्हीं दो की तुलना करो।';

  @override
  String get ftOutReportTitle =>
      'तुमने अपनी मुफ़्त हफ़्ते की रिपोर्ट इस्तेमाल कर ली';

  @override
  String get ftOutReportBody =>
      'Pro के साथ हर हफ़्ते पूरी रिपोर्ट पाओ: हर दिन का स्कोर, तुम्हारे लक्ष्य और सुधारने के लिए एक बात।';

  @override
  String get ftOutScoreTitle =>
      'तुमने देख लिया कि तुम्हारा स्कोर किससे बनता है';

  @override
  String get ftOutScoreBody =>
      'तुम्हारा स्कोर स्क्रीन पर रहेगा। Pro के साथ हर दिन देखो कि वह किससे बनता है और आगे क्या करना है।';

  @override
  String get ftOutArticleTitle => 'तुमने अपना मुफ़्त आर्टिकल पढ़ लिया';

  @override
  String get ftOutArticleBody =>
      'वह आर्टिकल तुम्हारे लिए खुला रहेगा। Pro के साथ पूरी लाइब्रेरी पढ़ो।';

  @override
  String get ftWhyWorkout => 'वीडियो वाले वर्कआउट Pro का हिस्सा हैं';

  @override
  String get ftWhyPlan => 'प्लान पर टिक करना Pro का हिस्सा है';

  @override
  String get ftWhyProgram => '70 दिन का प्रोग्राम Pro का हिस्सा है';

  @override
  String get ftWhyWater => 'हर दिन पानी दर्ज करना Pro का हिस्सा है';

  @override
  String get ftWhySleep => 'हर दिन नींद दर्ज करना Pro का हिस्सा है';

  @override
  String get ftWhyNutrition => 'तुम्हारा रोज़ का मील प्लान Pro का हिस्सा है';

  @override
  String get ftWhyPosture => 'हर हफ़्ते की पोस्चर जांच Pro का हिस्सा है';

  @override
  String get ftWhyPhotos => 'फ़ोटो तुलना Pro का हिस्सा है';

  @override
  String get ftWhyReport => 'तुम्हारी हफ़्ते की रिपोर्ट Pro का हिस्सा है';

  @override
  String get ftWhyScore => 'तुम्हारे स्कोर की पूरी जानकारी Pro का हिस्सा है';

  @override
  String get ftWhyArticle => 'पूरी लाइब्रेरी Pro का हिस्सा है';

  @override
  String get ftPlanLocked =>
      'तुम्हारा प्लान यहीं पढ़ने के लिए है। उस पर टिक करना Pro का हिस्सा है।';

  @override
  String get ftNutritionLocked =>
      'तुम्हारे लक्ष्य और मील यहीं पढ़ने के लिए हैं। उन पर टिक करना Pro का हिस्सा है।';

  @override
  String get ftPreviewTag => 'प्रीव्यू';

  @override
  String get ftPreviewTitle => 'यह तुम्हारा प्रीव्यू था';

  @override
  String get ftPreviewBody =>
      'इस वर्कआउट का बाकी हिस्सा Pro में है। आगे यह आएगा:';

  @override
  String get ftFreeWorkoutUsed =>
      'यह तुम्हारा मुफ़्त वर्कआउट था। Pro के साथ हर दिन एक मिलेगा।';

  @override
  String get ftScoreLockedTitle => 'तुम्हारा स्कोर किससे बनता है';

  @override
  String get ftScoreLockedBody =>
      'तुम्हारे स्कोर का हर हिस्सा, वह किस पर आधारित है और आगे क्या करना है।';

  @override
  String get ftReportLockedTitle => 'तुम्हारा पूरा हफ़्ता';

  @override
  String get ftReportLockedBody =>
      'हर दिन का स्कोर, तुम्हारे लक्ष्य, तुम्हारी लंबाई और अगले हफ़्ते ध्यान देने की एक बात।';

  @override
  String get ftPhotosLockedTitle => 'इन दोनों की तुलना करो';

  @override
  String get ftPhotosLockedBody =>
      'तुम्हारी मुफ़्त तुलना इस्तेमाल हो गई। Pro के साथ किन्हीं भी दो फ़ोटो के बीच स्लाइड करो।';

  @override
  String get ftArticleFreeLine =>
      'तुम्हारा पहला आर्टिकल मुफ़्त है। जो चाहो वह चुनो।';

  @override
  String get plFinishWorkout => 'ख़त्म करो';

  @override
  String get obTriedMostApps => 'ज़्यादातर ऐप';

  @override
  String get obTriedThatsIt => 'एक नंबर, बस इतना ही।';

  @override
  String get obTriedPlanLabel => 'BeTaller के साथ तुम्हारा दिन';

  @override
  String get obTriedProteinSub => 'सभी मील में बँटा हुआ';

  @override
  String get obTriedSleepSub => 'सोने से पहले एक रिमाइंडर';

  @override
  String get obTriedFeatVideo => 'वीडियो के साथ एक्सरसाइज़';

  @override
  String get obTriedFeatReminders => 'तुम्हारे समय पर रिमाइंडर';

  @override
  String get obTriedFeatStreaks => 'स्ट्रीक और लेवल';

  @override
  String get obBedtimeUnknown => 'पता नहीं, बदलता रहता है';

  @override
  String obBedtimeUnknownHint(String time) {
    return 'तुम्हारी उम्र में ज़रूरी नींद के हिसाब से हम $time सुझाते हैं। इसे कभी भी बदल सकते हो।';
  }

  @override
  String get obWorkoutTimeUnknown => 'पता नहीं, मेरा कोई तय समय नहीं है';

  @override
  String obWorkoutTimeUnknownHint(String time) {
    return 'अभी के लिए हम $time रखेंगे। इसे कभी भी बदल सकते हो।';
  }

  @override
  String obNotifSleepDetailSuggested(String time) {
    return 'सुझाव: लगभग $time बजे सोना। इसे कभी भी बदल सकते हो।';
  }

  @override
  String obNotifWorkoutDetailSuggested(String time) {
    return 'सुझाव: लगभग $time बजे वर्कआउट। इसे कभी भी बदल सकते हो।';
  }

  @override
  String get obNotifSubtitleSuggested =>
      'तुम्हारे बताए समय के हिसाब से, और जहाँ तुम्हें पता नहीं था वहाँ एक सुझाव। इन्हें कभी भी बदल सकते हो।';

  @override
  String get plFoodBrownRice => 'ब्राउन राइस';

  @override
  String get unitHeightTitle => 'लंबाई की यूनिट';

  @override
  String get unitWeightTitle => 'वज़न की यूनिट';

  @override
  String get unitWaterTitle => 'पानी की यूनिट';

  @override
  String get unitOptCm => 'सेंटीमीटर';

  @override
  String get unitOptFtIn => 'फ़ुट और इंच';

  @override
  String get unitOptKg => 'किलोग्राम';

  @override
  String get unitOptLb => 'पाउंड';

  @override
  String get unitOptStLb => 'स्टोन और पाउंड';

  @override
  String get unitOptLiters => 'लीटर';

  @override
  String get unitOptFlOz => 'फ़्लूइड आउंस';

  @override
  String achieveGrowthImp(String amount) {
    return '$amount बढ़त';
  }

  @override
  String achieveGrowthImpDesc(String amount) {
    return 'कुल $amount बढ़ो';
  }

  @override
  String get postureBenefitIn =>
      'सिर, कंधे और कमर। सीधे खड़े होने से तुम्हारी असली लंबाई करीब 1 इंच तक ज़्यादा दिखती है।';

  @override
  String get notifPostureBodyIn => 'पीठ सीधी, कंधे पीछे। करीब 1 इंच!';

  @override
  String get painPostureDescIn =>
      'सही पोस्चर तुरंत करीब 1 इंच तक जोड़ सकता है। BeTaller का रोज़ का पोस्चर रूटीन कुछ हफ़्तों में इसे आदत बना देता है।';

  @override
  String get routinePostureDescIn =>
      'पीठ सीधी, कंधे पीछे रखो। हर घंटे जांचो। अच्छा पोस्चर = करीब 1 इंच का फ़र्क़।';

  @override
  String get sciPostureCheckIn =>
      'सही पोस्चर से तुम तुरंत करीब 1 इंच लंबे दिख सकते हो और रीढ़ पर दबाव नहीं पड़ता';

  @override
  String get routineProteinDescLb =>
      'अंडे, चिकन, मछली, डेयरी। रोज़ शरीर के हर lb वज़न पर कम से कम 0.7 g प्रोटीन।';

  @override
  String pwPersonalTitle(String height) {
    return '$height तक पहुँचने का तुम्हारा प्लान तैयार है';
  }

  @override
  String get pwPersonalEstimate =>
      'तुम्हारे जवाबों से निकला अनुमान, कोई गारंटी नहीं';

  @override
  String pwPersonalReason(String reason) {
    return 'तुम्हारी वजह: $reason';
  }

  @override
  String pwPersonalBedtime(String time) {
    return '$time बजे सोने से पहले एक रिमाइंडर';
  }

  @override
  String get obParentUnknown => 'पता नहीं';

  @override
  String get obParentUnknownHint =>
      'हम इसकी जगह वयस्कों की औसत लंबाई लेंगे। यह कम सटीक है, और तुम इसे कभी भी प्रोफ़ाइल में जोड़ सकते हो।';

  @override
  String get obEthnicityWhy =>
      'सिर्फ़ माता या पिता की उस लंबाई का अनुमान लगाने के लिए, जो तुम्हें नहीं पता।';

  @override
  String get resultNoParentNote =>
      'माता या पिता में से एक की लंबाई के बिना अनुमान, इसलिए कम सटीक। इसे कभी भी प्रोफ़ाइल में जोड़ो।';

  @override
  String get resultNoParentsNote =>
      'माता-पिता की लंबाई के बिना अनुमान, इसलिए कम सटीक। इन्हें कभी भी प्रोफ़ाइल में जोड़ो।';

  @override
  String get resultFootnoteEstimated =>
      'अनुमान ग्रोथ चार्ट के डेटा और वयस्कों की औसत लंबाई पर आधारित है। यह डॉक्टरी सलाह नहीं है।';

  @override
  String get obBudgetChip => 'सही कीमत';

  @override
  String get obBudgetTitle =>
      'BeTaller की कीमत लंबा होने की चाह रखने वाले हर टीनएजर के बजट में है';

  @override
  String get obBudgetDesc =>
      'तुम्हारी लंबाई इस पर निर्भर नहीं होनी चाहिए कि तुम्हारे पास कितने पैसे हैं। इसलिए हर देश के लिए कीमत अलग तय की गई है।';

  @override
  String obBudgetWeek(String price) {
    return 'यहाँ Pro का एक हफ़्ता: $price';
  }

  @override
  String get obBudgetLocalTitle => 'तुम्हारे देश के हिसाब से कीमत';

  @override
  String get obBudgetLocalDesc =>
      'डॉलर से बदला नहीं गया: जहाँ तुम रहते हो, वहाँ के बजट के हिसाब से तय।';

  @override
  String get obBudgetWeekTitle => 'बस एक हफ़्ते से शुरू करो';

  @override
  String get obBudgetWeekDesc =>
      'शुरू में कोई बड़ा भुगतान नहीं। Apple ID सेटिंग में कभी भी रद्द करो।';

  @override
  String get obBudgetAllTitle => 'सब कुछ एक प्लान में';

  @override
  String get obBudgetAllDesc =>
      'वर्कआउट, नींद, पोषण, पोस्चर और प्रगति रिपोर्ट।';

  @override
  String get obRateTitle => 'BeTaller सच में तुम्हारी मदद के लिए बनाया गया है';

  @override
  String get obRateDesc =>
      'हमारा साथ और हमारी ईमानदारी पसंद आई हो, तो हमें रेट करो, हमें बहुत खुशी होगी।';

  @override
  String get obRateCta => 'BeTaller को रेट करो';

  @override
  String get obRateLater => 'शायद बाद में';

  @override
  String paywallStartTrial(String days) {
    return '$days दिन मुफ़्त शुरू करो';
  }

  @override
  String obBudgetTrial(String days) {
    return 'या पहले $days दिन मुफ़्त आज़माओ।';
  }

  @override
  String get obNameTitle => 'हम तुम्हें क्या बुलाएँ?';

  @override
  String get obNameSubtitle =>
      'ज़रूरी नहीं। तुम्हारे प्लान और रिमाइंडर में यही नाम आएगा।';

  @override
  String get obNameHint => 'तुम्हारा नाम';

  @override
  String get nWb1Title => 'कल तुमने छोड़ दिया';

  @override
  String nWb1Body(String height) {
    return 'तुम्हारा $height वाला प्लान अब भी इंतज़ार में है। 10 मिनट में सब ठीक।';
  }

  @override
  String get nWb2Title => 'लंबाई की उम्मीद छोड़ दी क्या?';

  @override
  String get nWb2Body => 'तुम्हारा प्लान कहता है, अभी काम बाकी है।';

  @override
  String nWb3Title(String gain) {
    return 'तुम्हारे $gain का क्या?';
  }

  @override
  String get nWb3Body => 'अनुमान का यही हिस्सा तुम्हारी आदतों के हाथ में है।';

  @override
  String nWb5Title(String name) {
    return '$name, तुम्हारा ग्राफ़ सपाट हो गया';
  }

  @override
  String get nWb5TitleNoName => 'तुम्हारा ग्राफ़ सपाट हो गया';

  @override
  String get nWb5Body => '5 दिन से कोई नया माप नहीं। अब लंबाई कितनी है?';

  @override
  String get nWb7Title => 'एक हफ़्ता गया';

  @override
  String get nWb7Body =>
      'इस हफ़्ते तुम्हारे दोस्तों की लंबाई बढ़ती रही। तुम्हारी?';

  @override
  String get nWb10Title => 'शायद तुम्हारा अनुमान बदल गया है';

  @override
  String get nWb10Body => 'एक बार नापो और नया नंबर देखो।';

  @override
  String nWb14Title(String height) {
    return 'अब भी $height?';
  }

  @override
  String get nWb14Body => 'पिछले माप को दो हफ़्ते हो गए। नापकर देख लो।';

  @override
  String get nWb21Title => 'प्लान अब भी चाहिए?';

  @override
  String get nWb21Body => 'सेव है। एक टैप में वहीं से शुरू करो।';

  @override
  String nWb30Title(String name) {
    return 'आख़िरी मैसेज, $name';
  }

  @override
  String get nWb30TitleNoName => 'आख़िरी मैसेज';

  @override
  String get nWb30Body => 'तुम्हारा डेटा अब भी सेव है। जब मन हो, लौट आओ।';

  @override
  String nTrainHookTitle(int minutes) {
    return 'आज के प्लान से बस $minutes मिनट दूर';
  }

  @override
  String get nWaterHookTitle => 'पानी पिया क्या?';

  @override
  String nWaterHookBody(String liters) {
    return 'आज $liters। अभी एक गिलास।';
  }

  @override
  String nProteinHookTitle(int grams) {
    return 'आज $grams g प्रोटीन। शुरू किया?';
  }

  @override
  String nSleepHookTitle(String name) {
    return 'फ़ोन रख दो, $name';
  }

  @override
  String get nSleepHookTitleNoName => 'फ़ोन रख दो';

  @override
  String get nMeasureHookTitle => 'इस हफ़्ते लंबाई बढ़ी क्या?';

  @override
  String get nMeasureHookBody => 'सुबह नापो और पता करो।';

  @override
  String nStreakHookTitle(int streak) {
    return 'तुम्हारी $streak दिन की स्ट्रीक आज रात टूट जाएगी';
  }

  @override
  String get nStreakHookBody => 'एक रूटीन इसे बचा लेगा।';

  @override
  String get nPostureHookTitle => 'पीठ सीधी है? अभी देखो';

  @override
  String get nPostureHookBody => 'कंधे पीछे, ठुड्डी सीधी।';

  @override
  String hkReturn(int days) {
    return 'तुम $days दिन दूर रहे। देखते हैं क्या बदला।';
  }

  @override
  String hkHabits(String gain) {
    return 'तुम्हारे अनुमान का $gain तुम्हारी आदतों पर निर्भर है';
  }

  @override
  String hkStreakDay(int day) {
    return 'दिन $day। अब तुम्हारी स्ट्रीक तोड़ना और मुश्किल है।';
  }

  @override
  String get hkPredictionUpdated =>
      'तुम्हारा अनुमान अभी अपडेट हुआ। देखने के लिए टैप करो।';

  @override
  String get hkMeasureDue => 'तुम्हारे चार्ट को इस हफ़्ते के माप का इंतज़ार है';

  @override
  String get hkLeaveTitle => 'तुम्हारा प्लान तैयार है। बिना खोले चले जाओगे?';

  @override
  String get hkLeaveOpen => 'मेरा प्लान देखो';

  @override
  String get rsLockedSubtitle =>
      'हमने हिसाब लगा लिया कि तुम कितने लंबे हो सकते हो। तुम्हारा नंबर नीचे लॉक है।';

  @override
  String get rsUnlock => 'मेरा नतीजा खोलो';

  @override
  String get rsPaywallHeadline => 'तुम्हारा नंबर आ गया। खोलें?';

  @override
  String get rsLockedChart => 'देखो तुम कहाँ तक पहुँचोगे';

  @override
  String get rsLineHeight => 'बड़े होने पर तुम्हारी लंबाई';

  @override
  String get rsLineGrowth => 'तुम्हारी बाकी बढ़त';

  @override
  String get rsLineRank => 'हमउम्र लोगों में तुम्हारा नंबर';

  @override
  String get rsProgressTitle => 'तुम्हारे सेट और प्रगति';

  @override
  String get rsStageStart => 'शुरुआत';

  @override
  String get rsStageNow => 'ताकत बढ़ रही है';

  @override
  String get rsStagePeak => 'पूरी ताकत';

  @override
  String get rsLevelLine => 'सेट, प्रगति और ताकत';

  @override
  String get pwBuyWeekly => 'हफ़्ते का प्लान शुरू करो';

  @override
  String get pwBuyMonthly => 'महीने का प्लान शुरू करो';

  @override
  String get pwBuyLifetime => 'लाइफ़टाइम खरीदो';

  @override
  String get obGenderSub => 'लड़के और लड़कियाँ अलग-अलग तरह से बढ़ते हैं।';

  @override
  String get obBirthSub =>
      'महीना और साल काफ़ी है। इससे पता चलता है कि तुम बढ़ने के किस दौर में हो।';

  @override
  String obAgeLine(int age) {
    return 'तुम्हारी उम्र $age साल है';
  }

  @override
  String get obAgeReplyGrowing =>
      'तुम बढ़ने की उम्र में हो। यही वह समय है जब हम साथ मिलकर तुम्हारी लंबाई बढ़ाएँगे!';

  @override
  String get obAgeReplyLate =>
      'इस उम्र में ग्रोथ धीमी हो जाती है, पर सबकी एक साथ नहीं रुकती। तुम्हारी हम अभी निकालते हैं।';

  @override
  String get obAgeReplyAdult =>
      'इस उम्र में हड्डियाँ शायद ही लंबी होती हैं। तुम्हारा प्लान पोस्चर पर टिका है, झुककर खड़े होने से खोए सेंटीमीटर वहीं से लौटते हैं।';

  @override
  String get obHwSub => 'अनुमान तुम्हारी आज की लंबाई से शुरू होता है।';

  @override
  String get obFootSub =>
      'पैर बाकी शरीर से पहले बढ़ते हैं, इसलिए तुम्हारा साइज़ बताता है कि तुम बढ़ने के किस दौर में हो।';

  @override
  String obFootLength(String length) {
    return 'लगभग $length';
  }

  @override
  String get obWorkoutSub =>
      'इसी से हम तुम्हारे प्रोटीन और कैलोरी के लक्ष्य तय करते हैं।';

  @override
  String obNameNotif(String name) {
    return '$name, आज का प्लान तैयार है';
  }

  @override
  String get obNameNotifAnon => 'आज का प्लान तैयार है';

  @override
  String get obNameNotifBody => 'कुछ एक्सरसाइज़, करीब 15 मिनट।';

  @override
  String get obNamePreviewLabel => 'तुम्हारे रिमाइंडर ऐसे दिखेंगे';

  @override
  String get obReplyTriedStopped =>
      'तो हम वादा कर सकते हैं कि BeTaller तुमसे नहीं छूटेगा!';

  @override
  String get obReplyTriedStill =>
      'तो फ़र्क़ जल्दी दिखेगा। नंबर के साथ BeTaller तुम्हें रोज़ टिक करने वाला प्लान भी देता है।';

  @override
  String get obReplyTriedFirst =>
      'तो दिल से स्वागत है! लंबाई बढ़ाने के सफ़र में तुमने सबसे अच्छे फ़ैसलों में से एक लिया है।';

  @override
  String get obReplyWhyConfidence =>
      'सीधा खड़ा इंसान ज़्यादा लंबा और सहज दिखता है। तुम्हारा प्लान सबसे पहले पोस्चर पर काम करता है।';

  @override
  String get obReplyWhyImpression =>
      'पहली छाप का बड़ा हिस्सा तुम्हारे खड़े होने के ढंग से बनता है। हम पहले हफ़्ते से इसी पर काम शुरू करते हैं।';

  @override
  String get obReplyWhySports =>
      'स्ट्रेचिंग और लटकना मैदान पर भी काम आते हैं। तुम्हारे प्लान में दोनों हैं।';

  @override
  String get obReplyWhyClothes =>
      'सीधी पीठ पर वही कपड़े अलग दिखते हैं। हम पहले इसी को ठीक करते हैं।';

  @override
  String get obReplyWhyPhotos =>
      'फ़ोटो में लंबाई सबसे ज़्यादा पोस्चर से बदलती है। ऐप में तुम पहले और बाद की फ़ोटो की तुलना भी कर सकते हो।';

  @override
  String get obReplyWhyPotential =>
      'ठीक है। कुछ और सवाल, फिर हम बताएँगे कि तुम कितने लंबे हो सकते हो।';

  @override
  String get obReplyWorkoutLow =>
      'कोई बात नहीं। तुम्हारा प्लान छोटे सेशन से शुरू होता है, ज़्यादातर करीब 15 मिनट के।';

  @override
  String get obReplyWorkoutMid =>
      'अच्छी रफ़्तार है। इसमें प्लान आसानी से फ़िट हो जाएगा।';

  @override
  String get obReplyWorkoutHigh =>
      'तुम काफ़ी ट्रेनिंग करते हो। हम उसी हिसाब से तुम्हारा प्रोटीन लक्ष्य बढ़ा रहे हैं।';

  @override
  String get obReplyFirstWardrobe =>
      'अब से अपनी नई पैंट की लंबाई के बारे में सोचना शुरू कर दो।';

  @override
  String get obReplyFirstMuscle =>
      'तुम्हारे प्लान की एक्सरसाइज़ इसकी भी नींव रखती हैं।';

  @override
  String get obReplyFirstPhotos =>
      'पहले दिन एक फ़ोटो ले लो। बाद में दोनों को साथ रखकर देखना अच्छा लगेगा।';

  @override
  String get obReplyFirstTeam =>
      'हम रिमाइंडर ऐसे सेट करेंगे कि ट्रायल तक तुम्हारा रूटीन बना रहे।';

  @override
  String get obReplyFirstFeelGood => 'इससे पक्की वजह कोई नहीं।';

  @override
  String get obDayTitle => 'BeTaller के साथ एक दिन ऐसा होता है';

  @override
  String get obDayBody =>
      'अब तक तुमने जो बताया, उसी से बना है। जैसे-जैसे करते जाओ, टिक करते जाओ।';

  @override
  String obDayProtein(int grams) {
    return '$grams g प्रोटीन';
  }

  @override
  String get obDayProteinSub => 'तुम्हारा पहला मील तैयार है';

  @override
  String obDaySleep(String time) {
    return '$time का नींद का रिमाइंडर';
  }

  @override
  String get obDaySleepSub => 'यह रिमाइंडर तुम्हारा सफ़र जारी रखता है';

  @override
  String get obParentsSub =>
      'तुम्हारी लंबाई का बड़ा हिस्सा माता-पिता से आता है। अनुमान इन्हीं दो संख्याओं पर टिका है।';

  @override
  String get obSleepSub =>
      'ग्रोथ हार्मोन का ज़्यादातर हिस्सा गहरी नींद में निकलता है।';

  @override
  String obDreamDelta(String delta) {
    return 'आज की लंबाई से $delta ज़्यादा';
  }

  @override
  String get obEthnicitySubAll =>
      'वयस्कों की औसत लंबाई मूल के हिसाब से कुछ सेंटीमीटर बदलती है।';

  @override
  String obEthReplyHigh(String avg) {
    return 'इस मूल के वयस्कों की औसत लंबाई $avg है, दुनिया के औसत से ज़्यादा। तुम बहुत लंबे हो सकते हो!';
  }

  @override
  String obEthReplyMid(String avg) {
    return 'इस मूल के वयस्कों की औसत लंबाई लगभग $avg है। तुम्हारे पास अच्छा मौका है, और सही आदतों से तुम औसत से आगे जा सकते हो।';
  }

  @override
  String obEthReplyRising(String avg) {
    return 'इस मूल के वयस्कों की औसत लंबाई लगभग $avg है, और पिछली पीढ़ियों में यह तेज़ी से बढ़ी है। तुम अपनी सोच से ज़्यादा लंबे हो सकते हो।';
  }

  @override
  String get obEthReplyNoAnswer =>
      'कोई बात नहीं। हम तुम्हारे माता-पिता और तुम्हारे अपने माप से हिसाब लगाते हैं।';

  @override
  String obEthAbove(String avg, String you) {
    return 'इस मूल के वयस्कों की औसत लंबाई $avg है। तुम अभी से $you हो, औसत से ऊपर!';
  }

  @override
  String obEthNear(String avg, String you) {
    return 'इस मूल के वयस्कों की औसत लंबाई $avg है। $you के साथ तुम ठीक औसत पर हो, और लक्ष्य इससे आगे जाना है।';
  }

  @override
  String obEthBelowYoung(String avg, String you) {
    return 'इस मूल के वयस्कों की औसत लंबाई $avg है। तुम $you हो और अभी बढ़ने की उम्र में हो, इसलिए औसत पार करने का समय है।';
  }

  @override
  String obEthBelowAdult(String avg, String you) {
    return 'इस मूल के वयस्कों की औसत लंबाई $avg है। तुम $you हो, और सही पोस्चर इस फ़र्क़ का कुछ हिस्सा कम कर सकता है।';
  }

  @override
  String get obMealsUnknown => 'समय पक्का नहीं पता';

  @override
  String get obMealsUnknownReply =>
      'कोई बात नहीं, हमने तुम्हारे लिए घंटे-दर-घंटे का प्लान बना दिया है।';

  @override
  String get obUnknownPlanned =>
      'कोई बात नहीं, यह हम तुम्हारे लिए प्लान कर देंगे। तुम इसे कभी भी बदल सकते हो।';

  @override
  String get obReplyWeCalc =>
      'चिंता मत करो, यह हम पहले से तुम्हारे लिए निकाल रहे हैं।';

  @override
  String get obGoalDaysTitle => 'तुम सच में कब तक लंबे होना चाहते हो?';

  @override
  String get obGoalDaysSub => 'चलो, अपने लक्ष्य की एक समय-सीमा तय करें।';

  @override
  String obGoalDaysN(int n) {
    return '$n दिन';
  }

  @override
  String get obGoalYear => '1 साल के भीतर';

  @override
  String get obGoalOpen => 'जितना बढ़ सकूँ उतना';

  @override
  String get obReplyGoal90 =>
      '90 दिन पोस्चर और आदतें जमने के लिए अच्छा समय है। पहला बदलाव तुम्हें अपने खड़े होने के तरीके में दिखेगा।';

  @override
  String get obReplyGoal120 =>
      '120 दिनों में आदतें पक्की हो जाती हैं। पूरे समय हम तुम्हारे माप साथ मिलकर ट्रैक करेंगे।';

  @override
  String get obReplyGoal180 =>
      'छह महीने नाप में बढ़त देखने के लिए एक वास्तविक समय है।';

  @override
  String get obReplyGoal365 =>
      'एक साल सबसे पक्का प्लान है। बढ़ने में सब्र लगता है, और हम हर दिन तुम्हारे साथ हैं।';

  @override
  String get obReplyGoalOpen =>
      'यही सही सोच है। जितना तुम्हारा शरीर साथ दे, और हम हर दिन तुम्हारे साथ हैं।';

  @override
  String get tv4TrackTitle => 'पानी और नींद, एक टैप में';

  @override
  String get tv4TrackDesc =>
      'तुम्हारे रोज़ के लक्ष्य तुम्हारी उम्र और वज़न से तय होते हैं। जैसे-जैसे पूरे हों, टिक करते जाओ।';

  @override
  String get tv4PhotosTitle => 'पहले और बाद की फ़ोटो';

  @override
  String get tv4PhotosDesc =>
      'एक ही पोज़ में फ़ोटो लो, फिर हफ़्तों को साथ-साथ रखकर देखो।';

  @override
  String get tv4PostureTitle => 'कैमरे से पोस्चर जांच';

  @override
  String get tv4PostureDesc =>
      'यह तुम्हारे खड़े होने के तरीके को स्कोर देता है और बताता है क्या सुधारना है।';

  @override
  String get tv4ReportTitle => 'तुम्हारी साप्ताहिक रिपोर्ट';

  @override
  String get tv4ReportDesc => 'ट्रेनिंग, नींद और खाना, हर हफ़्ते एक ही पेज पर।';

  @override
  String get tv4BreakdownTitle => 'तुम्हारा स्कोर किससे बढ़ता है';

  @override
  String get tv4BreakdownDesc =>
      'यह दिखाता है कि किस चीज़ का कितना हिस्सा है और तुम्हारा अगला कदम क्या है।';

  @override
  String get reminderProTitle => 'रिमाइंडर Pro के साथ मिलते हैं';

  @override
  String get reminderProDesc =>
      'वर्कआउट, मील और सोने के समय पर हम तुम्हें याद दिलाते हैं।';

  @override
  String get nFw1Title => 'दूसरा दिन, नई एक्सरसाइज़';

  @override
  String get nFw1Body => 'आज का वर्कआउट कल से अलग है। बस कुछ मिनट लगेंगे।';

  @override
  String get nFw2Title => 'तुम्हारा पहला स्ट्रीक मेडल करीब है';

  @override
  String get nFw2Body =>
      'लगातार तीन दिन पूरे करो और 3 दिन की स्ट्रीक का मेडल खुल जाएगा।';

  @override
  String get nFw3Title => 'नापने का दिन';

  @override
  String get nFw3Body =>
      'अपनी लंबाई नापो और सेव करो। आज तुम्हारे चार्ट में अगला पॉइंट जुड़ेगा।';

  @override
  String get nFw4Title => 'तुम्हारा पोस्चर देखते हैं';

  @override
  String get nFw4Body =>
      'कैमरे से पोस्चर जांच में एक मिनट लगता है। अपना स्कोर देखो।';

  @override
  String get nFw5Title => 'अपनी पहली फ़ोटो लो';

  @override
  String get nFw5Body =>
      'आज एक फ़ोटो लो। कुछ हफ़्तों बाद इन्हें साथ रखकर देखोगे।';

  @override
  String get nFw6Title => 'कल तुम्हारा पहला हफ़्ता पूरा होगा';

  @override
  String get nFw6Body =>
      'आज का दिन पूरा करो, कल तुम्हारी साप्ताहिक रिपोर्ट तैयार होगी।';

  @override
  String get nFw7Title => 'तुम्हारा पहला हफ़्ता पूरा हुआ';

  @override
  String get nFw7Body =>
      'तुम्हारी साप्ताहिक रिपोर्ट तैयार है। अपनी लंबाई भी एक बार फिर नापो।';

  @override
  String nPmFirstTitle(String name) {
    return '$name, तुम्हारे पहले मील का समय हो गया है।';
  }

  @override
  String get nPmFirstTitleNoName => 'तुम्हारे पहले मील का समय हो गया है।';

  @override
  String get nPmFirstBody =>
      'तुम्हारा अपना मील तैयार है। वह न चाहो तो तुम्हारे मैक्रो और ज़रूरी पोषक तत्व भी तैयार हैं। पहला मील मत छोड़ो।';

  @override
  String nPmMealTitle(String name, int n) {
    return '$name, मील $n का समय हो गया है।';
  }

  @override
  String nPmMealTitleNoName(int n) {
    return 'मील $n का समय हो गया है।';
  }

  @override
  String nPmMealBody(int protein, int calcium) {
    return '$protein g प्रोटीन और $calcium mg कैल्शियम। यह मील मत छोड़ो।';
  }

  @override
  String get nPmWaterTitle => 'क्या तुम पर्याप्त पानी पी रहे हो?';

  @override
  String nPmWaterBody(String name, String liters) {
    return '$name, दिन भर पानी पीना याद रखो। तुम्हारा रोज़ का लक्ष्य $liters है।';
  }

  @override
  String nPmWaterBodyNoName(String liters) {
    return 'दिन भर पानी पीना याद रखो। तुम्हारा रोज़ का लक्ष्य $liters है।';
  }

  @override
  String get nPmTrainTitle => '30 मिनट में तुम्हारे वर्कआउट का समय है!';

  @override
  String nPmTrainBody(int count, int minutes) {
    return 'तुम्हारा अपना प्रोग्राम इंतज़ार कर रहा है। आज: $count एक्सरसाइज़, लगभग $minutes मिनट।';
  }

  @override
  String get nPmHabitTitle =>
      'दिन में थोड़ी रस्सी कूद और स्ट्रेचिंग कर सकते हो';

  @override
  String nPmHabitBody(String name) {
    return '$name, ये छोटी आदतें मत भूलो।';
  }

  @override
  String get nPmHabitBodyNoName => 'ये छोटी आदतें मत भूलो।';

  @override
  String nPmSleepTitle(String name) {
    return '$name, तुम्हारे सोने का समय करीब है।';
  }

  @override
  String get nPmSleepTitleNoName => 'तुम्हारे सोने का समय करीब है।';

  @override
  String get pwMoreFeatures => 'और भी कई फ़ीचर।';

  @override
  String get libTitle => 'एक्सरसाइज़ लाइब्रेरी';

  @override
  String libCount(int count) {
    return '$count एक्सरसाइज़';
  }

  @override
  String get libJump => 'जंप';

  @override
  String get libHang => 'लटकना';

  @override
  String get libStretch => 'स्ट्रेचिंग';

  @override
  String get libStrength => 'ताकत';

  @override
  String get libPosture => 'पोस्चर';

  @override
  String get libWeights => 'वेट्स';

  @override
  String get libWeightsNote =>
      'इनके लिए डंबल या बैंड चाहिए। ऐसा वज़न चुनो जिससे हर रेप सही फ़ॉर्म में पूरा हो।';

  @override
  String get plFoodTurkey => 'टर्की ब्रेस्ट';

  @override
  String get plFoodCod => 'कॉड मछली';

  @override
  String get plFoodBeans => 'राजमा';

  @override
  String get plFoodQuinoa => 'क्विनोआ';

  @override
  String get plFoodSweetPotato => 'शकरकंद';

  @override
  String get plFoodApple => 'सेब';

  @override
  String get plFoodBerries => 'स्ट्रॉबेरी';

  @override
  String get plFoodMozzarella => 'मोज़ेरेला';

  @override
  String get plFoodHummus => 'हुमस';

  @override
  String get plFoodGreenBeans => 'हरी फलियाँ';

  @override
  String get mgTitle => 'नापने का समय';

  @override
  String mgBody(int days) {
    return 'पिछली बार नापे हुए $days दिन हो गए हैं। आगे बढ़ने से पहले अपनी लंबाई नापो।';
  }

  @override
  String get mgTip1 => 'बिना जूतों के, एड़ी दीवार से सटाकर।';

  @override
  String get mgTip2 => 'सीधे सामने देखो और सिर पर एक सपाट किताब रखो।';

  @override
  String get mgTip3 => 'सुबह नापो। दिन में लंबाई थोड़ी कम हो जाती है।';

  @override
  String get mgLater => 'आज नहीं हो पाएगा';

  @override
  String get paTitle => 'प्लान के जवाब';

  @override
  String get paSubtitle =>
      'तुम्हारा प्लान और रिमाइंडर इन्हीं पर चलते हैं। एक बदलो और वे अपडेट हो जाएँगे।';

  @override
  String get paRowSubtitle => 'ट्रेनिंग के दिन, लक्ष्य और समय';

  @override
  String get paWorkout => 'हफ़्ते की ट्रेनिंग';

  @override
  String get paGoal => 'प्रोग्राम की अवधि';

  @override
  String get paBedtime => 'सोने का समय';

  @override
  String get paWorkoutTime => 'ट्रेनिंग का समय';

  @override
  String get restoreDone => 'तुम्हारी खरीदारी रीस्टोर हो गई।';

  @override
  String get planPlaceTitle => 'तुम कहाँ ट्रेनिंग करते हो';

  @override
  String get planPlaceHome => 'घर पर, सिर्फ़ शरीर के वज़न से';

  @override
  String get planPlaceGym => 'जिम में या डंबल के साथ';
}
