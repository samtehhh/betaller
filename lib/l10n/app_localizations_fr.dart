// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get navHome => 'Accueil';

  @override
  String get navAnalysis => 'Analyse';

  @override
  String get navRoutines => 'Routines';

  @override
  String get disciplineTitle => 'Discipline';

  @override
  String get disciplineProgramTitle => 'Programme de discipline';

  @override
  String disciplineJourneyDay(int done, int total) {
    return '$done/$total jours';
  }

  @override
  String get disciplineCompleteDay => 'Terminer la journée';

  @override
  String disciplineDayN(int n) {
    return 'Jour $n';
  }

  @override
  String get disciplineLevels => 'Niveaux';

  @override
  String get disciplineLevelDone => 'Terminé';

  @override
  String get disciplineLocked => 'Verrouillé';

  @override
  String get disciplineTodayIs => 'Aujourd\'hui';

  @override
  String get disciplineToday => 'Aujourd\'hui';

  @override
  String get disciplineTodayPlan => 'Plan du jour';

  @override
  String get disciplineWeek => 'Cette semaine';

  @override
  String get disciplineMonth => 'Ce mois-ci';

  @override
  String get disciplineLevel => 'Niveau de discipline';

  @override
  String disciplineStreakDays(int days) {
    return '$days jours d\'affilée';
  }

  @override
  String disciplineToNext(int days) {
    return '$days jours avant le prochain niveau';
  }

  @override
  String get disciplineMaxTier => 'Niveau maximum atteint';

  @override
  String get disciplineTierSpark => 'Étincelle';

  @override
  String get disciplineTierSteady => 'Régulier';

  @override
  String get disciplineTierSharp => 'Affûté';

  @override
  String get disciplineTierSolid => 'Solide';

  @override
  String get disciplineTierRelentless => 'Acharné';

  @override
  String get disciplineTierUnbroken => 'Inébranlable';

  @override
  String get disciplineTierLegend => 'Légende';

  @override
  String get goalPerfectDays => 'Jours où tu as terminé le plan';

  @override
  String get goalWorkouts => 'Séances d\'entraînement';

  @override
  String get goalMeasurement => 'Mesure de taille';

  @override
  String get goalPhoto => 'Photo de progression';

  @override
  String get goalPostureCheck => 'Contrôle de posture';

  @override
  String get disciplineAllDone => 'Journée terminée';

  @override
  String disciplineDayProgress(int done, int total) {
    return '$done/$total terminé';
  }

  @override
  String get navProgress => 'Progrès';

  @override
  String get trackingSection => 'Tes outils de suivi';

  @override
  String get photosBenefit =>
      'Avant et après, côte à côte. Vois le changement au lieu de le lire.';

  @override
  String get postureBenefit =>
      'Tête, épaules et bas du dos. Se tenir droit montre jusqu\'à 2-3 cm de plus de ta vraie taille.';

  @override
  String get reportBenefit =>
      'Note ta semaine jour par jour et vois où ça a coincé.';

  @override
  String get photosCta => 'Ajouter une photo';

  @override
  String get postureCta => 'Analyser';

  @override
  String get reportCta => 'Ouvrir le rapport';

  @override
  String get toolStateReady => 'Prêt';

  @override
  String get photosSummaryEmpty => 'Ajoute ta première photo';

  @override
  String photosSummaryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count photos',
      one: '$count photo',
    );
    return '$_temp0';
  }

  @override
  String get postureSummaryEmpty => 'Pas encore d\'analyse';

  @override
  String postureSummaryScore(int score) {
    return '$score/100 posture';
  }

  @override
  String get navProfile => 'Profil';

  @override
  String greeting(String name) {
    return 'Bonjour, $name';
  }

  @override
  String get currentHeight => 'Taille actuelle';

  @override
  String get target => 'Objectif';

  @override
  String completed(String pct) {
    return '$pct % accompli';
  }

  @override
  String remaining(String cm, String unit) {
    return '+$cm $unit restants';
  }

  @override
  String get updateAnalysis => 'Mettre à jour l\'analyse';

  @override
  String get analysisSubtitle =>
      'Obtiens des estimations à partir de tes tailles et habitudes passées';

  @override
  String get dailyRoutines => 'Routines quotidiennes';

  @override
  String get allRoutinesDone => 'Toutes les routines sont terminées !';

  @override
  String get water => 'Eau';

  @override
  String get sleep => 'Sommeil';

  @override
  String get growthSummary => 'Résumé de croissance';

  @override
  String get total => 'TOTAL';

  @override
  String get last => 'DERNIER';

  @override
  String get measurement => 'MES.';

  @override
  String get dailyTip => 'Conseil du jour';

  @override
  String get waterTracking => 'Suivi d\'hydratation';

  @override
  String get waterGoalReached => 'Objectif quotidien atteint';

  @override
  String waterRemaining(String amount) {
    return 'Encore $amount';
  }

  @override
  String get undo => 'Annuler';

  @override
  String waterToday(String amount) {
    return 'Aujourd\'hui : $amount L';
  }

  @override
  String get sleepTracking => 'Suivi du sommeil';

  @override
  String sleepTarget(String hours) {
    return 'Objectif : $hours heures';
  }

  @override
  String get hours => 'heures';

  @override
  String get save => 'Enregistrer';

  @override
  String get cancel => 'Annuler';

  @override
  String get analysis => 'Analyse';

  @override
  String get betallerScore => 'Score BeTaller';

  @override
  String get genetic => 'Génétique';

  @override
  String get growth => 'Croissance';

  @override
  String get nutrition => 'Nutrition';

  @override
  String get sleepLabel => 'Sommeil';

  @override
  String get discipline => 'Discipline';

  @override
  String get improveScore => 'Améliore ton score';

  @override
  String gradeProgress(String current, String next) {
    return '$current → $next';
  }

  @override
  String get nutritionCritical => 'Nutrition critique !';

  @override
  String get nutritionStrengthen => 'Renforcer la nutrition';

  @override
  String get sleepRecordAdd => 'Ajouter un enregistrement de sommeil';

  @override
  String get sleepPoor => 'Mauvais rythme de sommeil';

  @override
  String get sleepImprove => 'Améliorer le sommeil';

  @override
  String get startToday => 'Commence aujourd\'hui !';

  @override
  String routinesRemaining(int count) {
    return '$count routines restantes';
  }

  @override
  String get keepStreak => 'Garde ta série';

  @override
  String get addFirstMeasurement => 'Ajouter la première mesure';

  @override
  String get addMeasurement => 'Ajouter une mesure';

  @override
  String waterHalfNotReached(String amount) {
    return 'Tu n\'as pas atteint la moitié de ton objectif d\'eau aujourd\'hui. Bois encore $amount L.';
  }

  @override
  String waterAlmostDone(String amount) {
    return 'Plus que $amount L pour atteindre ton objectif d\'eau. Tu y es presque !';
  }

  @override
  String bmiLow(String bmi) {
    return 'Ton IMC est de $bmi, un peu bas. Mange plus de protéines et de calories.';
  }

  @override
  String get bodyFactsTitle => 'Ton corps';

  @override
  String get dailyNeedsTitle => 'Tes objectifs du jour';

  @override
  String bmiHigh(String bmi) {
    return 'Ton IMC est de $bmi, un peu élevé. Privilégie une alimentation saine.';
  }

  @override
  String get nutritionDefault =>
      'Atteins ton objectif d\'eau et garde une alimentation équilibrée.';

  @override
  String sleepNoRecord(String hours) {
    return 'Aucun sommeil noté aujourd\'hui. Vise $hours heures et note-le.';
  }

  @override
  String sleepInsufficient(String current, String missing) {
    return 'Tu as dormi $current heures aujourd\'hui, il te manque $missing heures. Couche-toi plus tôt !';
  }

  @override
  String sleepAlmost(String hours) {
    return 'Presque ! Atteindre $hours heures maximisera l\'hormone de croissance.';
  }

  @override
  String get sleepGood => 'Excellent rythme de sommeil ! Continue comme ça.';

  @override
  String noRoutinesDone(int total) {
    return 'Aucune routine terminée aujourd\'hui. Commence par l\'une des $total !';
  }

  @override
  String routinesPartial(int done, int total, int left) {
    return '$done/$total routines terminées aujourd\'hui. Encore $left à faire !';
  }

  @override
  String streakBuilding(int needed) {
    return 'Bravo pour aujourd\'hui ! Encore $needed jours pour commencer une série.';
  }

  @override
  String streakContinue(int days) {
    return 'Série de $days jours ! Ton score augmente si tu continues.';
  }

  @override
  String get noMeasurements =>
      'Aucune mesure de taille pour l\'instant. Ajoute la première pour des estimations précises.';

  @override
  String fewMeasurements(int count) {
    return 'Ajoute encore $count mesures pour calculer ta vitesse de croissance.';
  }

  @override
  String goodMeasurements(int count) {
    return 'Tu as $count mesures. À 5, la précision sera bien meilleure.';
  }

  @override
  String get keepMeasuring =>
      'Continue à ajouter des mesures. Chaque nouvelle donnée améliore les estimations.';

  @override
  String get heightPrediction => 'Estimation de taille';

  @override
  String get predictedHeightAt21 => 'Taille estimée à 21 ans';

  @override
  String get predictionMethod =>
      'Calculé en combinant les données génétiques (parents), la vitesse de croissance, l\'IMC et l\'âge.';

  @override
  String get growthStatus => 'État de croissance';

  @override
  String get growthRemaining => 'Encore devant toi';

  @override
  String get growthBreakdown => 'D\'où viennent ces centimètres';

  @override
  String get geneticGainLabel => 'Gain génétique';

  @override
  String get lifestyleLabel => 'Mode de vie';

  @override
  String get geneticCeilingLabel => 'Plafond';

  @override
  String get reachableTargetHeight => 'Ta taille cible atteignable';

  @override
  String get geneticCeilingProgress => 'Progrès vers le plafond génétique';

  @override
  String get completionLabel => 'ACHÈVEMENT';

  @override
  String get growthVelocity => 'VITESSE DE CROISSANCE';

  @override
  String get noData => 'PAS DE DONNÉES';

  @override
  String growthRate(String rating) {
    return 'Taux de croissance : $rating';
  }

  @override
  String get bmi => 'IMC';

  @override
  String get calories => 'Calories';

  @override
  String get kcalDay => 'kcal/jour';

  @override
  String get daily => 'quotidien';

  @override
  String get protein => 'Protéines';

  @override
  String get minimum => 'minimum';

  @override
  String get age => 'Âge';

  @override
  String get male => 'Homme';

  @override
  String get female => 'Femme';

  @override
  String get yearlyPrediction => 'ESTIMATION ANNUELLE';

  @override
  String ageYear(int age) {
    return '$age ans';
  }

  @override
  String get progressTitle => 'Suivi des progrès';

  @override
  String get totalGrowth => 'Total';

  @override
  String get lastDiff => 'Dernière diff.';

  @override
  String get measurementCount => 'Mes.';

  @override
  String get heightChart => 'Graphique de taille';

  @override
  String get chartMinData => 'Au moins 2 mesures nécessaires pour le graphique';

  @override
  String get chartInstruction =>
      'Ajoute des mesures pour voir ta courbe de progression !';

  @override
  String get addMeasurementButton => 'AJOUTER UNE MESURE';

  @override
  String get measurementHistory => 'HISTORIQUE DES MESURES';

  @override
  String get deleteTitle => 'Supprimer la mesure';

  @override
  String get deleteMessage => 'Supprimer vraiment cette mesure ?';

  @override
  String get dismiss => 'Annuler';

  @override
  String get delete => 'Supprimer';

  @override
  String get newMeasurement => 'Nouvelle mesure de taille';

  @override
  String get routines => 'Routines';

  @override
  String streakDays(int days) {
    return '$days jours';
  }

  @override
  String get progressStatus => 'État de progression';

  @override
  String get completedLabel => 'Terminé !';

  @override
  String get all => 'Tout';

  @override
  String get exercise => 'Exercice';

  @override
  String get posture => 'Posture';

  @override
  String bestStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours',
      one: '$days jour',
    );
    return 'Record : $_temp0';
  }

  @override
  String get editProfile => 'Modifier le profil';

  @override
  String get editProfileSubtitle =>
      'Mettre à jour la taille, le poids et l\'âge';

  @override
  String get name => 'Nom';

  @override
  String birthDate(String date) {
    return 'Naissance : $date';
  }

  @override
  String get heightCm => 'Taille (cm)';

  @override
  String get weightKg => 'Poids (kg)';

  @override
  String get fatherHeight => 'Taille du père (cm)';

  @override
  String get motherHeight => 'Taille de la mère (cm)';

  @override
  String get notifications => 'Notifications';

  @override
  String get reminderNextLabel => 'Prochain rappel';

  @override
  String get reminderManageHint => 'Gère tes rappels';

  @override
  String get reminderOffCta => 'Activer les notifications';

  @override
  String get stateOn => 'Activé';

  @override
  String get stateOff => 'Désactivé';

  @override
  String get reminderMasterTitle => 'Notifications';

  @override
  String reminderActiveCount(int count) {
    return '$count rappels actifs';
  }

  @override
  String get reminderBuiltIn => 'Rappels intégrés';

  @override
  String get reminderYourOwn => 'Tes propres rappels';

  @override
  String get reminderAdd => 'Ajouter un rappel';

  @override
  String get reminderDays => 'Jours';

  @override
  String get reminderEveryDay => 'Tous les jours';

  @override
  String get reminderLabelHint => 'Qu\'est-ce qu\'on te rappelle ?';

  @override
  String get reminderEmptyHint =>
      'Ajoute le tien : entraînement, vitamines, étirements, ce dont tu as besoin.';

  @override
  String get reminderCustom => 'Rappel';

  @override
  String get reminderCustomBody => 'L\'heure que tu as fixée est arrivée.';

  @override
  String get reminderExercise => 'Exercice';

  @override
  String get reminderNutrition => 'Nutrition';

  @override
  String get reminderWater => 'Eau';

  @override
  String get reminderPosture => 'Posture';

  @override
  String get reminderRoutine => 'Routine quotidienne';

  @override
  String get reminderSleep => 'Sommeil';

  @override
  String get reminderMeasurement => 'Mesure de taille';

  @override
  String get notificationsOn => 'Rappels activés';

  @override
  String get notificationsOff => 'Rappels désactivés';

  @override
  String get premium => 'Passer à Premium';

  @override
  String get premiumSubtitle => 'Débloquer toutes les fonctionnalités';

  @override
  String get rateUs => 'Note-nous';

  @override
  String get rateSubtitle => 'Tu aimes l\'appli ? Donne-nous 5 étoiles !';

  @override
  String get share => 'Partager l\'appli';

  @override
  String get shareSubtitle => 'Parle de BeTaller à tes amis';

  @override
  String get shareText =>
      'J\'ai découvert mon potentiel de croissance avec BeTaller ! Essaie aussi : https://apps.apple.com/app/id6761445065';

  @override
  String get feedback => 'Donner un avis';

  @override
  String get feedbackSubtitle => 'Contacte-nous';

  @override
  String get resetData => 'Réinitialiser toutes les données';

  @override
  String get resetSubtitle => 'Toutes les données seront supprimées';

  @override
  String get resetTitle => 'Réinitialiser les données';

  @override
  String get resetMessage =>
      'Toutes les données seront supprimées et tu reviendras à l\'écran d\'accueil. Cette action est irréversible !';

  @override
  String get reset => 'Réinitialiser';

  @override
  String get premiumSoon => 'Premium bientôt disponible !';

  @override
  String get brandingSubtitle => 'Découvre ton potentiel de croissance';

  @override
  String get statistics => 'Statistiques';

  @override
  String get profileGroupSupport => 'Support';

  @override
  String get profileGroupAccount => 'Compte';

  @override
  String get profileGroupApp => 'Application';

  @override
  String get profileGroupDanger => 'Zone à risque';

  @override
  String profileMemberSince(String date) {
    return 'Depuis le $date';
  }

  @override
  String get profileYourJourney => 'Ton parcours';

  @override
  String get profileTotalGrowth => 'Total';

  @override
  String get currentStreak => 'Série actuelle';

  @override
  String get bestStreakLabel => 'Meilleure série';

  @override
  String get achievementLabel => 'Succès';

  @override
  String get achievements => 'Succès';

  @override
  String get achievementUnlockedTitle => '🏆 Succès débloqué !';

  @override
  String get reminderTapHint =>
      'Touche un rappel pour changer son heure et ses jours';

  @override
  String get earned => 'Obtenu !';

  @override
  String get notEarned => 'Pas encore obtenu';

  @override
  String get ok => 'OK';

  @override
  String get language => 'Langue';

  @override
  String get languageSubtitle => 'Changer la langue de l\'appli';

  @override
  String get onboardingTitle => 'BeTaller';

  @override
  String get onboardingSubtitle => 'Découvre ton potentiel de croissance';

  @override
  String get onboardingMeetYou => 'Faisons connaissance';

  @override
  String get onboardingInfoNeeded =>
      'Informations de base nécessaires pour l\'analyse.';

  @override
  String get gender => 'SEXE';

  @override
  String get birthDateLabel => 'DATE DE NAISSANCE';

  @override
  String get bodyMeasurements => 'Mensurations corporelles';

  @override
  String get bodyInfo =>
      'Il nous faut ta taille et ton poids actuels pour l\'analyse.';

  @override
  String get geneticData => 'Données génétiques';

  @override
  String get geneticInfo =>
      'La taille de tes parents détermine ton potentiel génétique.';

  @override
  String get pastHeights => 'Tailles passées';

  @override
  String get pastHeightsInfo =>
      'Entre les tailles dont tu te souviens à différents âges. Tu peux laisser des cases vides.';

  @override
  String get heightHint => 'Entre ta taille...';

  @override
  String get ageLabel => 'âge';

  @override
  String get habits => 'Tes habitudes';

  @override
  String get habitsInfo =>
      'Ton mode de vie influence directement les estimations.';

  @override
  String get weeklyExercise => 'Exercice hebdomadaire';

  @override
  String get dailySleep => 'Sommeil quotidien';

  @override
  String get nutritionQuality => 'QUALITÉ NUTRITIONNELLE';

  @override
  String get nutritionDesc =>
      'Apport en protéines, produits laitiers, légumes et fruits';

  @override
  String get nutritionBad => 'Mauvais';

  @override
  String get nutritionPoor => 'Faible';

  @override
  String get nutritionMedium => 'Moyen';

  @override
  String get nutritionGood => 'Bon';

  @override
  String get nutritionGreat => 'Excellent';

  @override
  String get startAnalysis => 'Démarrer l\'analyse';

  @override
  String get continueBtn => 'Continuer';

  @override
  String get analyzeBtn => 'Analyser';

  @override
  String get analyzing => 'Analyse en cours';

  @override
  String get analysisComplete => 'Terminé !';

  @override
  String get analysisDataReceivedTitle => 'Données reçues';

  @override
  String get analysisDataReceivedSubtitle => 'Ton analyse démarre...';

  @override
  String get yourScore => 'Ton score BeTaller';

  @override
  String get letsStart => 'C\'est parti';

  @override
  String get splashJourneySubtitle => 'Ton voyage commence. 🚀';

  @override
  String get splashPlanSubtitle =>
      'Ton plan personnalisé est prêt.\nOn découvre ton potentiel de taille ?';

  @override
  String get doneBtn => 'Terminé';

  @override
  String get analysisStep1 => 'Analyse des données génétiques...';

  @override
  String get analysisStep2 => 'Calcul de la vitesse de croissance...';

  @override
  String get analysisStep3 =>
      'Traitement des données de nutrition et sommeil...';

  @override
  String get analysisStep4 => 'Génération de l\'estimation de taille...';

  @override
  String get analysisStep5 => 'Calcul du score BeTaller...';

  @override
  String growthPotential(String cm, String unit) {
    return '+$cm $unit de potentiel de croissance';
  }

  @override
  String get heightAt21 => 'à 21 ans';

  @override
  String confidenceLevel(String pct) {
    return 'Niveau de confiance de $pct %';
  }

  @override
  String heightRange(String min, String max, String unit) {
    return 'Fourchette de $min - $max $unit';
  }

  @override
  String get currentLabel => 'ACTUEL';

  @override
  String get predictedLabel => 'PRÉDIT';

  @override
  String get yearlyPredictions => 'Estimations annuelles';

  @override
  String get tipMorningMeasure =>
      'Mesure-toi le matin. La pression sur les disques te fait perdre un peu de taille au fil de la journée, la mesure la plus précise est celle du matin.';

  @override
  String get tipProteinSpread =>
      'Répartis les protéines sur tous tes repas. Ne mange pas tout d\'un coup, prends des protéines à chaque repas.';

  @override
  String get tipGrowthHormone =>
      'L\'hormone de croissance atteint son pic pendant le sommeil. Sois endormi entre 22 h et 2 h !';

  @override
  String get tipVitaminD =>
      '15 minutes d\'exposition quotidienne au soleil augmentent la production de vitamine D. La vitamine D est essentielle à l\'absorption du calcium.';

  @override
  String get tipBarHanging =>
      'Se suspendre à la barre étire les épaules et le dos. Essaie 3x30 secondes par jour.';

  @override
  String get tipSwimming =>
      'La natation est le meilleur sport pour un entraînement complet du corps et le soutien de la croissance.';

  @override
  String get tipStress =>
      'Le stress freine l\'hormone de croissance. Réduis-le avec la méditation et le yoga.';

  @override
  String get routineMorningStretch => 'Étirements matinaux';

  @override
  String get routineMorningStretchDesc =>
      'Fais 10 minutes d\'étirements au réveil. Étire ta colonne et les muscles de tes jambes.';

  @override
  String get routineBarHanging => 'Suspension à la barre';

  @override
  String get routineBarHangingDesc =>
      'Suspends-toi à une barre pour étirer les épaules et le dos. 3 séries de 30 secondes.';

  @override
  String get routineCobraStretch => 'Étirement du cobra';

  @override
  String get routineCobraStretchDesc =>
      'Allonge-toi sur le ventre et soulève le haut du corps. Étire ta colonne. 3 séries de 15 secondes.';

  @override
  String get routineJumping => 'Exercices de saut';

  @override
  String get routineJumpingDesc =>
      'Corde à sauter ou squats sautés. Aide à renforcer les os. 3 séries de 20 répétitions.';

  @override
  String get routineSwimming => 'Natation ou basketball';

  @override
  String get routineSwimmingDesc =>
      'Pratique un sport que tu aimes pour gagner en forme et en force. Au moins 30 minutes.';

  @override
  String get routineYoga => 'Yoga et étirements du soir';

  @override
  String get routineYogaDesc =>
      'Routine de yoga et d\'étirements avant le coucher. Relâche le stress, détends tes muscles.';

  @override
  String get routineProtein => 'Apport en protéines';

  @override
  String get routineProteinDesc =>
      'Œufs, poulet, poisson, produits laitiers. Au moins 1,5 g/kg de protéines par jour.';

  @override
  String get routineCalcium => 'Calcium et vitamine D';

  @override
  String get routineCalciumDesc =>
      'Consomme du lait, du fromage, du yaourt. Expose-toi au soleil 15 min. Essentiel pour le développement osseux.';

  @override
  String get routineWater => 'Objectif d\'hydratation';

  @override
  String get routineWaterDesc =>
      'Bois au moins 2 à 3 litres d\'eau par jour. Essentiel pour le métabolisme et la croissance.';

  @override
  String get routineAvoidJunk => 'Éviter la malbouffe';

  @override
  String get routineAvoidJunkDesc =>
      'Évite le fast-food, les boissons sucrées et les aliments transformés.';

  @override
  String get routineSleep => 'Sommeil de qualité (8-10h)';

  @override
  String get routineSleepDesc =>
      'L\'hormone de croissance est libérée pendant le sommeil. Le meilleur créneau : de 22 h à 6 h.';

  @override
  String get routineNoScreen => 'Pause écran avant le coucher';

  @override
  String get routineNoScreenDesc =>
      'Range ton téléphone et ton ordinateur 1 heure avant le coucher. Ne bloque pas la production de mélatonine.';

  @override
  String get routinePosture => 'Vérification de la posture';

  @override
  String get routinePostureDesc =>
      'Garde le dos droit, les épaules en arrière. Vérifie toutes les heures. Une bonne posture = 2-3 cm de différence.';

  @override
  String get routineWallStand => 'Exercice contre le mur';

  @override
  String get routineWallStandDesc =>
      'Adosse-toi au mur : talons, hanches, épaules et tête contre le mur. Tiens 5 min.';

  @override
  String get routineSprintIntervals => 'Intervalles de sprint';

  @override
  String get routineSprintIntervalsDesc =>
      'Des sprints courts avec marche de récupération améliorent la forme et la force des jambes.';

  @override
  String get routineHiitWorkout => 'Entraînement HIIT';

  @override
  String get routineHiitWorkoutDesc =>
      'L\'entraînement fractionné à haute intensité améliore la forme et la force.';

  @override
  String get routineSquats => 'Squats au poids du corps';

  @override
  String get routineSquatsDesc =>
      'Les squats au poids du corps renforcent les jambes et les muscles de la posture.';

  @override
  String get routineDeadliftStretch => 'Étirement soulevé de terre';

  @override
  String get routineDeadliftStretchDesc =>
      'Étirement type soulevé de terre pour des ischio-jambiers souples et un dos plus fort.';

  @override
  String get routineOverheadPress => 'Développé militaire';

  @override
  String get routineOverheadPressDesc =>
      'Le développé au-dessus de la tête renforce les épaules et les muscles de la posture.';

  @override
  String get routineSkippingRope => 'Corde à sauter';

  @override
  String get routineSkippingRopeDesc =>
      'Les sauts répétés à la corde sollicitent les os des jambes et aident à les renforcer.';

  @override
  String get routinePilatesCore => 'Pilates, gainage';

  @override
  String get routinePilatesCoreDesc =>
      'Le Pilates et le gainage aident l\'alignement de la colonne et la posture.';

  @override
  String get routineInversionHang => 'Suspension inversée';

  @override
  String get routineInversionHangDesc =>
      'L\'inversion peut détendre les muscles du dos. Tout changement de taille est temporaire.';

  @override
  String get routineZincIntake => 'Aliments riches en zinc';

  @override
  String get routineZincIntakeDesc =>
      'Consomme des aliments riches en zinc tout au long de la journée pour la production d\'hormone de croissance.';

  @override
  String get routineVitaminDSunlight => 'Vitamine D et soleil';

  @override
  String get routineVitaminDSunlightDesc =>
      'Expose-toi au moins 15 minutes au soleil direct pour la synthèse de vitamine D et la croissance osseuse.';

  @override
  String get routineArginineFoods => 'Aliments riches en arginine';

  @override
  String get routineArginineFoodsDesc =>
      'Mange des aliments riches en arginine pour stimuler la sécrétion d\'hormone de croissance.';

  @override
  String get routineDailyCalories => 'Objectif calorique quotidien';

  @override
  String get routineDailyCaloriesDesc =>
      'Atteins ton objectif calorique quotidien. Manger trop peu ralentit la croissance.';

  @override
  String get routineSleepEnvironment => 'Optimiser l\'environnement de sommeil';

  @override
  String get routineSleepEnvironmentDesc =>
      'Crée une chambre sombre et fraîche pour maximiser la libération de mélatonine et d\'hormone de croissance.';

  @override
  String get routinePreSleepRoutine => 'Routine avant de dormir';

  @override
  String get routinePreSleepRoutineDesc =>
      'Une routine pré-sommeil régulière améliore la qualité du sommeil profond de 23 %.';

  @override
  String get routineNeckStretches => 'Étirements du cou';

  @override
  String get routineNeckStretchesDesc =>
      'Les étirements du cou soulagent la compression et améliorent l\'alignement cervical.';

  @override
  String get routineShoulderRolls => 'Rotations et ouvertures des épaules';

  @override
  String get routineShoulderRollsDesc =>
      'Ouvrir les épaules corrige la posture en avant et peut ajouter 1-2 cm en apparence.';

  @override
  String get achieveCommitment => 'Détermination';

  @override
  String get achieveCommitmentDesc =>
      'Entre toutes tes données, explore entièrement l\'appli et commence à l\'utiliser';

  @override
  String get achieveFirstDay => 'Premier pas';

  @override
  String get achieveFirstDayDesc => 'Termine ton premier jour';

  @override
  String get achieveThreeStreak => 'Série de 3 jours';

  @override
  String get achieveThreeStreakDesc => 'Complète tes routines 3 jours de suite';

  @override
  String get achieveWeekStreak => 'Série de 7 jours';

  @override
  String get achieveWeekStreakDesc => 'Complète tes routines 7 jours de suite';

  @override
  String get achieveTwoWeekStreak => 'Série de 14 jours';

  @override
  String get achieveTwoWeekStreakDesc => 'Continue pendant 14 jours d\'affilée';

  @override
  String get achieveMonthStreak => 'Série de 30 jours';

  @override
  String get achieveMonthStreakDesc => 'Complète 30 jours de suite';

  @override
  String get achieveTwoMonthStreak => 'Série de 60 jours';

  @override
  String get achieveTwoMonthStreakDesc => 'Complète 60 jours de suite';

  @override
  String get achieveHundredStreak => 'Série de 100 jours';

  @override
  String get achieveHundredStreakDesc => 'Complète 100 jours de suite';

  @override
  String get achieveFirstMeasure => 'Première mesure';

  @override
  String get achieveFirstMeasureDesc =>
      'Enregistre ta première mesure de taille';

  @override
  String get achieveThreeMeasures => 'Suivi régulier';

  @override
  String get achieveThreeMeasuresDesc => 'Enregistre 3 mesures de taille';

  @override
  String get achieveFiveMeasures => 'Suivi assidu';

  @override
  String get achieveFiveMeasuresDesc => 'Enregistre 5 mesures de taille';

  @override
  String get achieveTenMeasures => 'Chasseur de données';

  @override
  String get achieveTenMeasuresDesc => 'Enregistre 10 mesures de taille';

  @override
  String get achieveFirstCm => 'Premier centimètre';

  @override
  String get achieveFirstCmDesc => 'Enregistre 1 cm de croissance au total';

  @override
  String get achieveThreeCm => '3 cm de croissance';

  @override
  String get achieveThreeCmDesc => 'Enregistre 3 cm de croissance au total';

  @override
  String get achieveFiveCm => '5 cm de croissance';

  @override
  String get achieveFiveCmDesc => 'Enregistre 5 cm de croissance au total';

  @override
  String get achieveTenCm => '10 cm de croissance';

  @override
  String get achieveTenCmDesc => 'Enregistre 10 cm de croissance au total';

  @override
  String get quote1 => 'Sois meilleur qu\'hier, chaque jour.';

  @override
  String get quote2 =>
      'La croissance ne se fait pas en une nuit, mais chaque nuit t\'en rapproche.';

  @override
  String get quote3 => 'La croissance demande de la patience, continue !';

  @override
  String get quote4 =>
      'Le pas que tu fais aujourd\'hui construit les fondations de demain.';

  @override
  String get quote5 => 'La discipline commence là où la motivation s\'arrête.';

  @override
  String get quote6 => 'Ton corps te remerciera, continue !';

  @override
  String get quote7 => 'C\'est toi qui fixes les limites de ton potentiel.';

  @override
  String get quote8 => 'Les petits pas créent de grands changements.';

  @override
  String get quote9 => 'Le meilleur investissement, c\'est en soi-même.';

  @override
  String get quote10 => 'Tu te rapproches de ton objectif chaque jour.';

  @override
  String get quote11 =>
      'Le changement est difficile, mais le regret l\'est encore plus.';

  @override
  String get quote12 => 'Ton corps est un temple, prends-en soin.';

  @override
  String get quote13 => 'Ton rival, c\'est toi hier. Fais mieux aujourd\'hui !';

  @override
  String get quote14 => 'BeTaller = patience + discipline + conviction';

  @override
  String get quote15 => 'Crois en toi, le chemin te façonnera.';

  @override
  String get quote16 =>
      'Ne dis pas « je ne peux pas » aujourd\'hui, et tu n\'auras rien à regretter demain.';

  @override
  String get quote17 => 'Progresse chaque jour, même si ce n\'est que de 1 %.';

  @override
  String get quote18 => 'Le miroir montrera tes progrès, sois patient.';

  @override
  String get bmiNormal => 'Normal';

  @override
  String get bmiUnderweight => 'Insuffisance pondérale';

  @override
  String get bmiOverweight => 'Surpoids';

  @override
  String get bmiObese => 'Obésité';

  @override
  String get velocityExcellent => 'Excellente';

  @override
  String get velocityNormal => 'Normale';

  @override
  String get velocitySlow => 'Lente';

  @override
  String get velocityVeryLow => 'Très faible';

  @override
  String durationMinutes(String min) {
    return '$min min';
  }

  @override
  String get durationAllDay => 'Toute la journée';

  @override
  String get durationNight => 'Nuit';

  @override
  String durationHours(String hours) {
    return '$hours heures';
  }

  @override
  String get onboardingStep1 => 'Entre tes informations personnelles';

  @override
  String get onboardingStep2 => 'Partage tes tailles passées';

  @override
  String get onboardingStep3 => 'Évalue tes habitudes';

  @override
  String get onboardingStep4 => 'Découvre ton estimation et ton score';

  @override
  String get hoursShort => 'h';

  @override
  String get selectLanguage => 'Choisir la langue';

  @override
  String get systemLanguage => 'Langue du système';

  @override
  String get emailSubject => 'Avis sur BeTaller';

  @override
  String get pastHeightsTip =>
      'Tu peux laisser les âges inconnus vides. Entrer 1-2 tailles passées suffit.';

  @override
  String get obPastHeightsTitle => 'Tailles passées';

  @override
  String get obPastHeightsSubPart1 =>
      'Tes tailles passées rendent ton estimation plus précise.';

  @override
  String get obPastHeightsSubPart2 => ' ';

  @override
  String obHowTallAtAge(String age) {
    return 'Quelle était ta taille à $age ans ?';
  }

  @override
  String get obSkip => 'Passer';

  @override
  String get obNext => 'Suivant';

  @override
  String get obSkipAll => 'Tout passer';

  @override
  String get currentSuffix => '(actuel)';

  @override
  String personalizedProtein(String amount) {
    return 'Œufs, poulet, poisson, produits laitiers. Mange au moins $amount g de protéines par jour.';
  }

  @override
  String personalizedWater(String amount) {
    return 'Bois au moins $amount L d\'eau par jour. Essentiel pour le métabolisme et la croissance.';
  }

  @override
  String personalizedSleep(String hours) {
    return 'L\'hormone de croissance est libérée pendant le sommeil. Dors au moins $hours heures. Le meilleur créneau : de 22 h à 6 h.';
  }

  @override
  String personalizedCalcium(String calories) {
    return 'Consomme lait, fromage, yaourt. 15 min de soleil. Objectif calorique : $calories kcal.';
  }

  @override
  String get scoreS => 'Excellent ! Tu atteins le sommet de ton potentiel.';

  @override
  String get scoreA =>
      'Super ! De petites améliorations peuvent te mener au sommet.';

  @override
  String get scoreB =>
      'Sur la bonne voie. Concentre-toi un peu plus sur les routines et la nutrition.';

  @override
  String get scoreC =>
      'Des améliorations sont possibles. Des routines régulières feront la différence.';

  @override
  String get scoreD => 'Potentiel élevé mais tu dois passer à l\'action.';

  @override
  String get scoreF =>
      'Commence maintenant ! Un petit pas chaque jour fait une grande différence.';

  @override
  String get cmPerYear => 'cm/an';

  @override
  String get howToDoIt => 'Comment faire';

  @override
  String get musclesTargeted => 'Muscles et os ciblés';

  @override
  String get scientificBasis => 'Base scientifique';

  @override
  String setXofY(String current, String total) {
    return 'Série $current sur $total';
  }

  @override
  String restBeforeSet(String set) {
    return 'Repos avant la série $set';
  }

  @override
  String get allSetsComplete => 'Toutes les séries terminées !';

  @override
  String get setTimer => 'Minuteur de série';

  @override
  String get setTracker => 'Suivi des séries';

  @override
  String get builtInTimer => 'Minuteur intégré';

  @override
  String get markComplete => 'Marquer comme terminé';

  @override
  String get markIncomplete => 'Marquer comme non terminé';

  @override
  String get done => 'Terminé';

  @override
  String get doneExclamation => 'Terminé !';

  @override
  String get start => 'Démarrer';

  @override
  String get pause => 'Pause';

  @override
  String get resetTimer => 'Réinitialiser';

  @override
  String get skipRest => 'Passer le repos';

  @override
  String get restart => 'Recommencer';

  @override
  String get perSet => 'par série';

  @override
  String get rest => 'REPOS';

  @override
  String get reps => 'reps';

  @override
  String get difficultyBeginner => 'Débutant';

  @override
  String get difficultyIntermediate => 'Intermédiaire';

  @override
  String get difficultyAdvanced => 'Avancé';

  @override
  String get learnTitle => 'Apprendre';

  @override
  String get learnSubtitle => 'Connaissances scientifiques pour la croissance';

  @override
  String get categoryAll => 'Tout';

  @override
  String get categoryScience => 'Science';

  @override
  String get categoryNutrition => 'Nutrition';

  @override
  String get categoryExercise => 'Exercice';

  @override
  String get categorySleep => 'Sommeil';

  @override
  String get categoryMyths => 'Mythes';

  @override
  String get scientificReferences => 'Références scientifiques';

  @override
  String get relatedRoutines => 'Routines associées';

  @override
  String get nutritionTitle => 'Nutrition';

  @override
  String get sectionMealPlan => 'Plan repas';

  @override
  String get sectionNutrients => 'Nutriments';

  @override
  String get sectionFoods => 'Aliments';

  @override
  String get sectionSupplements => 'Compléments';

  @override
  String todaysPlan(String day) {
    return 'Plan du jour, $day';
  }

  @override
  String get breakfast => 'Petit-déjeuner';

  @override
  String get lunch => 'Déjeuner';

  @override
  String get dinner => 'Dîner';

  @override
  String get snacks => 'Collations';

  @override
  String get searchFoods => 'Rechercher des aliments...';

  @override
  String nFoods(String count) {
    return '$count aliments';
  }

  @override
  String dailyLabel(String amount) {
    return 'Quotidien : $amount';
  }

  @override
  String get dailyNeedByAge => 'BESOIN QUOTIDIEN PAR ÂGE';

  @override
  String agePrefix(String range) {
    return 'Âge $range';
  }

  @override
  String get topFoodSources => 'MEILLEURES SOURCES ALIMENTAIRES';

  @override
  String get categoryDairy => 'Produits laitiers';

  @override
  String get categoryMeatFish => 'Viande et poisson';

  @override
  String get categoryVegetables => 'Légumes';

  @override
  String get categoryFruits => 'Fruits';

  @override
  String get categoryGrains => 'Céréales et légumineuses';

  @override
  String get categoryNutsSeeds => 'Noix et graines';

  @override
  String get weeklyReportTitle => 'Rapport hebdo';

  @override
  String get weeklyScoreLabel => 'Score de la semaine';

  @override
  String get weeklyDailyCompletion => 'Jour par jour';

  @override
  String get weeklyHabits => 'Habitudes';

  @override
  String get overview => 'Aperçu';

  @override
  String get routinesLabel => 'Routines';

  @override
  String get streakLabel => 'Série';

  @override
  String get heightLabel => 'Taille';

  @override
  String get weightLabel => 'Poids';

  @override
  String get dadLabel => 'Papa';

  @override
  String get motherLabel => 'Maman';

  @override
  String get metricShort => 'Métrique';

  @override
  String get imperialShort => 'Impérial';

  @override
  String get dailyScores => 'Scores quotidiens';

  @override
  String get waterToday2 => 'Eau aujourd\'hui';

  @override
  String get sleepToday => 'Sommeil aujourd\'hui';

  @override
  String get routineCompletion => 'Complétion des routines';

  @override
  String get xpAndLevel => 'XP et niveau';

  @override
  String xpToNextLevel(String xp) {
    return '$xp XP pour le prochain niveau';
  }

  @override
  String get activeChallenges => 'Défis actifs';

  @override
  String nOfMCompleted(String n, String m) {
    return '$n/$m terminés';
  }

  @override
  String get shareYourProgress => 'Partage tes progrès';

  @override
  String get shareComingSoon =>
      'Fonctionnalité de partage bientôt disponible !';

  @override
  String get premiumTest => 'Premium (test)';

  @override
  String get premiumActive => 'Actif';

  @override
  String get premiumFree => 'Gratuit';

  @override
  String get weeklyReportMenu => 'Rapport hebdo';

  @override
  String get weeklyReportMenuSubtitle => 'Le résumé de tes progrès';

  @override
  String get unlockGrowthPotential => 'Libère tout ton potentiel de croissance';

  @override
  String get featureGrowthAnalysis => 'Analyse de croissance et score';

  @override
  String get featureHeightPrediction => 'Estimation de taille';

  @override
  String get featureAllRoutines => 'Les 14 routines quotidiennes';

  @override
  String get featureWaterSleep => 'Suivi eau et sommeil';

  @override
  String get featureProgress => 'Progrès et mesures';

  @override
  String get featureAchievements => 'Succès et séries';

  @override
  String get planMonthly => 'Mensuel';

  @override
  String get planYearly => 'Annuel';

  @override
  String get bestValue => 'MEILLEURE OFFRE';

  @override
  String get premiumLabel => 'Premium';

  @override
  String lvl(String level) {
    return 'NIV $level';
  }

  @override
  String get levelBeginner => 'Débutant';

  @override
  String get levelStarter => 'Novice';

  @override
  String get levelCommitted => 'Engagé';

  @override
  String get levelDedicated => 'Dévoué';

  @override
  String get levelConsistent => 'Régulier';

  @override
  String get levelFocused => 'Concentré';

  @override
  String get levelDetermined => 'Déterminé';

  @override
  String get levelDisciplined => 'Discipliné';

  @override
  String get levelStrong => 'Fort';

  @override
  String get levelAdvanced => 'Avancé';

  @override
  String get levelExpert => 'Expert';

  @override
  String get levelMaster => 'Maître';

  @override
  String get levelElite => 'Élite';

  @override
  String get levelChampion => 'Champion';

  @override
  String get levelLegend => 'Légende';

  @override
  String get levelTitan => 'Titan';

  @override
  String get levelMythic => 'Mythique';

  @override
  String get levelImmortal => 'Immortel';

  @override
  String get levelTranscendent => 'Transcendant';

  @override
  String get levelUltimate => 'Ultime';

  @override
  String get challengeCompleteAllRoutines => 'Compléter toutes les routines';

  @override
  String get challengeCompleteAllRoutinesDesc =>
      'Terminer chaque routine aujourd\'hui';

  @override
  String get challengeHydrationHero => 'Héros de l\'hydratation';

  @override
  String get challengeHydrationHeroDesc =>
      'Atteindre l\'objectif d\'eau quotidien';

  @override
  String get challengeEarlySleeper => 'Couche-tôt';

  @override
  String get challengeEarlySleeperDesc => 'Enregistrer 8+ heures de sommeil';

  @override
  String get challengeExerciseTrio => 'Trio d\'exercices';

  @override
  String get challengeExerciseTrioDesc => 'Terminer 3 routines d\'exercice';

  @override
  String get challengeMorningStretch => 'Étirement matinal';

  @override
  String get challengeMorningStretchDesc => 'Faire des étirements avant 9 h';

  @override
  String get challenge7DayWarrior => 'Guerrier 7 jours';

  @override
  String get challenge7DayWarriorDesc =>
      'Compléter toutes les routines pendant 7 jours consécutifs';

  @override
  String get challengeGrowthTracker => 'Suivi de croissance';

  @override
  String get challengeGrowthTrackerDesc =>
      'Enregistrer une mesure de taille cette semaine';

  @override
  String get challengeHydrationWeek => 'Semaine hydratation';

  @override
  String get challengeHydrationWeekDesc =>
      'Atteindre l\'objectif d\'eau 5 jours cette semaine';

  @override
  String get challengeFitnessChampion => 'Champion fitness';

  @override
  String get challengeFitnessChampionDesc =>
      'Terminer 15 routines d\'exercice cette semaine';

  @override
  String get challengeSleepMaster => 'Maître du sommeil';

  @override
  String get challengeSleepMasterDesc =>
      'Enregistrer 8+ heures de sommeil pendant 5 jours';

  @override
  String get performanceDashboard => 'TABLEAU DE PERFORMANCE';

  @override
  String get tierA => 'NIVEAU A';

  @override
  String get tierB => 'NIVEAU B';

  @override
  String get tierC => 'NIVEAU C';

  @override
  String get tierD => 'NIVEAU D';

  @override
  String get tierE => 'NIVEAU E';

  @override
  String get maxTierReached => 'NIVEAU MAXIMUM ATTEINT';

  @override
  String nextTierHint(String tier, String pts) {
    return 'Prochain : $tier · +$pts pts requis';
  }

  @override
  String get premiumBadge => 'Premium';

  @override
  String get manageRoutines => 'Gérer les routines';

  @override
  String get manageRoutinesSubtitle =>
      'Affiche ou masque les routines de ta liste du jour';

  @override
  String nVisibleOfTotal(String visible, String total) {
    return '$visible sur $total actives';
  }

  @override
  String get showAll => 'Tout afficher';

  @override
  String get hideAll => 'Tout masquer';

  @override
  String get heightAnalysis => 'Analyse de taille';

  @override
  String get heightVsPopulation =>
      'Ta position sur la courbe de croissance CDC';

  @override
  String get globalAveragesTable => 'Taille moyenne par âge (CDC)';

  @override
  String get standingTall => 'Grand pour ton âge';

  @override
  String get standingAboveAverage => 'Au-dessus de la moyenne';

  @override
  String get standingBelowAverage => 'En dessous de la moyenne';

  @override
  String get standingShort => 'En dessous de ton âge';

  @override
  String get yourHeightStanding => 'TON CLASSEMENT EN TAILLE';

  @override
  String get bellCurveCaption => 'Répartition de la taille à ton âge';

  @override
  String get bellShorterThanYou => 'plus petits que toi';

  @override
  String get yourHeight => 'Toi';

  @override
  String peerAvg(int age) {
    return 'Moy. $age ans';
  }

  @override
  String get aboveAvg => 'Au-dessus';

  @override
  String get belowAvg => 'En dessous';

  @override
  String get whoDataSource => 'Courbes de croissance CDC (États-Unis)';

  @override
  String get percentileShort5 => '5e';

  @override
  String get percentileShort50 => '50e';

  @override
  String get percentileShort95 => '95e';

  @override
  String get youLabel => 'Toi';

  @override
  String get avgHeightLabel => 'MOY';

  @override
  String get percentileLabel => 'PCT';

  @override
  String get diffLabel => 'DIFF';

  @override
  String get whoSourceNote =>
      'Source : courbes de croissance CDC 2000 des États-Unis (taille pour l\'âge, 2 à 20 ans). Les percentiles te comparent à la population américaine et peuvent varier selon le pays.';

  @override
  String get quickPhotos => 'Photos';

  @override
  String get quickPosture => 'Posture';

  @override
  String get quickWellness => 'Bien-être';

  @override
  String get quickRecipes => 'Recettes';

  @override
  String get wellnessTitle => 'Suivi bien-être';

  @override
  String get wellnessHeader => 'BIEN-ÊTRE';

  @override
  String get wellnessSubtitle =>
      'Suis les facteurs qui influencent ta croissance';

  @override
  String get caffeineToday => 'Caféine du jour';

  @override
  String get withinLimits => 'Dans les limites saines';

  @override
  String get approachingLimit => 'Proche de la limite';

  @override
  String get overLimit => 'Limite dépassée, affecte l\'HGH';

  @override
  String get resetToday => 'Réinitialiser aujourd\'hui';

  @override
  String get stressToday => 'Stress aujourd\'hui';

  @override
  String get stressVeryCalmLabel => 'Très calme, idéal pour la croissance';

  @override
  String get stressCalmLabel => 'Calme';

  @override
  String get stressNeutralLabel => 'Neutre';

  @override
  String get stressStressedLabel => 'Stressé';

  @override
  String get stressVeryStressedLabel =>
      'Très stressé, le cortisol bloque l\'HGH';

  @override
  String get stressTapToLog => 'Touche pour noter ton humeur du jour';

  @override
  String get todaysJournal => 'Journal du jour';

  @override
  String get journalNoNote => '(pas de note)';

  @override
  String get journalEdit => 'Modifier';

  @override
  String get journalHowWasToday => 'Et ta journée ?';

  @override
  String get journalSaved => 'Journal enregistré · +5 XP';

  @override
  String get journalSaveEntry => 'Enregistrer';

  @override
  String get weeklyInsight => 'Bilan hebdomadaire';

  @override
  String get weeklyInsightCaffeine => 'CAFÉINE';

  @override
  String get weeklyInsightStress => 'STRESS';

  @override
  String get weeklyInsightMood => 'HUMEUR';

  @override
  String get wellnessInfoTitle => 'Pourquoi le bien-être compte';

  @override
  String get wellnessInfoBody =>
      'La caféine perturbe le sommeil profond, moment où la majorité de l\'hormone de croissance (HGH) est libérée. Le stress chronique augmente le cortisol, qui supprime directement l\'HGH. Tenir un journal aide à maintenir les habitudes qui soutiennent la croissance.';

  @override
  String get wellnessInfoGotIt => 'Compris';

  @override
  String get insightCaffeineHigh =>
      'Ta consommation de caféine est élevée cette semaine. Essaie de réduire pour mieux dormir et pour l\'HGH.';

  @override
  String get insightStressHigh =>
      'Ton stress est élevé cette semaine. Essaie des exercices de respiration : le cortisol bloque la croissance.';

  @override
  String get insightMoodLow =>
      'L\'humeur est basse récemment. Le soleil, le sommeil et l\'exercice léger aident.';

  @override
  String get insightGreat =>
      'Excellent équilibre cette semaine. Ton bien-être soutient une croissance optimale.';

  @override
  String get insightDefault =>
      'Ton bien-être est sur la bonne voie. Continue à noter pour des analyses plus fines.';

  @override
  String get insightNeedMoreData =>
      'Note encore quelques jours pour voir les analyses.';

  @override
  String get progressPhotosTitle => 'Photos de progression';

  @override
  String get progressPhotosHeader => 'PHOTOS DE PROGRESSION';

  @override
  String get progressPhotosSubtitle => 'Suis ton évolution en images';

  @override
  String get addProgressPhoto => 'Ajouter une photo';

  @override
  String get captureJourney => 'Garde ton évolution en photos';

  @override
  String get takePhoto => 'Prendre une photo';

  @override
  String get chooseFromLibrary => 'Choisir dans la galerie';

  @override
  String get deletePhotoTitle => 'Supprimer la photo ?';

  @override
  String get deletePhotoBody =>
      'Cette photo sera retirée de ta chronologie de progression.';

  @override
  String get timelineTab => 'Chronologie';

  @override
  String photoLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'photos',
      one: 'photo',
    );
    return '$_temp0';
  }

  @override
  String photoGainInDays(String cm, int days, String unit) {
    return '$cm $unit en $days jours';
  }

  @override
  String dayLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'jours',
      one: 'jour',
    );
    return '$_temp0';
  }

  @override
  String cmGained(String unit) {
    return '$unit gagnés';
  }

  @override
  String get firstPhotoMessage =>
      'Prends ta première photo pour suivre tes progrès en images.';

  @override
  String get takeFirstPhoto => 'Première photo';

  @override
  String get beforeAfter => 'AVANT / APRÈS';

  @override
  String get beforeLabel => 'AVANT';

  @override
  String get afterLabel => 'APRÈS';

  @override
  String get yourHeightDialog => 'Ta taille';

  @override
  String get heightDialogMessage => 'Entre ta taille actuelle pour cette photo';

  @override
  String get postureAnalysisTitle => 'Analyse de posture';

  @override
  String get postureCoachHeader => 'COACH POSTURE';

  @override
  String get postureCoachSubtitle => 'Contrôle avec ta photo de profil';

  @override
  String get latestScore => 'DERNIER SCORE';

  @override
  String get latestAnalysis => 'DERNIÈRE ANALYSE';

  @override
  String get headPosition => 'Position de la tête';

  @override
  String get progressLabel => 'PROGRÈS';

  @override
  String get choosePhotoSource => 'Choisir la source photo';

  @override
  String get sideProfileHint => 'Profil latéral, corps entier dans le cadre';

  @override
  String get howToTakePhoto => 'COMMENT PRENDRE LA PHOTO';

  @override
  String get takePosturePhoto => 'Photo de posture';

  @override
  String get postureExcellent => 'Excellent';

  @override
  String get postureGood => 'Bon';

  @override
  String get postureNeedsWork => 'À améliorer';

  @override
  String get posturePoor => 'Mauvais';

  @override
  String get recommendedExercises => 'EXERCICES RECOMMANDÉS';

  @override
  String get postureWallStand => 'Posture au mur';

  @override
  String get postureWallStandDesc =>
      'Tiens-toi dos au mur pendant 2 minutes par jour.';

  @override
  String get postureChestOpener => 'Ouverture du thorax';

  @override
  String get postureChestOpenerDesc =>
      'Ouvre les pectoraux serrés qui tirent les épaules vers l\'avant.';

  @override
  String get postureChinTucks => 'Rentrée du menton';

  @override
  String get postureChinTucksDesc =>
      'Corrige la tête vers l\'avant, 3×10 répétitions.';

  @override
  String get postureDeadbug => 'Deadbug';

  @override
  String get postureDeadbugDesc =>
      'Renforce les abdos profonds pour contrôler la cambrure.';

  @override
  String get recipesTitle => 'Recettes';

  @override
  String get recipesHeader => 'RECETTES';

  @override
  String get recipesSubtitle => 'Nourris ta croissance';

  @override
  String get recipesCategoryAll => 'Toutes';

  @override
  String get recipesCategoryBreakfast => 'Petit-déjeuner';

  @override
  String get recipesCategoryLunch => 'Déjeuner';

  @override
  String get recipesCategoryDinner => 'Dîner';

  @override
  String get recipesCategorySnack => 'Collation';

  @override
  String get recipesGoalAll => 'Tous';

  @override
  String get recipeDiffEasy => 'Facile';

  @override
  String get recipeDiffMedium => 'Moyen';

  @override
  String get recipeDiffHard => 'Difficile';

  @override
  String get recipesFilterType => 'TYPE';

  @override
  String get recipesFilterNutrient => 'RICHE EN';

  @override
  String get recipesGoalVitaminD => 'Vitamine D';

  @override
  String get recipesGoalZinc => 'Zinc';

  @override
  String get recipesGoalMagnesium => 'Magnésium';

  @override
  String recipesCountLabel(int count) {
    return '$count recettes';
  }

  @override
  String get recipeIngredients => 'Ingrédients';

  @override
  String get recipeSteps => 'Préparation';

  @override
  String get recipesGoalProtein => 'Riche en protéines';

  @override
  String get recipesGoalCalcium => 'Calcium';

  @override
  String get recipesGoalOmega3 => 'Oméga-3';

  @override
  String get recipesGoalIron => 'Fer';

  @override
  String get recipesNoMatch => 'Aucune recette ne correspond à ces filtres';

  @override
  String get recipesIngredients => 'Ingrédients';

  @override
  String get recipesInstructions => 'Instructions';

  @override
  String get recipesClose => 'FERMER';

  @override
  String get recipesAboutTitle => 'À propos des recettes';

  @override
  String get recipesAboutBody =>
      'Des recettes sélectionnées pour nourrir ta croissance. Filtre par type de repas ou objectif nutritionnel pour trouver celle qui colle à ton plan.';

  @override
  String get animHintSpinalDecomp => 'Étirement épaules et dos';

  @override
  String get animHintGravityReversal => 'Détente du dos';

  @override
  String get animHintImpactBones => 'Impact utile pour les os';

  @override
  String get animHintHighImpact => 'Impact fort pour les os';

  @override
  String get animHintMetabolicBurst => 'Entraînement métabolique intense';

  @override
  String get animHintFullBodyStretch => 'Étirement complet du réveil';

  @override
  String get animHintSpinalExtension => 'Extension de la colonne';

  @override
  String get animHintCervicalDecomp => 'Détente de la nuque';

  @override
  String get animHintShoulderMobility => 'Mobilité des épaules';

  @override
  String get animHintFullBodyMotion => 'Mouvement complet du corps';

  @override
  String get animHintPosteriorChain => 'Étirement de la chaîne postérieure';

  @override
  String get animHintMuscleGrowth => 'Carburant de croissance musculaire';

  @override
  String get animHintBoneDensity => 'Soutien de la densité osseuse';

  @override
  String get animHintSpinalDisc => 'Hydratation des disques';

  @override
  String get animHintCleanNutrition => 'Alimentation saine';

  @override
  String get animHintIgf1 => 'Optimisation de l\'IGF-1';

  @override
  String get animHintHghAmino => 'Acide aminé précurseur de l\'HGH';

  @override
  String get animHintCalciumAbsorption => 'Absorption du calcium';

  @override
  String get animHintSpinalAlignment => 'Alignement de la colonne';

  @override
  String get animHintPostureCorrection => 'Correction de la posture';

  @override
  String get animHintMindBody => 'Équilibre corps-esprit';

  @override
  String get animHintCoreStability => 'Gainage et stabilité';

  @override
  String get animHintLegPower => 'Force des jambes';

  @override
  String get animHintVerticalPower => 'Puissance verticale';

  @override
  String get animHintHghSurge => 'Entraînement à haute intensité';

  @override
  String get animHintPeakHgh => 'Pic de libération de l\'HGH';

  @override
  String get animHintMelatonin => 'Optimisation de la mélatonine';

  @override
  String get animHintDeepSleep => 'Préparer un sommeil profond';

  @override
  String get animHintSleepOpt => 'Optimisation du sommeil';

  @override
  String get animHintExercise => 'Exercice';

  @override
  String get formMorningStretch =>
      'Commence par des rotations du cou, puis étire tout le corps. Tiens chaque étirement 20 à 30 secondes, sans à-coups.';

  @override
  String get formBarHanging =>
      'Saisis la barre à largeur d\'épaules, détends ton corps et sens l\'étirement dans les épaules et le dos. Évite de te balancer.';

  @override
  String get formCobraStretch =>
      'Allonge-toi sur le ventre, mains sous les épaules. Pousse lentement le buste vers le haut en gardant les hanches au sol. Regarde vers le haut.';

  @override
  String get formJumping =>
      'Fais des squats sautés ou de la corde à sauter. Atterris en douceur sur l\'avant des pieds. Repose-toi 30 secondes entre les séries.';

  @override
  String get formSwimmingBasketball =>
      'Choisis la natation (crawl ou dos) ou le basket. Mise sur les sauts, l\'extension des bras et l\'amplitude complète.';

  @override
  String get formEveningYoga =>
      'Enchaîne des postures douces : chat-vache, enfant, chien tête en bas, flexion avant. Respire profondément et tiens chacune 30 à 60 secondes.';

  @override
  String get formSprintIntervals =>
      'Échauffe-toi 5 minutes, puis sprinte à fond pendant 30 secondes. Récupère 90 secondes en marchant ou en trottinant. Recommence.';

  @override
  String get formHiitWorkout =>
      'Enchaîne burpees, mountain climbers et squats sautés à intensité maximale pendant 45 secondes, puis repose-toi 15 secondes.';

  @override
  String get formSquats =>
      'Pieds écartés à la largeur des épaules. Descends jusqu\'à ce que tes cuisses soient parallèles au sol. Dos droit, genoux derrière les orteils.';

  @override
  String get formDeadliftStretch =>
      'Pieds écartés à la largeur des hanches, penche-toi depuis les hanches en gardant le dos plat. Va vers tes orteils et sens l\'étirement derrière les cuisses et dans le dos.';

  @override
  String get formOverheadPress =>
      'Debout, bien droit, pousse les bras au-dessus de la tête jusqu\'à les tendre. Prends des charges légères ou aucune. Serre les abdos et évite de cambrer le dos.';

  @override
  String get formSkippingRope =>
      'Saute à pieds joints et atterris en douceur sur l\'avant des pieds. Fais des sauts bas et réguliers. Repose-toi entre les séries.';

  @override
  String get formPilatesCore =>
      'Enchaîne planche, dead bug, bird dog, pont et levées de jambes. Concentre-toi sur des mouvements contrôlés et la respiration.';

  @override
  String get formInversionHang =>
      'Utilise une table d\'inversion ou des bottes de suspension. Commence par une légère inclinaison et augmente peu à peu. Reste sur des durées courtes.';

  @override
  String get formProtein =>
      'Répartis tes protéines sur 3-4 repas. Mange des œufs, du poulet, du poisson, des produits laitiers et des légumineuses.';

  @override
  String get formCalciumVitaminD =>
      'Prends 3 portions de produits laitiers par jour et expose-toi 15 minutes au soleil pour que ton corps fabrique de la vitamine D.';

  @override
  String get formWater =>
      'Bois de l\'eau régulièrement tout au long de la journée. Garde une gourde avec toi et mets des rappels toutes les heures.';

  @override
  String get formAvoidJunk =>
      'Remplace le fast-food par des aliments bruts. Échange les boissons sucrées contre de l\'eau. Lis les étiquettes et évite les ingrédients transformés.';

  @override
  String get formZincIntake =>
      'Ajoute de la viande rouge, des graines de courge, des pois chiches, des noix de cajou et des huîtres à tes repas. Vise 8-11 mg par jour.';

  @override
  String get formVitaminDSunlight =>
      'Expose tes bras et ton visage au soleil direct pendant 15 minutes, de préférence avant midi. Pas besoin de crème solaire pour une durée aussi courte.';

  @override
  String get formArginineFoods =>
      'Ajoute des noix, des graines, de la dinde, du poulet, du soja et des produits laitiers à tes repas. Idéal avant de dormir.';

  @override
  String get formDailyCalories =>
      'Répartis tes calories sur 3 à 5 repas et ne saute pas le petit-déjeuner. Privilégie les aliments complets aux calories vides.';

  @override
  String get formQualitySleep =>
      'Couche-toi avant 22 h. Garde la chambre sombre et fraîche. Plus de caféine après 14 h.';

  @override
  String get formNoScreen =>
      'Mets une alarme 1 heure avant le coucher. Range tous les écrans. Lis un livre ou fais des étirements doux à la place.';

  @override
  String get formSleepEnvironment =>
      'Utilise des rideaux occultants, garde la chambre entre 18 et 20 °C et éteins toutes les sources de lumière. Dors sur un matelas et un oreiller confortables.';

  @override
  String get formPreSleepRoutine =>
      'Commence 30 minutes avant de dormir : baisse la lumière, lis un livre, fais des exercices de respiration, évite ce qui excite.';

  @override
  String get formPostureCheck =>
      'Tiens-toi droit, épaules en arrière et basses. Contracte légèrement les abdos. Imagine un fil qui te tire vers le haut depuis le sommet du crâne.';

  @override
  String get formWallStand =>
      'Talons, fesses, omoplates et tête contre le mur. Tiens 5 minutes. Respire normalement.';

  @override
  String get formNeckStretches =>
      'Incline lentement la tête de chaque côté, vers l\'avant et vers l\'arrière. Tiens chaque direction 30 secondes. Ne force pas.';

  @override
  String get formShoulderRolls =>
      'Fais rouler les épaules 15 fois vers l\'avant, puis 15 fois vers l\'arrière. Enchaîne avec des ouvertures de poitrine tenues 20 secondes.';

  @override
  String get sciMorningStretch =>
      'Les étirements du matin atténuent la raideur de la nuit et mettent les muscles en exercice';

  @override
  String get sciBarHanging =>
      'Se suspendre étire les épaules et le dos et travaille la force de préhension. Tout changement de taille est temporaire';

  @override
  String get sciCobraStretch =>
      'La posture du cobra ouvre la poitrine et atténue la raideur due à la position assise prolongée';

  @override
  String get sciJumping =>
      'Les sauts à fort impact sollicitent les os et aident à les renforcer à l\'adolescence';

  @override
  String get sciSwimmingBasketball =>
      'La natation et le basket développent la forme, la coordination et la force, et les sauts au basket aident à renforcer les os';

  @override
  String get sciEveningYoga =>
      'Le yoga du soir aide à se relaxer et détend les muscles avant le sommeil';

  @override
  String get sciSprintIntervals =>
      'Des sprints courts avec marche de récupération améliorent la forme et la force des jambes';

  @override
  String get sciHiitWorkout =>
      'L\'entraînement fractionné à haute intensité améliore la forme et la force';

  @override
  String get sciSquats =>
      'Les squats au poids du corps renforcent les jambes et les muscles de la posture';

  @override
  String get sciDeadliftStretch =>
      'Étirement type soulevé de terre pour des ischio-jambiers souples et un dos plus fort';

  @override
  String get sciOverheadPress =>
      'Le développé au-dessus de la tête renforce les épaules et les muscles de la posture';

  @override
  String get sciSkippingRope =>
      'Les sauts répétés à la corde sollicitent les os des jambes et aident à les renforcer';

  @override
  String get sciPilatesCore =>
      'Une sangle abdominale solide soutient l\'alignement de la colonne et ta posture';

  @override
  String get sciInversionHang =>
      'L\'inversion peut détendre les muscles du dos. Tout changement de taille est temporaire';

  @override
  String get sciProtein =>
      'Les protéines apportent les acides aminés dont tes os et tes muscles ont besoin pour grandir, surtout pendant les poussées de croissance';

  @override
  String get sciCalciumVitaminD =>
      'Le calcium et la vitamine D sont les bases de la densité osseuse et de la croissance des os en longueur';

  @override
  String get sciWater =>
      'Bien t\'hydrater transporte les nutriments vers les cartilages de croissance et garde le cartilage des articulations en bonne santé';

  @override
  String get sciAvoidJunk =>
      'Les aliments transformés et le sucre provoquent de l\'inflammation et des pics d\'insuline qui freinent la sécrétion d\'hormone de croissance';

  @override
  String get sciZincIntake =>
      'Le zinc est essentiel à la production d\'hormone de croissance';

  @override
  String get sciVitaminDSunlight =>
      'La vitamine D est indispensable pour absorber le calcium et faire grandir les os';

  @override
  String get sciArginineFoods =>
      'La L-arginine stimule la sécrétion d\'hormone de croissance';

  @override
  String get sciDailyCalories =>
      'Un déficit calorique prolongé fait baisser l\'IGF-1 et affaiblit les pics d\'hormone de croissance, ce qui ralentit directement la croissance linéaire à l\'adolescence';

  @override
  String get sciQualitySleep =>
      '70-80 % de l\'hormone de croissance de la journée est libérée pendant le sommeil profond, surtout entre 22 h et 2 h';

  @override
  String get sciNoScreen =>
      'La lumière bleue des écrans freine la production de mélatonine, retarde l\'endormissement et réduit la qualité du sommeil profond';

  @override
  String get sciSleepEnvironment =>
      'Une chambre sombre et fraîche favorise la mélatonine et l\'hormone de croissance';

  @override
  String get sciPreSleepRoutine =>
      'Une routine régulière avant le coucher améliore la qualité du sommeil profond de 23 %';

  @override
  String get sciPostureCheck =>
      'Une bonne posture peut te faire paraître 2-3 cm plus grand tout de suite et évite la compression de la colonne';

  @override
  String get sciWallStand =>
      'Se tenir contre le mur entraîne la mémoire musculaire de ta posture pour garder la colonne bien alignée toute la journée';

  @override
  String get sciNeckStretches =>
      'Les étirements du cou soulagent la compression et améliorent l\'alignement cervical';

  @override
  String get sciShoulderRolls =>
      'Ouvrir les épaules corrige une posture penchée en avant et peut te faire paraître 1-2 cm plus grand';

  @override
  String get muscleSpine => 'Colonne vertébrale';

  @override
  String get muscleLegs => 'Jambes';

  @override
  String get muscleBack => 'Dos';

  @override
  String get muscleShoulders => 'Épaules';

  @override
  String get muscleArms => 'Bras';

  @override
  String get muscleCore => 'Abdominaux';

  @override
  String get muscleChest => 'Poitrine';

  @override
  String get muscleCalves => 'Mollets';

  @override
  String get muscleFullBody => 'Corps entier';

  @override
  String get muscleHips => 'Hanches';

  @override
  String get muscleBones => 'Os';

  @override
  String get muscleMuscles => 'Muscles';

  @override
  String get muscleNeck => 'Cou';

  @override
  String get muscleUpperSpine => 'Colonne sup.';

  @override
  String get muscleUpperBack => 'Haut du dos';

  @override
  String get createRoutine => 'Créer une routine';

  @override
  String get createRoutineTitle => 'Créer une routine personnalisée';

  @override
  String get createRoutineSubtitle => 'Construis ta propre routine quotidienne';

  @override
  String get routineIcon => 'Icône';

  @override
  String get routineTitleField => 'Titre';

  @override
  String get routineDescField => 'Description';

  @override
  String get routineDescHint => 'Résumé court de la routine';

  @override
  String get routineCategoryField => 'Catégorie';

  @override
  String get routineDifficultyField => 'Difficulté';

  @override
  String get routineDurationField => 'Durée';

  @override
  String get routineSetsRepsField => 'Séries x répétitions';

  @override
  String get routineFormField => 'Instructions';

  @override
  String get routineFormHint => 'Facultatif : comment faire cette routine';

  @override
  String get diffBeginner => 'Débutant';

  @override
  String get diffIntermediate => 'Intermédiaire';

  @override
  String get diffAdvanced => 'Avancé';

  @override
  String get catExercise => 'Exercice';

  @override
  String get catNutrition => 'Nutrition';

  @override
  String get catSleep => 'Sommeil';

  @override
  String get catPosture => 'Posture';

  @override
  String get postureTip1 => 'Mets-toi de profil face à l\'appareil photo.';

  @override
  String get postureTip2 => 'Reste à environ 2 mètres de l\'objectif.';

  @override
  String get postureTip3 => 'Bras relâchés, regard droit devant.';

  @override
  String get postureTip4 =>
      'Porte des vêtements près du corps pour un score précis.';

  @override
  String get postureTip5 => 'Choisis un bon éclairage et un fond uni.';

  @override
  String get kyphosisLabel => 'Cyphose (haut du dos)';

  @override
  String get lordosisLabel => 'Lordose (bas du dos)';

  @override
  String get analyzingPosture => 'ANALYSE DE LA POSTURE';

  @override
  String get privacyPolicy => 'Politique de confidentialité';

  @override
  String get termsOfService => 'Conditions d\'utilisation';

  @override
  String version(String ver) {
    return 'Version $ver';
  }

  @override
  String get rateApp => 'Noter BeTaller';

  @override
  String get rateAppSubtitle => 'Ton avis nous aide à grandir !';

  @override
  String get unitSystem => 'Système d\'unités';

  @override
  String get unitMetric => 'Métrique (cm, kg)';

  @override
  String get unitImperial => 'Impérial (ft-in, lbs)';

  @override
  String get healthDisclaimer => 'Avertissement santé';

  @override
  String get healthDisclaimerBody =>
      'BeTaller donne des conseils généraux de bien-être et de forme. Les résultats varient selon l\'âge, la génétique et des facteurs personnels. Cette appli ne donne pas de conseils médicaux. Les exercices portent sur l\'amélioration de la posture, la santé de la colonne et le soutien de l\'hormone de croissance par des habitudes naturelles. Consulte un professionnel de santé avant de commencer un nouveau programme d\'exercice ou de nutrition. Après la fermeture des cartilages de croissance (en général entre 18 et 25 ans), les changements de taille viennent surtout de l\'amélioration de la posture.';

  @override
  String routineProteinAmountDesc(int grams) {
    return 'Consomme aujourd\'hui au moins $grams g de protéines, selon ton poids.';
  }

  @override
  String routineWaterAmountDesc(String liters) {
    return 'Bois aujourd\'hui au moins $liters L d\'eau, selon ton poids.';
  }

  @override
  String routineCalorieAmountDesc(int kcal) {
    return 'Vise environ $kcal kcal aujourd\'hui pour soutenir ta croissance.';
  }

  @override
  String routineVitaminDAmountDesc(int iu) {
    return 'Prends aujourd\'hui $iu UI de vitamine D, via le soleil, l\'alimentation ou un complément.';
  }

  @override
  String routineZincAmountDesc(int mg) {
    return 'Prends aujourd\'hui $mg mg de zinc pour soutenir la production d\'hormone de croissance.';
  }

  @override
  String get nutritionSupplementsTitle => 'COMPLÉMENTS';

  @override
  String get nutritionSupplementsDisclaimer =>
      'Un soutien optionnel, pas un substitut à l\'alimentation. Parle à un médecin avant de commencer un complément, surtout avant 18 ans.';

  @override
  String get supplementVitaminDName => 'Vitamine D3';

  @override
  String get supplementVitaminDDose => '3 000 UI';

  @override
  String get supplementVitaminDBenefit =>
      'Améliore l\'absorption du calcium pour la densité osseuse et la santé des cartilages de croissance';

  @override
  String get supplementZincName => 'Zinc';

  @override
  String get supplementZincDose => '8-11 mg';

  @override
  String get supplementZincBenefit =>
      'Un minéral clé pour la production d\'hormone de croissance';

  @override
  String get supplementMagnesiumName => 'Magnésium';

  @override
  String get supplementMagnesiumDose => '300-400 mg';

  @override
  String get supplementMagnesiumBenefit =>
      'Favorise la phase de sommeil profond, où l\'hormone de croissance est le plus libérée';

  @override
  String get supplementCalciumName => 'Calcium';

  @override
  String get supplementCalciumDose => '1 000-1 300 mg';

  @override
  String get supplementCalciumBenefit =>
      'L\'élément de base de la densité osseuse et des cartilages de croissance';

  @override
  String get supplementOmega3Name => 'Oméga-3';

  @override
  String get supplementOmega3Dose => '1 000 mg';

  @override
  String get supplementOmega3Benefit =>
      'Réduit l\'inflammation et soutient le bon fonctionnement des cartilages de croissance';

  @override
  String get supplementCollagenName => 'Collagène + vitamine C';

  @override
  String get supplementCollagenDose => '10 g + 500 mg';

  @override
  String get supplementCollagenBenefit =>
      'La vitamine C aide ton corps à utiliser le collagène pour construire cartilage et matrice osseuse';

  @override
  String get sciSourcePrefix => 'Source : ';

  @override
  String get program => 'Programme';

  @override
  String get todaysExercises => 'EXERCICES DU JOUR';

  @override
  String get dailyNutritionPlan => 'PLAN NUTRITION QUOTIDIEN';

  @override
  String get nutritionGoalsComplete =>
      '🎉 Tous les objectifs nutritionnels atteints !';

  @override
  String get nutritionGoalsIncomplete =>
      'Atteins tes objectifs nutritionnels pour une croissance optimale';

  @override
  String get postureDetectingAlignment =>
      'Détection de l\'alignement de la colonne...';

  @override
  String get testimonial1 =>
      'Je n\'avais plus d\'espoir à cause de mon âge, mais j\'ai grandi avec BeTaller.';

  @override
  String get testimonialDuration1 => '4 mois';

  @override
  String get testimonial2 =>
      'Tout le monde disait que je ne pouvais plus grandir. BeTaller les a surpris.';

  @override
  String get testimonialDuration2 => '3 mois';

  @override
  String get testimonial3 =>
      'Après les routines, j\'ai grandi et ma posture s\'est améliorée.';

  @override
  String get testimonialDuration3 => '6 mois';

  @override
  String get testimonial4 =>
      'Je suis encore en croissance et l\'effet de BeTaller est incroyable.';

  @override
  String get testimonialDuration4 => '3 mois';

  @override
  String get testimonial5 =>
      'J\'ai remarqué une vraie différence rapidement. Je recommande fortement.';

  @override
  String get testimonialDuration5 => '4 mois';

  @override
  String get designedForYou => 'Conçu pour toi';

  @override
  String get designedForYouDesc =>
      'BeTaller est fait pour toi : atteindre ta limite génétique, et même la dépasser.';

  @override
  String get greetingAllDone => 'Excellent ! 🎯';

  @override
  String get greetingAllDoneSub => 'Tu as terminé les tâches du jour.';

  @override
  String greetingStreak30(int streak) {
    return 'Série de $streak jours. Niveau légendaire.';
  }

  @override
  String greetingStreak7(int streak) {
    return 'Série de $streak jours. Continue comme ça.';
  }

  @override
  String greetingStreak3(int streak) {
    return '$streak jours d\'affilée. La plupart abandonnent. Pas toi.';
  }

  @override
  String get greetingMorning =>
      'Bonjour. Un nouveau jour, une nouvelle chance.';

  @override
  String get greetingAfternoon =>
      'Aujourd\'hui est parfait pour commencer ta série.';

  @override
  String get greetingEvening => 'Termine tes tâches, commence ta série.';

  @override
  String get todayCompleted => 'Aujourd\'hui terminé ✓';

  @override
  String get todayGoals => 'Objectifs du jour';

  @override
  String get challengesLabel => 'Défis';

  @override
  String get dailyChallengesLabel => 'DÉFIS QUOTIDIENS';

  @override
  String get expiresTonight => 'Expire ce soir';

  @override
  String get allChallengesCompleted => 'Tous terminés ✓';

  @override
  String get challengesLoading => 'Nouveaux défis bientôt.';

  @override
  String get challengesLoadingTitle => 'Défis quotidiens';

  @override
  String get behindPace => 'En retard';

  @override
  String get growthTracking => 'Suivi de croissance';

  @override
  String get growthEmptyFirst =>
      'Enregistre ta première taille pour commencer le suivi.';

  @override
  String get growthEmptySecond => 'Ajoute ta 2e mesure pour voir le graphique.';

  @override
  String get growthSectionLabel => 'CROISSANCE';

  @override
  String get generalPerformance => 'PERFORMANCE GÉNÉRALE';

  @override
  String get analysisBalance => 'Ton équilibre';

  @override
  String get analysisWeakest => 'Ton point faible';

  @override
  String get analysisPrediction => 'Estimation de taille';

  @override
  String get analysisComparison => 'Comparaison';

  @override
  String get analysisGrowth => 'État de croissance';

  @override
  String get analysisWeakestHint =>
      'C\'est ici que tu peux le plus vite améliorer ton score.';

  @override
  String get exploreLabel => 'EXPLORER';

  @override
  String get explorePosture => 'Analyse de posture';

  @override
  String get explorePostureSub => 'Analyse et conseils de posture';

  @override
  String get explorePhotos => 'Photos de progression';

  @override
  String get explorePhotosSub => 'Suis ta transformation en photos';

  @override
  String get exploreNutrition => 'Nutrition';

  @override
  String get exploreNutritionSub => 'Guide protéines, calcium et vitamines';

  @override
  String get exploreHealth => 'Suivi santé';

  @override
  String get exploreHealthSub => 'Suivi stress, caféine et bien-être';

  @override
  String get exploreRecipes => 'Recettes croissance';

  @override
  String get exploreRecipesSub => 'Recettes qui favorisent la croissance';

  @override
  String get educationLabel => 'ÉDUCATION';

  @override
  String get educationTitle => 'Science de la\ncroissance';

  @override
  String get educationSubtitle => 'Contenus experts, recherches et guides';

  @override
  String get aiAnalysisLabel => 'ANALYSE DE CROISSANCE';

  @override
  String get peerCompareLabel => 'COMPARER AVEC TON ÂGE';

  @override
  String peerCompareText(int topPct) {
    return 'Tu es dans le top $topPct % de ton âge';
  }

  @override
  String get notifWaterTitle => '💧 N\'oublie pas de boire !';

  @override
  String get notifWaterBody =>
      'Objectif d\'eau atteint ? Bois encore un verre !';

  @override
  String get notifMorningTitle => '🌅 Bonjour ! C\'est l\'heure de bouger';

  @override
  String get notifMorningBody =>
      'Fais tes étirements du matin ! 10 minutes pour la colonne et les jambes.';

  @override
  String get notifRoutineTitle => '🔥 Termine tes routines !';

  @override
  String get notifRoutineBody =>
      'Regarde tes routines avant la fin de la journée. Série = discipline !';

  @override
  String get notifProteinTitle => '🥚 Jour des protéines !';

  @override
  String get notifProteinBody =>
      'Commence la semaine en force ! Des protéines à chaque repas.';

  @override
  String get notifNewWeekTitle => '✨ Nouvelle semaine !';

  @override
  String get notifNewWeekBody =>
      'Ne saute pas tes routines cette semaine. Petits pas, grands résultats !';

  @override
  String get notifSleepTitle => '😴 L\'heure de dormir !';

  @override
  String get notifSleepBody =>
      'L\'hormone de croissance est au max entre 22 h et 2 h. Pose ton téléphone !';

  @override
  String get notifPostureTitle => '🧍 Contrôle ta posture !';

  @override
  String get notifPostureBody =>
      'Dos droit, épaules en arrière. Bonne posture = 2-3 cm !';

  @override
  String get notifVitaminDTitle => '☀️ L\'heure de la vitamine D !';

  @override
  String get notifVitaminDBody =>
      '15 min de soleil ! La vitamine D aide à absorber le calcium.';

  @override
  String get notifMidweekTitle => '✨ Déjà la moitié !';

  @override
  String get notifMidweekBody =>
      'Milieu de semaine. Grandir demande de la patience, la régularité gagne !';

  @override
  String get notifScreenTitle => '📵 Écrans éteints !';

  @override
  String get notifScreenBody =>
      'Pas d\'écran 1 h avant de dormir. La lumière bleue bloque la mélatonine !';

  @override
  String get notifJumpTitle => '🦘 L\'heure de sauter !';

  @override
  String get notifJumpBody =>
      'Sauter aide à renforcer les os. Essaie 3 x 20 répétitions !';

  @override
  String get notifCalciumTitle => '🥛 L\'heure du calcium !';

  @override
  String get notifCalciumBody =>
      'Un verre de lait ou un yaourt. Le calcium est essentiel pour les os !';

  @override
  String get notifPostureCheckTitle => '🧍 Contrôle ta posture !';

  @override
  String get notifPostureCheckBody =>
      'Ne penche pas la tête sur ton téléphone ! Assieds-toi et marche bien droit.';

  @override
  String get notifWeekendTitle => '✨ Motivation du week-end';

  @override
  String get notifWeekendBody =>
      'Ne saute pas tes routines le week-end ! La discipline, c\'est tous les jours.';

  @override
  String get notifWeeklyProgressTitle => '📊 Progrès hebdo';

  @override
  String get notifWeeklyProgressBody =>
      'Comment s\'est passée ta semaine ? Regarde ta courbe !';

  @override
  String get notifMeasureTitle => '📏 Mesure hebdo !';

  @override
  String get notifMeasureBody =>
      'Mesure-toi et note ta taille ! Le matin, c\'est le plus précis.';

  @override
  String get notifEarlySleepTitle => '😴 Couche-toi tôt !';

  @override
  String get notifEarlySleepBody =>
      'Demain, c\'est lundi ! Commence bien la semaine : dors au moins 8 heures.';

  @override
  String get notifStreak3Title => '🔥 Série de 3 jours !';

  @override
  String get notifStreak3Body =>
      'Super début ! 3 jours d\'affilée. Continue jusqu\'à 7 !';

  @override
  String get notifStreak7Title => '🏆 1 semaine de série !';

  @override
  String get notifStreak7Body =>
      'Incroyable ! 7 jours de routines d\'affilée !';

  @override
  String get notifStreak14Title => '⭐ 2 semaines de série !';

  @override
  String get notifStreak14Body =>
      '14 jours de discipline ! Ton corps commence à changer.';

  @override
  String get notifStreak30Title => '👑 1 mois de série !';

  @override
  String get notifStreak30Body => '30 jours ! Niveau champion !';

  @override
  String get notifStreak60Title => '🌟 60 jours de série !';

  @override
  String get notifStreak60Body => '60 jours ! Un exploit incroyable.';

  @override
  String get notifStreak100Title => '💎 100 JOURS ! LÉGENDAIRE !';

  @override
  String get notifStreak100Body =>
      '100 jours d\'affilée ! Tu es devenu une légende.';

  @override
  String get notifStreakRiskTitle => '⚠️ Ne perds pas ta série !';

  @override
  String notifStreakRiskBody(int streak) {
    return 'Ta série de $streak jours est en danger ! Termine tes routines.';
  }

  @override
  String get paywallStat1 => 'cm de potentiel verrouillé';

  @override
  String get paywallTitle1 => 'Combien de cm\npeux-tu prendre ?';

  @override
  String get paywallBullet1a => 'Plafond génétique calculé, le voir ?';

  @override
  String get paywallBullet1b => 'Ton mode de vie joue-t-il sur ta croissance ?';

  @override
  String get paywallBullet1c => 'Ta feuille de route personnalisée t\'attend';

  @override
  String get paywallStat2 => 'routine personnalisée prête';

  @override
  String get paywallTitle2 => 'Ton plan\nest prêt';

  @override
  String get paywallBullet2a => '8 min chaque matin pour ta colonne';

  @override
  String get paywallBullet2b => 'Sommeil, nutrition, eau : tout est suivi';

  @override
  String get paywallBullet2c => 'Un pas de plus chaque jour';

  @override
  String get paywallStat3 => 'graphiques en temps réel';

  @override
  String get paywallTitle3 => 'Suis ta\ncroissance';

  @override
  String get paywallBullet3a => 'Mesures mensuelles : vois ta croissance';

  @override
  String get paywallBullet3b =>
      'Gagne 2 cm maintenant avec l\'analyse de posture';

  @override
  String get paywallBullet3c => 'Photos de progression : vois la différence';

  @override
  String get paywallStat4 => 'programme quotidien, niveau après niveau';

  @override
  String get paywallTitle4 => 'Plus fort\nchaque jour';

  @override
  String get paywallBullet4a =>
      'XP et niveaux : tes habitudes deviennent un jeu';

  @override
  String get paywallBullet4b => 'Ceux qui ont réussi sont passés par ici';

  @override
  String get paywallBullet4c => 'Commence, première semaine gratuite';

  @override
  String get paywallRestore => 'Aucun achat trouvé';

  @override
  String get paywallRestoreNotFound => 'Aucun achat trouvé';

  @override
  String get paywallPromoCode => 'Tu as un code promo ?';

  @override
  String get paywallHeightUnit => 'taille visée';

  @override
  String get paywallHeightTitle => 'Combien de cm peux-tu encore prendre ?';

  @override
  String get paywallHeightDesc =>
      'On analyse ta génétique, ton mode de vie et ta posture, puis on trace ton estimation année par année. Rien n\'est figé : chaque effort la met à jour.';

  @override
  String get paywallGrowthUnit => 'cette année';

  @override
  String get paywallGrowthTitle => 'On suit ta croissance avec toi';

  @override
  String get paywallGrowthDesc =>
      'Chaque mesure rejoint le graphique aussitôt. Tu vois ta progression mois après mois, centimètre après centimètre.';

  @override
  String get paywallPostureUnit => 'score de posture';

  @override
  String get paywallPostureTitle => 'Ta posture, la clé de tes routines';

  @override
  String get paywallPostureDesc =>
      'Un contrôle rapide en 3 questions sur ta tête, tes épaules et ton bas du dos, avec les exercices précis pour corriger chacun.';

  @override
  String get paywallReportUnit => 'routines terminées';

  @override
  String get paywallReportTitle => 'On fait le point chaque semaine';

  @override
  String get paywallReportDesc =>
      'Eau, sommeil, routines et série sur un seul écran. Chaque semaine, on repère tes forces et tes manques.';

  @override
  String get paywallNutritionUnit => 'repas par jour';

  @override
  String get paywallNutritionTitle => 'Ton programme nutrition est prêt';

  @override
  String get paywallNutritionDesc =>
      'Du petit-déjeuner au dîner, un plan complet avec protéines, calcium, zinc et vitamine D déjà calculés.';

  @override
  String get paywallScoreUnit => 'Score BeTaller';

  @override
  String get paywallScoreTitle => 'Le système qui te fait progresser';

  @override
  String get paywallScoreDesc =>
      'Génétique, croissance, nutrition, sommeil et discipline se réunissent en un seul score. Dès qu\'il baisse, tu vois où agir.';

  @override
  String get paywallPhotosUnit => 'différence visible';

  @override
  String get paywallPhotosTitle => 'Prouve ton évolution en photos';

  @override
  String get paywallPhotosDesc =>
      'Les comparaisons avant/après se créent toutes seules, et chaque photo mensuelle reste sur ta frise.';

  @override
  String get paywallReportStat => '82 %';

  @override
  String get journeyIntroTitle => 'Commençons en trois étapes';

  @override
  String get journeyIntroSubtitle =>
      'On installe BeTaller ensemble. Ta prochaine étape t\'attend.';

  @override
  String get journeyStep1Title => 'Collecte de tes données';

  @override
  String get journeyStep1Desc =>
      'On prend ta taille, ton âge et ton mode de vie, puis on calcule ton potentiel.';

  @override
  String get journeyStep2Title => 'Visite de l\'appli';

  @override
  String get journeyStep2Desc =>
      'On passe en revue chaque fonction : à quoi elle sert et comment l\'utiliser.';

  @override
  String get journeyStep3Title => 'À toi de jouer';

  @override
  String get journeyStep3Desc =>
      'Tu suis ta routine quotidienne et on suit ta progression.';

  @override
  String get journeyNow => 'MAINTENANT';

  @override
  String get journeyDone => 'FAIT';

  @override
  String get journeySoon => 'BIENTÔT';

  @override
  String get tourHomeStreakTitle => 'Ta série';

  @override
  String get tourHomeStreakDesc =>
      'Augmente tant que tu gardes ta discipline. Rate un jour et elle repart à zéro.';

  @override
  String get tourHomeXpTitle => 'Ton niveau';

  @override
  String get tourHomeXpDesc =>
      'Monte avec l\'XP que tu gagnes grâce à ta discipline. Ne dérape pas !';

  @override
  String get tourHomeGoalsTitle => 'Objectifs du jour';

  @override
  String get tourHomeGoalsDesc =>
      'Affiche tes routines, tâches et objectif d\'eau du jour en un coup d\'œil.';

  @override
  String get tourHomeTrackTitle => 'Suivi eau et sommeil';

  @override
  String get tourHomeTrackDesc =>
      'Enregistre ton eau et ton sommeil du jour ici, en quelques secondes.';

  @override
  String get tourPlanTabsTitle =>
      'Trois onglets : aujourd\'hui, discipline, nutrition';

  @override
  String get tourPlanTabsDesc =>
      'Ta routine quotidienne, ton programme hebdomadaire et ton plan nutritionnel sont tous ici.';

  @override
  String get tourPlanLevelTitle => 'Ton niveau de discipline';

  @override
  String get tourPlanLevelDesc =>
      'Montre à quel point tu termines tes routines régulièrement. Monte de niveau pour de meilleurs résultats.';

  @override
  String get tourPlanTodayTitle => 'Plan du jour';

  @override
  String get tourPlanTodayDesc =>
      'Coche tes routines quotidiennes ici pour faire grandir ta série.';

  @override
  String get tourPlanTodayListTitle => 'Tes routines du jour';

  @override
  String get tourPlanTodayListDesc =>
      'Coche chacune au fur et à mesure. Touche une routine pour voir les détails.';

  @override
  String get tourPlanWeekGoalsTitle => 'Cette semaine';

  @override
  String get tourPlanWeekGoalsDesc =>
      'Jours parfaits, entraînements et la mesure demandée cette semaine, y compris celle obligatoire.';

  @override
  String get tourPlanMonthGoalsTitle => 'Ce mois-ci';

  @override
  String get tourPlanMonthGoalsDesc =>
      'Photo de progression, contrôle de posture et les mesures de ce mois : celles à ne pas manquer.';

  @override
  String get tourProgressHeightTitle => 'Ta taille actuelle';

  @override
  String get tourProgressHeightDesc =>
      'Affiche ta taille actuelle et ton gain total. Ajoute une nouvelle mesure ici.';

  @override
  String get tourProgressPhotosTitle => 'Photos de progression';

  @override
  String get tourProgressPhotosDesc =>
      'Suis ta transformation visuellement avec des photos prises régulièrement.';

  @override
  String get tourProgressPostureTitle => 'Analyse de posture';

  @override
  String get tourProgressPostureDesc =>
      'Fais analyser ta posture à partir d\'une photo et découvre sur quoi travailler.';

  @override
  String get tourAnalysisScoreTitle => 'Ton score BeTaller';

  @override
  String get tourAnalysisScoreDesc =>
      'Ton score global, calculé à partir de ta génétique, ta vitesse, ta nutrition et ton sommeil.';

  @override
  String get tourAnalysisPredictionTitle => 'Ton estimation de taille';

  @override
  String get tourAnalysisPredictionDesc =>
      'Affiche ta taille finale estimée et ta trajectoire année par année.';

  @override
  String get tourAnalysisPeerTitle => 'Compare-toi à ton âge';

  @override
  String get tourAnalysisPeerDesc =>
      'Vois ton classement et compare-toi à d\'autres de ton âge.';

  @override
  String get tourHomeGoalsRoutinesTitle => 'Tes routines';

  @override
  String get tourHomeGoalsRoutinesDesc =>
      'Vois combien de routines d\'exercice il te reste à terminer aujourd\'hui.';

  @override
  String get tourHomeGoalsChallengesTitle => 'Tes tâches';

  @override
  String get tourHomeGoalsChallengesDesc =>
      'Suis la progression de tes défis actifs juste ici.';

  @override
  String get tourHomeGoalsWaterTitle => 'Ton objectif d\'eau';

  @override
  String get tourHomeGoalsWaterDesc =>
      'Vois à quel point tu es proche de ton objectif d\'eau quotidien.';

  @override
  String get tourHomeReminderTitle => 'Ton prochain rappel';

  @override
  String get tourHomeReminderDesc =>
      'Vois quand arrive ton prochain rappel, et modifie-le ici.';

  @override
  String get tourHomeChallengesTitle => 'Tes défis';

  @override
  String get tourHomeChallengesDesc =>
      'Termine les défis actifs pour gagner de l\'XP supplémentaire.';

  @override
  String get tourHomeGrowthTitle => 'Ta croissance';

  @override
  String get tourHomeGrowthDesc =>
      'Vois l\'écart entre ta mesure totale et la plus récente, et combien tu en as enregistré.';

  @override
  String get tourHomeExploreTitle => 'Explorer';

  @override
  String get tourHomeExploreDesc =>
      'Guides nutritionnels, recettes de croissance et plus encore t\'attendent ici.';

  @override
  String get tourPlanProgramHeaderTitle => 'Ton programme de 70 jours';

  @override
  String get tourPlanProgramHeaderDesc =>
      'Vois ta progression globale, ton niveau actuel et ton jour dans cet anneau.';

  @override
  String get tourPlanProgramLevelsTitle => 'Niveaux';

  @override
  String get tourPlanProgramLevelsDesc =>
      'Vois sur lequel des 10 niveaux tu es, et lesquels sont encore verrouillés.';

  @override
  String get tourPlanNutritionHeaderTitle => 'Ta progression nutritionnelle';

  @override
  String get tourPlanNutritionHeaderDesc =>
      'Suis combien de tes routines nutritionnelles quotidiennes tu as terminées.';

  @override
  String get tourPlanNutritionFirstTitle => 'Routines nutritionnelles';

  @override
  String get tourPlanNutritionFirstDesc =>
      'Coche les habitudes nutritionnelles qui soutiennent ta croissance.';

  @override
  String get tourProgressChartTitle => 'Courbe de croissance';

  @override
  String get tourProgressChartDesc =>
      'Vois tes mesures passées sur un graphique et comprends où tu vas.';

  @override
  String get tourProgressReportTitle => 'Rapport hebdo';

  @override
  String get tourProgressReportDesc =>
      'Consulte le rapport qui résume la progression de ta semaine.';

  @override
  String get tourProgressHistoryTitle => 'Ton historique de mesures';

  @override
  String get tourProgressHistoryDesc =>
      'Vois chaque mesure de taille enregistrée sur une chronologie.';

  @override
  String get tourAnalysisRadarTitle => 'Ton graphique d\'équilibre';

  @override
  String get tourAnalysisRadarDesc =>
      'Vois ton équilibre entre génétique, vitesse de croissance, nutrition, sommeil et discipline sur un graphique radar, et découvre ton maillon faible.';

  @override
  String get tourAnalysisDailyNeedsTitle => 'Tes besoins quotidiens';

  @override
  String get tourAnalysisDailyNeedsDesc =>
      'Vois tes besoins quotidiens en protéines, calories, sommeil et eau, adaptés à ta taille et ton poids.';

  @override
  String get journeyDataDoneTitle => 'Première étape terminée';

  @override
  String get journeyDataDoneSubtitle =>
      'On a tes données et ton potentiel. Place à la visite guidée.';

  @override
  String get journeyContinue => 'Continuer';

  @override
  String get journeyEnterApp => 'Ouvrir l\'appli';

  @override
  String get journeyProgressLabel => 'Démarrage';

  @override
  String get journeyTourDoneTitle => 'Bienvenue sur BeTaller !';

  @override
  String get journeyTourDoneSubtitle =>
      'Tu as terminé les trois étapes. À toi de jouer : commence ton parcours en complétant ta première routine.';

  @override
  String get journeyViewPlansButton => 'Voir les plans pour commencer';

  @override
  String get paywallRestoreLabel => 'Restaurer les achats';

  @override
  String get paywallYearly => 'Annuel';

  @override
  String get paywallBestValue => 'Meilleur rapport';

  @override
  String paywallSavePercent(String percent) {
    return 'ÉCONOMISE $percent %';
  }

  @override
  String paywallPerWeek(String price) {
    return '$price/semaine';
  }

  @override
  String paywallPerMonth(String price) {
    return '$price/mois';
  }

  @override
  String paywallPerYear(String price) {
    return '$price/an';
  }

  @override
  String get paywallMonthly => 'Mensuel';

  @override
  String get paywallWeekly => 'Hebdomadaire';

  @override
  String get paywallFreeTrial => '3 jours gratuits';

  @override
  String get paywallLoadError => 'Impossible de charger les offres, réessaie';

  @override
  String get paywallCtaAlt => 'Continuer';

  @override
  String get paywallTrialDisclaimer =>
      '3 jours gratuits · renouvellement auto · annulable à tout moment';

  @override
  String get paywallYearlyDisclaimer =>
      'Renouvellement annuel auto · annulable à tout moment';

  @override
  String paywallTrialThenWeekly(String days, String price) {
    return '$days jours gratuits, puis $price/semaine · annulable à tout moment';
  }

  @override
  String paywallTrialThenMonthly(String days, String price) {
    return '$days jours gratuits, puis $price/mois · annulable à tout moment';
  }

  @override
  String paywallTrialThenYearly(String days, String price) {
    return '$days jours gratuits, puis $price/an · annulable à tout moment';
  }

  @override
  String get paywallRenewsWeekly =>
      'Renouvellement hebdomadaire auto · annulable à tout moment';

  @override
  String get paywallRenewsMonthly =>
      'Renouvellement mensuel auto · annulable à tout moment';

  @override
  String get resultCardTitle => 'Ta taille adulte estimée';

  @override
  String resultRange(String min, String max) {
    return 'Fourchette probable : de $min à $max';
  }

  @override
  String resultPercentile(String percent) {
    return 'Tu dépasses $percent % des personnes de ton âge';
  }

  @override
  String resultGrowthLeft(String amount) {
    return 'Croissance restante estimée : $amount';
  }

  @override
  String get resultFootnote =>
      'Estimation basée sur la taille de tes parents et des courbes de croissance. Ce n\'est pas un avis médical.';

  @override
  String get postureCheckTitle => 'Test de posture rapide';

  @override
  String get postureCheckIntro =>
      'Place-toi dos au mur, talons, hanches et omoplates contre le mur, puis réponds à trois questions. Ton score vient de tes réponses ; la photo est gardée pour comparer avant et après.';

  @override
  String get postureQHead =>
      'L\'arrière de ta tête touche-t-il le mur sans lever le menton ?';

  @override
  String get postureQHeadA1 => 'Oui, facilement';

  @override
  String get postureQHeadA2 => 'Seulement en forçant';

  @override
  String get postureQHeadA3 => 'Non, il reste un espace';

  @override
  String get postureQShoulders =>
      'Sur ta photo de profil, où sont tes épaules par rapport à tes oreilles ?';

  @override
  String get postureQShouldersA1 => 'Alignées avec mes oreilles';

  @override
  String get postureQShouldersA2 => 'Un peu en avant';

  @override
  String get postureQShouldersA3 => 'Nettement enroulées vers l\'avant';

  @override
  String get postureQLowerBack =>
      'Glisse une main derrière le bas de ton dos. Combien d\'espace reste-t-il ?';

  @override
  String get postureQLowerBackA1 => 'Une main à plat passe tout juste';

  @override
  String get postureQLowerBackA2 => 'Aucun espace';

  @override
  String get postureQLowerBackA3 => 'Un poing passe';

  @override
  String get postureCheckSave => 'Voir mon score';

  @override
  String get postureCheckNote =>
      'Un contrôle personnel, pas un examen médical.';

  @override
  String get paywallTester => 'Testeur';

  @override
  String get introTag1 => 'ESTIMATION';

  @override
  String get introTag2 => 'CROISSANCE';

  @override
  String get introTag3 => 'SUIVI';

  @override
  String get introTag4 => 'GAMIFICATION';

  @override
  String get introTag5 => 'COMMUNAUTÉ';

  @override
  String get introTitle1 => 'Découvre ton\npotentiel de taille';

  @override
  String get introSubtitle1 =>
      'Calculons ton plein potentiel\nselon ta génétique, ton âge et ton mode de vie.';

  @override
  String get introTitle2 => 'Un centimètre de plus\nchaque jour';

  @override
  String get introSubtitle2 =>
      'Exploite ton potentiel avec des plans\nd\'exercice et de nutrition personnalisés.';

  @override
  String get introTitle3 => 'Suis chaque\ncentimètre';

  @override
  String get introSubtitle3 =>
      'Vois comment évolue ta vraie progression\navec des mesures mensuelles.';

  @override
  String get introTitle4 => 'Monte de niveau,\ngagne des récompenses';

  @override
  String get introSubtitle4 =>
      'Termine des programmes de 70 jours,\ngagne de l\'XP et débloque de nouveaux niveaux.';

  @override
  String get introTitle5 => 'Des milliers ont déjà\ngagné en taille';

  @override
  String get introSubtitle5 =>
      'Rejoins la communauté de celles et ceux\nqui ont atteint leur objectif.';

  @override
  String get criticalWindow => 'FENÊTRE CRITIQUE';

  @override
  String get heightPotentialFading => 'Les faits sur ton';

  @override
  String get fadingAway => 'potentiel de taille';

  @override
  String get painHookDesc =>
      'Chaque jour qui passe sans les bonnes habitudes, des centimètres se perdent définitivement. Mais c\'est encore réversible.';

  @override
  String get painGeneticTitle => 'La génétique n\'est pas tout';

  @override
  String get painGeneticDesc =>
      'La génétique détermine 60 %, les 40 % restants, c\'est toi qui les détermines. BeTaller est là exactement pour ces 40 %.';

  @override
  String get painGeneticTag => 'Analyse';

  @override
  String get painSleepTitle => 'Optimise ta routine de sommeil';

  @override
  String get painSleepDesc =>
      'Un bon sommeil chaque nuit peut augmenter la production d\'hormone de croissance de 70 %. BeTaller automatise le suivi du sommeil, tu n\'as qu\'à dormir.';

  @override
  String get painSleepTag => 'Suivi';

  @override
  String get painPostureTitle =>
      'Gagne des centimètres dès maintenant grâce à la posture';

  @override
  String get painPostureDesc =>
      'Une bonne posture peut ajouter instantanément 1,5 à 3 cm. La routine posturale quotidienne de BeTaller installe ça en quelques semaines.';

  @override
  String get painPostureTag => 'Posture';

  @override
  String get painExerciseTitle => 'Ton plan d\'exercices sur mesure est prêt';

  @override
  String get painExerciseDesc =>
      'Étirements du matin, suspension, exercices pour la colonne : BeTaller a tout préparé et planifié pour toi. Seulement 8 à 12 minutes par jour.';

  @override
  String get painExerciseTag => 'Routines';

  @override
  String get painNutritionTitle =>
      'Ton alimentation influence directement ta croissance';

  @override
  String get painNutritionDesc =>
      'Protéines, calcium, vitamine D : BeTaller te rappelle chaque jour quels nutriments prendre et quand.';

  @override
  String get painNutritionTag => 'Nutrition';

  @override
  String get painTrackingTitle => 'Suis ta croissance de tes propres yeux';

  @override
  String get painTrackingDesc =>
      'Mesures mensuelles, photos de progression, courbe de croissance : vois chaque centimètre gagné.';

  @override
  String get painTrackingTag => 'Progression';

  @override
  String get selectYourGender => 'Sélectionne ton genre';

  @override
  String get onboardingPredictSubtitle =>
      'Cela servira à estimer ton potentiel de taille et à créer ton plan personnalisé.';

  @override
  String get other => 'Autre';

  @override
  String get whenWereYouBorn => 'Ta date de naissance ?';

  @override
  String get heightAndWeight => 'Taille et poids';

  @override
  String get parentsHeight => 'Taille des parents';

  @override
  String get weeklyWorkout => 'Entraînement hebdomadaire';

  @override
  String get workoutsPerWeek => 'Séances par semaine';

  @override
  String get whatsYourEthnicity => 'Quelle est ton origine ethnique ?';

  @override
  String get whiteCaucasian => 'Blanc / caucasien';

  @override
  String get blackAfricanAmerican => 'Noir / afro-américain';

  @override
  String get hispanicLatino => 'Hispanique / latino';

  @override
  String get asian => 'Asiatique';

  @override
  String get middleEasternIndigenous => 'Moyen-Orient / autochtone';

  @override
  String get dontWantToAnswer => 'Je préfère ne pas répondre';

  @override
  String get footSizeLabel => 'Pointure';

  @override
  String get selectYourSize => 'Sélectionne ta pointure';

  @override
  String get whatsYourDreamHeight => 'Quelle est ta taille de rêve ?';

  @override
  String get dreamHeightCalcSubtitle =>
      'D\'après tes réponses, on calcule la probabilité d\'atteindre cette taille.';

  @override
  String get dreamHeightLabel => 'Taille de rêve';

  @override
  String get sleepQuestion => 'Combien d\'heures\ndors-tu chaque nuit ?';

  @override
  String get thousandsSucceeded => 'Des milliers ont\ndéjà réussi';

  @override
  String get youCanToo => 'Toi aussi, tu peux y arriver';

  @override
  String get yearsOld => 'ans';

  @override
  String get verifiedLabel => 'Vérifié';

  @override
  String get scientificData => 'DONNÉES SCIENTIFIQUES';

  @override
  String get longTermResults => 'BeTaller crée des\nrésultats durables';

  @override
  String get longTermResultsSubtitle =>
      'Beaucoup de personnes n\'atteignent pas leur taille maximale à cause de mauvaises habitudes.';

  @override
  String get yourFinalHeight => 'Ta taille finale';

  @override
  String get badHabitsLegend => 'Mauvaises habitudes';

  @override
  String get optimizedLegend => 'Optimisé';

  @override
  String get chartFact1Pct => '30 %';

  @override
  String get chartFact1Desc => 'La taille peut changer\navec les habitudes';

  @override
  String get chartFact2Pct => '9-10h';

  @override
  String get chartFact2Desc =>
      'Un sommeil idéal stimule\nl\'hormone de croissance';

  @override
  String get chartFact3Pct => '3 cm';

  @override
  String get chartFact3Desc => 'Peuvent être gagnés en\naméliorant la posture';

  @override
  String get didYouKnow => 'Le saviais-tu ?';

  @override
  String get didYouKnowFact1 =>
      'Les habitudes quotidiennes influencent 30 % de ta taille';

  @override
  String get didYouKnowFact2 =>
      'La compression de la colonne te fait perdre 1,5 à 3 cm de taille';

  @override
  String get didYouKnowFact3 => 'Le manque de sommeil réduit l\'HGH de 70 %';

  @override
  String get transformJourneyBegins => 'Ta transformation\ncommence maintenant';

  @override
  String get transformJourneySubtitle =>
      'Un programme complet conçu pour soutenir\nta croissance saine, étape par étape.';

  @override
  String get week1Label => 'S1';

  @override
  String get week1Title => 'Semaine 1';

  @override
  String get week1Desc =>
      'L\'alignement de la colonne s\'améliore, la posture progresse';

  @override
  String get month1Label => 'M1';

  @override
  String get month1Title => 'Mois 1';

  @override
  String get month1Desc =>
      'Premiers centimètres visibles, meilleure qualité de sommeil';

  @override
  String get month3Label => 'M3';

  @override
  String get month3Title => 'Mois 3';

  @override
  String get month3Desc =>
      'Gain moyen de +1,5 à 2,5 cm, développement musculaire';

  @override
  String get month6Label => 'M6';

  @override
  String get month6Title => 'Mois 6';

  @override
  String get month6Desc =>
      'Atteins ton potentiel maximal, vis avec ta nouvelle taille';

  @override
  String get reachYourGoal => 'Atteins ton objectif';

  @override
  String get journeyBullet1 => 'Débloque ton potentiel maximal';

  @override
  String get journeyBullet2 => 'Commence à vivre avec ta nouvelle taille';

  @override
  String get journeyBullet3 => 'Écris ton histoire de réussite';

  @override
  String get unlockButton => 'Tout débloquer';

  @override
  String get dreamHeightOdds => 'Chances d\'atteindre ta\ntaille de rêve';

  @override
  String get growthCompleteLabel => 'Croissance\nterminée';

  @override
  String get tallerThanPct => 'Plus grand que 76,7 % à ton âge';

  @override
  String get levelNovice => 'Novice';

  @override
  String get levelBuilder => 'Bâtisseur';

  @override
  String get levelGrinder => 'Acharné';

  @override
  String get levelWarrior => 'Guerrier';

  @override
  String get levelGodTier => 'Divin';

  @override
  String get levelDesc0 => 'Bâtis tes fondations';

  @override
  String get levelDesc1 => 'Accélère ta croissance';

  @override
  String get levelDesc2 => 'Intensifie l\'entraînement';

  @override
  String get levelDesc3 => 'Repousse tes limites';

  @override
  String get levelDesc4 => 'On n\'a rien sans rien';

  @override
  String get levelDesc5 => 'Mentalité de champion';

  @override
  String get levelDesc6 => 'Performance élite';

  @override
  String get levelDesc7 => 'Maîtrise ton corps';

  @override
  String get levelDesc8 => 'Discipline légendaire';

  @override
  String get levelDesc9 => 'Potentiel maximum';

  @override
  String levelLabel(int level) {
    return 'NIVEAU $level';
  }

  @override
  String daysLeftProgram(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours restants',
      one: '$days jour restant',
    );
    return '$_temp0 dans ton programme';
  }

  @override
  String get tapLabel => 'APPUIE';

  @override
  String kcalPer100g(int calories) {
    return '$calories kcal / 100 g';
  }

  @override
  String get dayShort => 'Jour';

  @override
  String get legendShort => 'Petit';

  @override
  String get legendBelowAvg => 'En dessous';

  @override
  String get legendAverage => 'Moyenne';

  @override
  String get legendTall => 'Grand';

  @override
  String get legendVeryTall => 'Très grand';

  @override
  String get pctBottom5 => '5 % inférieur';

  @override
  String get pctBottom25 => '25 % inférieur';

  @override
  String get pctMedian => 'Médiane';

  @override
  String get pctTop25 => '25 % supérieur';

  @override
  String get pctTop5 => '5 % supérieur';

  @override
  String get fallingBehind => 'Tu prends du retard';

  @override
  String readTimeMinutes(int minutes) {
    return '$minutes min de lecture';
  }

  @override
  String get inThisArticle => 'Dans cet article';

  @override
  String get nextArticle => 'Article suivant';

  @override
  String get purchaseUnavailable =>
      'L\'achat n\'a pas pu être finalisé. Réessaie.';

  @override
  String get viewPlan => 'Voir l\'offre';

  @override
  String get viewPlanSubtitle => 'Consulter les détails de ton abonnement';

  @override
  String predictionConfidenceHint(String percent) {
    return 'Chaque mesure ajoutée porte l\'estimation à $percent %';
  }

  @override
  String get paywallSlideHomeTitle => 'Ta journée, un écran';

  @override
  String get paywallSlideHomeCaption =>
      'Routines, eau, sommeil : trois cercles à fermer.';

  @override
  String get paywallSlideProgressTitle => 'Vois chaque centimètre';

  @override
  String get paywallSlideProgressCaption =>
      'Chaque mesure rejoint la courbe aussitôt.';

  @override
  String get paywallSlideAnalysisTitle => 'Cinq mesures, une forme';

  @override
  String get paywallSlideAnalysisCaption =>
      'Le radar désigne ton maillon faible.';

  @override
  String get paywallSlidePotentialTitle => 'Connais ton potentiel';

  @override
  String get paywallSlidePotentialCaption =>
      'Vois où tu te situes parmi les autres.';

  @override
  String get paywallSlideDisciplineTitle => 'Garde la série';

  @override
  String get paywallSlideDisciplineCaption =>
      'Chaque jour fait monter ton niveau.';

  @override
  String get paywallSlideRemindersTitle => 'Rappelé au bon moment';

  @override
  String get paywallSlideRemindersCaption =>
      'Règle tes heures, l\'appli fait le reste.';

  @override
  String get paywallSlidePostureTitle => 'Corrige ta posture';

  @override
  String get paywallSlidePostureCaption =>
      'Une photo de profil, un contrôle rapide, une routine claire.';

  @override
  String paywallTrialHeadline(String days) {
    return '$days JOURS OFFERTS';
  }

  @override
  String paywallTrialThen(String price) {
    return 'Puis $price · annulable à tout moment';
  }

  @override
  String paywallYearlyBilled(String price) {
    return '$price / an · annulable à tout moment';
  }

  @override
  String get obBedtimeTitle => 'À quelle heure te couches‑tu ?';

  @override
  String get obBedtimeSubtitle => 'Ton rappel de sommeil suivra cette heure.';

  @override
  String get obWorkoutTimeTitle => 'À quelle heure t\'entraînes‑tu ?';

  @override
  String get obWorkoutTimeSubtitle =>
      'Pour que le rappel arrive au bon moment.';

  @override
  String get obMealsTitle => 'Combien de repas par jour ?';

  @override
  String get obMealsSubtitle => 'Touche une heure pour la régler à ton rythme.';

  @override
  String obMealsCount(String count) {
    return '$count repas';
  }

  @override
  String obMealLabel(String n) {
    return 'Repas $n';
  }

  @override
  String get obProteinTitle => 'Combien de protéines par jour ?';

  @override
  String get obProteinSubtitle =>
      'Une valeur approximative suffit pour bâtir ton plan.';

  @override
  String get obCaloriesTitle => 'Combien de calories par jour ?';

  @override
  String get obCaloriesSubtitle =>
      'Une estimation suffit, on l\'affinera ensemble.';

  @override
  String get obNotSure => 'Je ne sais pas';

  @override
  String get silNow => 'MAINTENANT';

  @override
  String get silPotential => 'POTENTIEL';

  @override
  String get chartMeasured => 'Tes mesures';

  @override
  String chartPotential(String height) {
    return 'Potentiel $height';
  }

  @override
  String chartDream(String height) {
    return 'Ton objectif $height';
  }

  @override
  String get targetsTitle => 'Aujourd\'hui, pour toi';

  @override
  String get targetsSubtitle =>
      'Calculé selon ton âge, ton poids et ton entraînement.';

  @override
  String get targetProtein => 'Protéines';

  @override
  String get targetCalcium => 'Calcium';

  @override
  String get targetVitaminD => 'Vitamine D';

  @override
  String get targetWater => 'Eau';

  @override
  String get targetSleep => 'Sommeil';

  @override
  String get targetMove => 'Entraînement';

  @override
  String targetPerMeal(String g) {
    return '$g g par repas';
  }

  @override
  String get unitHours => 'h';

  @override
  String get unitMinutes => 'min';

  @override
  String get planStrength => 'Force';

  @override
  String get planJump => 'Sauts & sprints';

  @override
  String get planMobility => 'Étirements';

  @override
  String get planSport => 'Sport';

  @override
  String get planPosture => 'Posture';

  @override
  String get planRest => 'Repos';

  @override
  String planWeekTitle(int days) {
    return 'Ta semaine : $days jours d\'entraînement';
  }

  @override
  String get planPreviewTitle => 'Ton plan est prêt';

  @override
  String planPreviewTraining(int days) {
    return '$days jours d\'entraînement par semaine, pensés pour la croissance';
  }

  @override
  String planPreviewProtein(int grams) {
    return '$grams g de protéines par jour, répartis sur tes repas';
  }

  @override
  String planPreviewSleep(String hours) {
    return '$hours heures de sommeil, avec un rappel du coucher';
  }

  @override
  String nTrainTitle(String plan, int minutes) {
    return 'Aujourd\'hui : $plan · $minutes min';
  }

  @override
  String get nRestTitle => 'Aujourd\'hui, repos';

  @override
  String get nRestBody =>
      'Dix minutes d\'étirements suffisent. La récupération fait partie du plan.';

  @override
  String nProteinTitle(int grams) {
    return 'Objectif protéines du jour : $grams g';
  }

  @override
  String nProteinBody(int grams) {
    return 'Environ $grams g par repas : œufs, yaourt, poulet, lentilles.';
  }

  @override
  String nWaterTitle(String liters) {
    return 'Objectif eau : $liters';
  }

  @override
  String get nWaterBody =>
      'Un verre maintenant et tu restes dans le plan du jour.';

  @override
  String get nSleepTitle => 'C\'est l\'heure de se coucher';

  @override
  String nSleepBody(String hours) {
    return 'Objectif : $hours heures. Écrans éteints, lumière tamisée.';
  }

  @override
  String nMeasureBody(String potential) {
    return 'Ton potentiel : $potential. Mesure-toi le matin et regarde ta courbe avancer.';
  }

  @override
  String get nTrialDay1Title => 'Ton plan t\'attend';

  @override
  String nTrialDay1Body(String plan, int minutes) {
    return 'Aujourd\'hui : $plan, $minutes min. Note ta taille pour lancer ta courbe.';
  }

  @override
  String get nTrialEndTitle => 'Ton essai gratuit se termine demain';

  @override
  String nTrialEndBody(String price) {
    return 'Ensuite, il continue à $price. Ton plan et tes progrès restent enregistrés.';
  }

  @override
  String get trophyContinue => 'On continue';

  @override
  String get guideSteps => 'Étape par étape';

  @override
  String get guideMistakes => 'Erreurs fréquentes';

  @override
  String get guideTip => 'Astuce';

  @override
  String get homeHeroTitle => 'Ta taille et ton potentiel';

  @override
  String homeHeroGap(String cm) {
    return 'Encore $cm devant toi';
  }

  @override
  String get anSubtitle => 'Ton score, ce qui le fait bouger et où tu vas';

  @override
  String get anScoreLabel => 'Score BeTaller';

  @override
  String get anTierStarting => 'Départ';

  @override
  String get anTierBuilding => 'En progrès';

  @override
  String get anTierRising => 'En hausse';

  @override
  String get anTierStrong => 'Solide';

  @override
  String get anTierPeak => 'Sommet';

  @override
  String anTrendUp(int n) {
    return '+$n depuis la semaine dernière';
  }

  @override
  String anTrendDown(int n) {
    return '-$n depuis la semaine dernière';
  }

  @override
  String get anTrendFlat => 'Comme la semaine dernière';

  @override
  String get anTrendFirst => 'Ta tendance démarre la semaine prochaine';

  @override
  String anNextTier(int n, String tier) {
    return '$n points avant $tier';
  }

  @override
  String get anTopTier => 'Niveau max. Garde le cap';

  @override
  String anCoverage(int n, int total) {
    return 'Basé sur $n signaux sur $total';
  }

  @override
  String get anNoScoreTitle => 'Pas encore assez de données';

  @override
  String get anNoScoreBody =>
      'Note ton sommeil, un peu d\'eau ou un entraînement aujourd\'hui et ton premier score apparaît.';

  @override
  String get anFastestWin => 'Gain le plus rapide';

  @override
  String get anBreakdownTitle => 'Ce qui compose ton score';

  @override
  String get anBreakdownHint =>
      'Chaque signal est noté de 0 à 100 à partir de tes données. Le pourcentage indique son poids.';

  @override
  String anWeight(int n) {
    return '$n %';
  }

  @override
  String get anNoData => 'Pas encore de données';

  @override
  String get anNotCounted => 'Non compté';

  @override
  String get anFTraining => 'Entraînement';

  @override
  String get anFConsistency => 'Régularité';

  @override
  String get anFSleep => 'Sommeil';

  @override
  String get anFHydration => 'Hydratation';

  @override
  String get anFNutrition => 'Nutrition';

  @override
  String get anFPosture => 'Posture';

  @override
  String get anFMeasuring => 'Mesure';

  @override
  String get anFGrowth => 'Vitesse de croissance';

  @override
  String get anFHeadroom => 'Marge de croissance';

  @override
  String anBTraining(int done, int planned) {
    return '$done jours d\'entraînement sur $planned prévus ces 7 derniers jours';
  }

  @override
  String get anBTrainingNone =>
      'Compte tes jours d\'entraînement par rapport à ton plan de la semaine.';

  @override
  String anBConsistency(int streak, int active, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      streak,
      locale: localeName,
      other: '$streak jours',
      one: '$streak jour',
    );
    return 'Série de $_temp0, $active jours sur $days avec la moitié du plan faite';
  }

  @override
  String get anBConsistencyNone =>
      'Compte ta série et les jours où tu fais au moins la moitié du plan.';

  @override
  String anBSleep(String hours, String target, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days nuits notées',
      one: '$days nuit notée',
    );
    return '$hours h par nuit en moyenne, objectif $target h, $_temp0';
  }

  @override
  String get anBSleepNone => 'Aucun sommeil noté ces 7 derniers jours.';

  @override
  String anBHydration(String litres, String target, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours notés',
      one: '$days jour noté',
    );
    return '$litres par jour en moyenne, objectif $target, $_temp0';
  }

  @override
  String get anBHydrationNone => 'Aucune eau notée ces 7 derniers jours.';

  @override
  String anBNutrition(int done, int planned) {
    return '$done habitudes alimentaires sur $planned faites ces 7 derniers jours';
  }

  @override
  String get anBNutritionNone =>
      'Compte les habitudes protéines, calcium, zinc et vitamine D de ton plan.';

  @override
  String anBPosture(int raw, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours',
      one: '$days jour',
    );
    return 'Contrôle au mur $raw/100, il y a $_temp0';
  }

  @override
  String anBPostureToday(int raw) {
    return 'Contrôle au mur $raw/100, aujourd\'hui';
  }

  @override
  String get anBPostureNone => 'Pas encore de contrôle de posture.';

  @override
  String anBMeasuring(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours',
      one: '$days jour',
    );
    return 'Dernière mesure il y a $_temp0';
  }

  @override
  String get anBMeasuringToday => 'Mesuré aujourd\'hui';

  @override
  String get anBMeasuringNone => 'Pas encore de mesure.';

  @override
  String anBGrowth(String v, String e) {
    return '$v par an, typique à ton âge $e';
  }

  @override
  String get anBGrowthNone =>
      'Il faut deux mesures espacées d\'environ six mois.';

  @override
  String get anBGrowthAdult =>
      'Les cartilages de croissance se ferment souvent vers 21 ans, donc la vitesse de croissance ne compte pas pour toi.';

  @override
  String anBHeadroom(String cm) {
    return '$cm entre aujourd\'hui et ton potentiel';
  }

  @override
  String get anATraining => 'Lance l\'entraînement du jour';

  @override
  String get anAConsistency => 'Termine la moitié du plan du jour';

  @override
  String get anASleepLog => 'Note ta nuit dernière';

  @override
  String anASleep(String target) {
    return 'Dors $target h cette nuit';
  }

  @override
  String get anAHydrationLog => 'Note un verre d\'eau';

  @override
  String anAHydration(String left) {
    return 'Bois encore $left aujourd\'hui';
  }

  @override
  String get anAHydrationDone => 'Objectif atteint. Pareil demain';

  @override
  String get anANutrition => 'Coche les habitudes alimentaires du jour';

  @override
  String get anAPostureFirst => 'Fais le contrôle de posture en 1 minute';

  @override
  String get anAPostureRedo => 'Refais ton contrôle de posture';

  @override
  String get anAPostureKeep => 'Garde la routine posture quotidienne';

  @override
  String get anAMeasure => 'Mesure ta taille maintenant';

  @override
  String get anAMeasureKeep => 'Remesure-toi la semaine prochaine';

  @override
  String anAGrowthWait(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours',
      one: '$days jour',
    );
    return 'Remesure-toi dans $_temp0';
  }

  @override
  String get anAGrowth => 'Mesure-toi toutes les 2 semaines pour le suivre';

  @override
  String get anAHeadroom => 'Vois ton potentiel';

  @override
  String get anPotentialTitle => 'Ton potentiel';

  @override
  String get anPotentialLabel => 'Taille adulte estimée';

  @override
  String anPotentialToGo(String cm) {
    return 'encore +$cm';
  }

  @override
  String get anPotentialReached => 'Tu as atteint ta taille estimée';

  @override
  String get anPotentialNote =>
      'Le même chiffre partout dans l\'appli. Il ne fait que monter.';

  @override
  String anDreamLine(String h) {
    return 'Ton objectif : $h';
  }

  @override
  String get anSourcesTitle => 'D\'où viennent les centimètres';

  @override
  String get anSourcesGenes => 'Gènes et âge';

  @override
  String get anSourcesHabits => 'Sommeil, alimentation, sport';

  @override
  String get anSourcesPosture => 'Posture';

  @override
  String get anPctTitle => 'Taille pour ton âge';

  @override
  String anPctValue(int p) {
    return 'Tu dépasses $p % des gens de ton âge';
  }

  @override
  String get anPctBasis =>
      'Courbes de croissance CDC (États-Unis), même âge et sexe';

  @override
  String get anPctMore => 'Comparaison complète';

  @override
  String get anNeedsBasis =>
      'Calculé selon ton âge, ton poids et ton entraînement';

  @override
  String get anCalcium => 'Calcium';

  @override
  String get anVitaminD => 'Vitamine D';

  @override
  String get anMovement => 'Activité';

  @override
  String get anUnitMin => 'min';

  @override
  String get anUnitHours => 'h';

  @override
  String get anPerDay => 'par jour';

  @override
  String get anPerNight => 'par nuit';

  @override
  String get anUnlockScoreTitle => 'Ton score BeTaller complet';

  @override
  String get anUnlockScoreBody =>
      'Le score, les neuf signaux derrière et quoi faire ensuite.';

  @override
  String get anUnlockSourcesTitle => 'Vois d\'où viennent tes centimètres';

  @override
  String get anUnlockNeedsTitle => 'Tes besoins du jour, calculés pour toi';

  @override
  String get anUnlockCta => 'Débloquer';

  @override
  String get anFlowResultTitle => 'Enregistré sur ton graphique';

  @override
  String get anFlowResultBody =>
      'Tes tailles passées sont maintenant sur la même courbe que tes mesures et ton potentiel.';

  @override
  String get anFlowOpenAnalysis => 'Ouvre ton analyse';

  @override
  String anTopPct(int p) {
    return 'TOP $p %';
  }

  @override
  String get anNeedsTitle => 'Tes besoins du jour';

  @override
  String get pgUnlockPro => 'Débloquer avec Pro';

  @override
  String get pgPhotosLockedTitle => 'Vois ta transformation';

  @override
  String get pgPhotosLockedBody =>
      'Enregistre une photo avec ta taille toutes les deux semaines et compare-en deux avec un curseur.';

  @override
  String get pgTransformationTitle => 'Ta transformation';

  @override
  String get pgHeightChange => 'écart de taille';

  @override
  String get pgDaysApart => 'jours d\'écart';

  @override
  String pgCompareMeaningGrew(String delta, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours',
      one: '$days jour',
    );
    return '$delta entre ces deux photos, prises à $_temp0 d\'écart.';
  }

  @override
  String pgCompareMeaningSame(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours',
      one: '$days jour',
    );
    return 'Même taille, à $_temp0 d\'écart. La posture et la silhouette changent d\'abord, la taille suit sur des mois.';
  }

  @override
  String get pgModeSlider => 'Curseur';

  @override
  String get pgModeSideBySide => 'Côte à côte';

  @override
  String get pgDragToReveal => 'Fais glisser pour comparer';

  @override
  String get pgOnePhotoTitle => 'Ta photo avant est enregistrée';

  @override
  String pgOnePhotoBody(String date) {
    return 'Prends la suivante le $date dans la même pose pour voir ta première comparaison.';
  }

  @override
  String get pgEmptyTitle => 'Commence ta transformation';

  @override
  String get pgEmptyBody =>
      'Une photo toutes les deux semaines, même pose, même endroit, avec ta taille. Dans quelques mois, tu passeras du jour 1 à aujourd\'hui d\'un glissement.';

  @override
  String get pgTakeFirstPhoto => 'Prends ta première photo';

  @override
  String get pgPhotoDueNow => 'Nouvelle photo à prendre';

  @override
  String pgNextPhotoOn(String date) {
    return 'Prochaine photo $date';
  }

  @override
  String pgDayN(int n) {
    return 'Jour $n';
  }

  @override
  String get pgNewPhoto => 'Nouvelle photo';

  @override
  String get pgGuideTitle => 'La même pose, à chaque fois';

  @override
  String get pgGuideSubtitle =>
      'Les photos ne se comparent bien que si elles sont prises de la même façon.';

  @override
  String get pgGuideGhost =>
      'Ta dernière photo apparaît en transparence. Aligne-toi dessus.';

  @override
  String get pgGuideStep1 => 'Tiens-toi à 2 m, téléphone à hauteur de poitrine';

  @override
  String get pgGuideStep2 => 'Face à l\'objectif, pieds joints, bras relâchés';

  @override
  String get pgGuideStep3 =>
      'Même endroit, même lumière, vêtements près du corps';

  @override
  String get pgGuideDistance => '2 m';

  @override
  String get pgChestHeight => 'hauteur de poitrine';

  @override
  String get pgTakePhoto => 'Prendre la photo';

  @override
  String get pgFromGallery => 'Choisir dans la galerie';

  @override
  String get pgChoosePhoto => 'Choisis une photo';

  @override
  String get pgPostureTitle => 'Contrôle de posture';

  @override
  String get pgPostureLockedTitle => 'Trouve tes points faibles';

  @override
  String get pgPostureLockedBody =>
      'Note ta tête, tes épaules et ton bas du dos, reçois deux exercices pour chaque zone et suis ton score semaine après semaine.';

  @override
  String get pgAreaHead => 'Tête';

  @override
  String get pgAreaShoulders => 'Épaules';

  @override
  String get pgAreaLowerBack => 'Bas du dos';

  @override
  String get pgHeadMeaning0 =>
      'Ta tête est bien au-dessus de tes épaules. Garde-la là avec un petit rappel chaque jour.';

  @override
  String get pgHeadMeaning1 =>
      'Ta tête part vers l\'avant quand tu te relâches. Très courant avec beaucoup d\'écran, et vite corrigé.';

  @override
  String get pgHeadMeaning2 =>
      'Ta tête est en avant de tes épaules. Corrige ça en premier : ça te fait paraître plus petit sur chaque photo.';

  @override
  String get pgShouldersMeaning0 =>
      'Épaules alignées avec tes oreilles. Ton haut du dos fait son travail.';

  @override
  String get pgShouldersMeaning1 =>
      'Épaules un peu en avant. Une poitrine raide les tire vers l\'intérieur ; l\'ouvrir les ramène en place.';

  @override
  String get pgShouldersMeaning2 =>
      'Épaules enroulées. Ton haut du dos se courbe vers l\'avant, ce qui te fait perdre de la hauteur debout.';

  @override
  String get pgLowerBackMeaning0 =>
      'Une courbe neutre. Tes hanches et tes abdos tiennent ta colonne là où il faut.';

  @override
  String get pgLowerBackMeaning1 =>
      'Un bas du dos plat. Un peu d\'extension et de mobilité ramènent la courbe naturelle.';

  @override
  String get pgLowerBackMeaning2 =>
      'Une forte cambrure. Des fléchisseurs de hanche raides basculent ton bassin vers l\'avant ; les étirer et renforcer tes abdos rééquilibre.';

  @override
  String get pgLegacyMeaning =>
      'Enregistré par une ancienne version sans ces questions. Refais le contrôle pour un conseil sur cette zone.';

  @override
  String get pgHowItWorks => 'Comment marche le contrôle';

  @override
  String get pgYourPosture => 'Ta posture';

  @override
  String pgCheckedOn(String date) {
    return 'Fait le $date';
  }

  @override
  String get pgOutOf100 => 'sur 100';

  @override
  String get pgAllAreasGood =>
      'Les trois zones sont bonnes. Garde-les comme ça.';

  @override
  String pgStartWith(String area) {
    return 'Commence par : $area';
  }

  @override
  String pgVsLastCheck(String delta) {
    return '$delta depuis le dernier contrôle';
  }

  @override
  String get pgStatusGood => 'Bien';

  @override
  String get pgStatusFair => 'Peut mieux faire';

  @override
  String get pgStatusFix => 'À corriger d\'abord';

  @override
  String get pgKeepItWith => 'Pour garder ça';

  @override
  String get pgFixItWith => 'Pour corriger';

  @override
  String get pgRetakeNow => 'C\'est l\'heure de ton contrôle de la semaine';

  @override
  String pgRetakeIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Prochain contrôle dans $n jours',
      one: 'Prochain contrôle demain',
    );
    return '$_temp0';
  }

  @override
  String get pgRetakeBodyDue =>
      'Même mur, mêmes trois questions. Un contrôle par semaine montre si les exercices marchent.';

  @override
  String pgRetakeBodyWait(String date) {
    return 'Fais les exercices ci-dessus jusqu\'au $date, puis refais le contrôle pour voir s\'ils ont marché.';
  }

  @override
  String get pgRetakeCheck => 'Refaire le contrôle';

  @override
  String get pgRetakeAnyway => 'Refaire maintenant';

  @override
  String get pgHistoryTitle => 'Tes scores';

  @override
  String pgSinceFirst(String delta) {
    return '$delta depuis le premier';
  }

  @override
  String get pgHistoryOne =>
      'C\'est ton premier contrôle. Refais-le dans 7 jours et ta courbe commence ici.';

  @override
  String get pgPostureIntroTitle => 'Tu te tiens bien droit ?';

  @override
  String get pgPostureIntroBody =>
      'Trois questions contre un mur, environ une minute. Tu obtiens un score et deux exercices pour chaque point faible.';

  @override
  String get pgPostureStep1 =>
      'Mets-toi contre un mur, talons, hanches et omoplates collés.';

  @override
  String get pgPostureStep2 =>
      'Prends une photo de profil, corps entier dans le cadre, pour pouvoir comparer plus tard.';

  @override
  String get pgPostureStep3 =>
      'Réponds honnêtement à trois questions. Ton score vient de tes réponses.';

  @override
  String get pgPostureStep4 =>
      'Refais-le une fois par semaine, au même moment de la journée.';

  @override
  String get pgStartCheck => 'Commencer le contrôle';

  @override
  String pgWeekRange(String start, String end) {
    return 'Du $start au $end';
  }

  @override
  String get pgGradeGreat => 'Semaine de champion';

  @override
  String get pgGradeGood => 'Bonne semaine';

  @override
  String get pgGradeOk => 'Ça démarre';

  @override
  String get pgGradeStart => 'Un nouveau départ';

  @override
  String get pgTopWeek => 'Top semaine';

  @override
  String pgVsLastWeek(String delta) {
    return '$delta depuis la semaine dernière';
  }

  @override
  String get pgDaysCompleted => 'jours avec le plan complet';

  @override
  String get pgDayStreak => 'jours de suite';

  @override
  String pgBestDay(String day) {
    return 'Meilleur : $day';
  }

  @override
  String get pgNextWeekFocus => 'Objectif de la semaine prochaine';

  @override
  String pgFocusPlan(int n, int done) {
    return 'Termine tout ton plan $n jours. Cette semaine, tu l\'as fait $done fois.';
  }

  @override
  String pgFocusWorkouts(int n, int done) {
    return 'Cale $n entraînements. Cette semaine, tu en as fait $done.';
  }

  @override
  String get pgFocusMeasure =>
      'Mesure ta taille une fois, le matin, pieds nus, au même endroit. C\'est comme ça que tu verras le vrai changement.';

  @override
  String pgFocusKeepDay(String day) {
    return 'Tous les objectifs sont atteints. Maintenant, fais aussi de $day une journée complète.';
  }

  @override
  String get pgFocusKeep =>
      'Tous les objectifs atteints, chaque jour complet. Même plan, même rythme.';

  @override
  String get pgHeightThisWeek => 'Taille cette semaine';

  @override
  String pgHeightNow(String height) {
    return 'Maintenant $height';
  }

  @override
  String get pgNoMeasurementWeek => 'Pas encore de mesure cette semaine';

  @override
  String get pgFirstMeasurement => 'Ta première mesure';

  @override
  String pgStartedAt(String height) {
    return 'Départ $height';
  }

  @override
  String pgPotentialAt(String height) {
    return 'Potentiel $height';
  }

  @override
  String pgToPotential(String cm) {
    return 'Encore $cm jusqu\'à ton potentiel estimé.';
  }

  @override
  String get pgPotentialReached =>
      'Tu es à ton potentiel estimé. Le travail de posture peut encore ajouter à ce que tu montres.';

  @override
  String get pgHabitsToday => 'Noté aujourd\'hui';

  @override
  String plWorkoutMeta(int moves, int minutes) {
    return '$moves exercices · $minutes min';
  }

  @override
  String plDoneCount(int done, int total) {
    return '$done/$total faits';
  }

  @override
  String get plStartWorkout => 'Commencer l\'entraînement';

  @override
  String get plContinueWorkout => 'Reprendre l\'entraînement';

  @override
  String get plWorkoutDoneToday => 'Séance du jour terminée';

  @override
  String get plTraining => 'Entraînement';

  @override
  String get plHabits => 'Habitudes du jour';

  @override
  String get plRestDayNote =>
      'Journée légère : un court flow de yoga te garde souple pour demain.';

  @override
  String plDoseReps(int sets, int reps) {
    return '$sets x $reps reps';
  }

  @override
  String plDoseSeconds(int sets, int seconds) {
    return '$sets x $seconds s';
  }

  @override
  String plDoseSecondsSide(int sets, int seconds) {
    return '$sets x $seconds s de chaque côté';
  }

  @override
  String plDoseMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String plHabitProtein(int grams) {
    return '$grams g répartis sur tes repas';
  }

  @override
  String plHabitWater(String liters) {
    return '$liters dans la journée';
  }

  @override
  String plHabitSleep(String hours) {
    return '$hours h cette nuit';
  }

  @override
  String get plYourRoutines => 'Tes routines';

  @override
  String get plNewRoutine => 'Nouvelle routine';

  @override
  String get plCustomEmpty =>
      'Crée ta propre routine et coche-la ici chaque jour.';

  @override
  String plDeleteRoutineQ(String name) {
    return 'Supprimer « $name » ?';
  }

  @override
  String get plHoldToDelete =>
      'Appuie longuement sur une routine pour la supprimer.';

  @override
  String plSetOf(int current, int total) {
    return 'Série $current sur $total';
  }

  @override
  String get plRest => 'Repos';

  @override
  String get plStartSet => 'Lancer la série';

  @override
  String get plSetDone => 'Série terminée';

  @override
  String get plSkipRest => 'Passer le repos';

  @override
  String get plNextMove => 'Exercice suivant';

  @override
  String get plSkipMove => 'Passer';

  @override
  String plUpNext(String name) {
    return 'Ensuite : $name';
  }

  @override
  String get plLastMove => 'Dernier exercice';

  @override
  String get plWorkoutComplete => 'Séance terminée';

  @override
  String plWorkoutSummary(int moves, int minutes) {
    return '$moves exercices en $minutes min environ. Chaque entraînement compte.';
  }

  @override
  String get plEachSide => 'Chaque côté';

  @override
  String get plMoveDone => 'Exercice fait';

  @override
  String plRepsBig(int reps) {
    return '$reps reps';
  }

  @override
  String get plSessionHint =>
      'Va à ton rythme et touche terminé quand tu as fini.';

  @override
  String plProgramDayOf(int day, int total) {
    return 'Jour $day sur $total';
  }

  @override
  String get plTodayStep => 'L\'étape du jour';

  @override
  String get plTickToComplete =>
      'Coche chaque exercice pour valider la journée';

  @override
  String plNextDayTomorrow(int day) {
    return 'Le jour $day s\'ouvre demain. Récupérer fait partie de la croissance.';
  }

  @override
  String plNextLevelIn(int days, int level) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours',
      one: '$days jour',
    );
    return '$_temp0 avant le niveau $level';
  }

  @override
  String get plProgramFinished =>
      'Les 70 jours sont faits. Tu as terminé le programme.';

  @override
  String plDayCompleteToast(int day) {
    return 'Jour $day terminé';
  }

  @override
  String get plLevelWeek => 'La semaine de ce niveau';

  @override
  String get plProgressionTitle => 'Comment ça progresse';

  @override
  String get plNow => 'Actuel';

  @override
  String plLevelN(int n) {
    return 'Niv $n';
  }

  @override
  String get plUnlockProgram => 'Débloquer le programme de 70 jours';

  @override
  String get plProgramPitch =>
      '10 niveaux, un par semaine. Chacun allonge tes gainages, ajoute des sauts et une série quand c\'est le moment.';

  @override
  String plDayLocked(int day) {
    return 'Termine d\'abord le jour $day';
  }

  @override
  String plCurrentDay(int day) {
    return 'Jour $day';
  }

  @override
  String get plTodaysTargets => 'Tes objectifs du jour';

  @override
  String get plTargetsBasis =>
      'Calculés selon ton âge, ton poids et ton entraînement';

  @override
  String plProteinSplit(int meals, int grams) {
    return '$meals repas x $grams g';
  }

  @override
  String get plZinc => 'Zinc';

  @override
  String get plMagnesium => 'Magnésium';

  @override
  String get plEnergy => 'Énergie';

  @override
  String get plChecklist => 'Ta liste du jour';

  @override
  String plCheckProtein(int grams) {
    return 'Protéines $grams g';
  }

  @override
  String plCheckCalcium(String mg) {
    return 'Calcium $mg mg';
  }

  @override
  String plCheckVitaminD(String iu) {
    return 'Vitamine D $iu UI';
  }

  @override
  String plCheckWater(String liters) {
    return 'Eau $liters';
  }

  @override
  String plFromMeals(String amount) {
    return '$amount grâce aux repas cochés';
  }

  @override
  String get plVitaminDNote =>
      '15 min de soleil de midi sur les bras et le visage, ou un complément validé par ton médecin';

  @override
  String plWaterLogged(String liters) {
    return '$liters notés pour l\'instant';
  }

  @override
  String get plMealPlan => 'Ton plan repas';

  @override
  String get plMealPlanSub =>
      'De vrais aliments, de vrais grammes, ajustés à tes objectifs';

  @override
  String get plSnack => 'Collation';

  @override
  String plMealSum(int protein, String calcium, String kcal) {
    return '$protein g protéines · $calcium mg calcium · $kcal kcal';
  }

  @override
  String plMealGoal(int grams) {
    return 'objectif $grams g';
  }

  @override
  String get plMarkEaten => 'Marquer comme mangé';

  @override
  String get plEaten => 'Mangé';

  @override
  String get plPlanTotal => 'Total du jour';

  @override
  String plFillEnergy(String planKcal, String kcal) {
    return 'Ces repas apportent environ $planKcal de tes $kcal kcal. Complète avec des fruits, des légumes, du pain ou du riz.';
  }

  @override
  String get plWeeklyMenu => 'Menu de la semaine';

  @override
  String get plWeeklyMenuSub =>
      'Une assiette différente chaque jour, les mêmes objectifs';

  @override
  String get plUnlockMenu => 'Débloquer tout le menu de la semaine';

  @override
  String get plRecipes => 'Recettes';

  @override
  String get plRecipesSub => 'Plats rapides riches en protéines';

  @override
  String get plNutritionGuide => 'Guide nutrition';

  @override
  String get plNutritionGuideSub => 'Nutriments, aliments, compléments';

  @override
  String plPieces(int n) {
    return '$n pce';
  }

  @override
  String get plFoodOats => 'Flocons d\'avoine';

  @override
  String get plFoodMilk => 'Lait';

  @override
  String get plFoodBanana => 'Banane';

  @override
  String get plFoodWalnuts => 'Noix';

  @override
  String get plFoodGreekYogurt => 'Yaourt grec';

  @override
  String get plFoodYogurt => 'Yaourt nature';

  @override
  String get plFoodEggs => 'Œufs';

  @override
  String get plFoodBread => 'Pain complet';

  @override
  String get plFoodWhiteCheese => 'Feta';

  @override
  String get plFoodHardCheese => 'Emmental';

  @override
  String get plFoodSalad => 'Salade tomate concombre';

  @override
  String get plFoodOrange => 'Orange';

  @override
  String get plFoodPeanutButter => 'Beurre de cacahuète';

  @override
  String get plFoodSpinach => 'Épinards';

  @override
  String get plFoodCottageCheese => 'Fromage cottage';

  @override
  String get plFoodChicken => 'Blanc de poulet';

  @override
  String get plFoodBulgur => 'Boulgour';

  @override
  String get plFoodAyran => 'Ayran (boisson au yaourt)';

  @override
  String get plFoodTuna => 'Thon en boîte';

  @override
  String get plFoodPasta => 'Pâtes';

  @override
  String get plFoodBeef => 'Bœuf maigre';

  @override
  String get plFoodRice => 'Riz';

  @override
  String get plFoodChickpeas => 'Pois chiches';

  @override
  String get plFoodSalmon => 'Saumon';

  @override
  String get plFoodBroccoli => 'Brocoli';

  @override
  String get plFoodPotato => 'Pommes de terre';

  @override
  String get plFoodLentils => 'Lentilles';

  @override
  String get plFoodSardines => 'Sardines';

  @override
  String get plFoodAlmonds => 'Amandes';

  @override
  String get plFoodKefir => 'Kéfir';

  @override
  String get plFoodPumpkinSeeds => 'Graines de courge';

  @override
  String get wtCoffee => 'Café';

  @override
  String get wtTea => 'Thé';

  @override
  String get wtCola => 'Cola';

  @override
  String get wtEnergyDrink => 'Énergie';

  @override
  String get crCustomBadge => 'Perso';

  @override
  String get crNameHint => 'ex. Étirements énergie du matin';

  @override
  String get crDoseHint => 'ex. 3x10 répétitions ou 3x30 secondes';

  @override
  String get paywallLifetime => 'À vie';

  @override
  String paywallOnce(String price) {
    return '$price une seule fois';
  }

  @override
  String get paywallLifetimeBadge => 'Sans abonnement';

  @override
  String get paywallLifetimeDisclaimer =>
      'Paiement unique · aucun abonnement, rien ne se renouvelle';

  @override
  String get pwSlidePotentialTitle => 'Découvre ton potentiel';

  @override
  String get pwSlidePotentialCaption =>
      'Calculé à partir de ton âge, de ta taille et de celle de tes parents.';

  @override
  String get pwSlideTodayTitle => 'Un plan pour chaque jour';

  @override
  String get pwSlideTodayCaption =>
      'De courts entraînements chaque jour, guidés en vidéo.';

  @override
  String get pwSlideProgramTitle => '70 jours, 10 niveaux';

  @override
  String get pwSlideProgramCaption =>
      'Chaque semaine, les exercices deviennent un peu plus durs.';

  @override
  String get pwSlideNutritionTitle => 'Mange pour grandir';

  @override
  String get pwSlideNutritionCaption =>
      'Tes objectifs du jour en protéines, calcium et vitamine D.';

  @override
  String get pwSlideChartTitle => 'Regarde ta courbe monter';

  @override
  String get pwSlideChartCaption =>
      'Chaque mesure s\'ajoute à ton chemin vers ton potentiel.';

  @override
  String get pwSlideScoreTitle => 'Un score pour tes habitudes';

  @override
  String get pwSlideScoreCaption =>
      'Vois quelle habitude améliorer en premier.';

  @override
  String get pwSlidePostureTitle => 'Redresse-toi dès aujourd\'hui';

  @override
  String get pwSlidePostureCaption =>
      'Un contrôle de posture rapide et les exercices pour la corriger.';

  @override
  String get pwExample => 'Exemple';

  @override
  String pwYouLine(String now, String potential) {
    return 'Toi : $now → potentiel $potential';
  }

  @override
  String pwExampleLine(String now, String potential) {
    return 'Exemple : $now → potentiel $potential';
  }

  @override
  String get tv3NewEyebrow => 'Nouveautés';

  @override
  String get tv3NewTitle => 'BeTaller a une grosse mise à jour';

  @override
  String get tv3NewDesc =>
      'Nouveau plan, nouveau programme, nouveau look. Voici les nouveautés.';

  @override
  String get tv3PotentialTitle => 'Voici ton potentiel';

  @override
  String get tv3PotentialDesc =>
      'Ta taille aujourd\'hui et celle que tu peux atteindre. Le plan comble l\'écart.';

  @override
  String get tv3TodayTitle => 'Ton plan du jour';

  @override
  String tv3TodayDesc(String button) {
    return 'Un entraînement court, fait pour aujourd\'hui. Touche $button et suis le guide.';
  }

  @override
  String get tv3ProgramTitle => '70 jours de discipline';

  @override
  String get tv3ProgramDesc =>
      'Une étape par jour sur 10 niveaux. Chaque jour s\'appuie sur le précédent.';

  @override
  String get tv3NutritionTitle => 'Tes objectifs du jour';

  @override
  String get tv3NutritionDesc =>
      'Protéines, calcium, vitamine D et eau, calculés pour ton corps.';

  @override
  String get tv3ChartTitle => 'Suis ta courbe';

  @override
  String get tv3ChartDesc =>
      'Mesure-toi toutes les une à deux semaines et vois ta ligne monter vers ton potentiel.';

  @override
  String get tv3ScoreTitle => 'Ton score BeTaller';

  @override
  String get tv3ScoreDesc =>
      'Un seul chiffre pour savoir où tu en es. Renforce d\'abord ton point faible.';

  @override
  String get tv3Next => 'Suivant';

  @override
  String get tv3ShowMe => 'Montre-moi';

  @override
  String get tv3Done => 'C\'est parti';

  @override
  String get obWhyTitle => 'Pourquoi veux-tu gagner des centimètres ?';

  @override
  String get obWhySubtitle =>
      'Choisis tout ce qui te correspond. Ton plan part de ta raison.';

  @override
  String get obWhyConfidence => 'Avoir plus confiance en moi';

  @override
  String get obWhyImpression => 'Faire une meilleure première impression';

  @override
  String get obWhySports => 'Progresser en sport';

  @override
  String get obWhyClothes => 'Que mes vêtements tombent mieux';

  @override
  String get obWhyPhotos => 'Mieux rendre en photo';

  @override
  String get obWhyPotential => 'Juste connaître mon potentiel';

  @override
  String get obTriedTitle => 'As-tu déjà essayé d\'autres applis de taille ?';

  @override
  String get obTriedSubtitle =>
      'Pas de mauvaise réponse. Ça nous aide à te montrer ce qui change ici.';

  @override
  String get obTriedStopped => 'Oui, mais j\'ai arrêté';

  @override
  String get obTriedStill => 'Oui, j\'en utilise encore une';

  @override
  String get obTriedFirst => 'Non, c\'est la première';

  @override
  String get obTriedStoppedTitle => 'Un chiffre seul ne te fait pas avancer';

  @override
  String get obTriedStoppedBody =>
      'La plupart des applis te donnent un chiffre. BeTaller en fait un plan quotidien à cocher, avec des rappels à tes heures.';

  @override
  String get obTriedStillTitle => 'Garde ce qui marche pour toi';

  @override
  String get obTriedStillBody =>
      'BeTaller ajoute le côté quotidien : un plan construit à partir de tes réponses, à cocher étape par étape.';

  @override
  String get obTriedFirstTitle => 'Un bon point de départ';

  @override
  String get obTriedFirstBody =>
      'Ici, tu n\'auras pas juste un chiffre. BeTaller transforme tes réponses en un plan quotidien à cocher.';

  @override
  String get obTriedCardTitle => 'Ce que tu coches chaque jour';

  @override
  String get obTriedItem1 => 'Un entraînement court, choisi pour ta semaine';

  @override
  String get obTriedItem2 => 'Ton objectif de protéines';

  @override
  String get obTriedItem3 => 'Au lit à l\'heure';

  @override
  String get obBlockTitle => 'Qu\'est-ce qui te freine ?';

  @override
  String get obBlockSubtitle =>
      'Choisis tout ce qui te correspond. Ton plan en tient compte.';

  @override
  String get obBlockForget => 'J\'oublie';

  @override
  String get obBlockTime => 'Pas assez de temps';

  @override
  String get obBlockExercises => 'Je ne sais pas quels exercices faire';

  @override
  String get obBlockMotivation => 'Je perds ma motivation';

  @override
  String get obBlockBedtime => 'Je me couche tard';

  @override
  String get obBlockMeals => 'Je saute des repas';

  @override
  String get obFirstTitle =>
      'Avec quelques centimètres de plus, tu fais quoi en premier ?';

  @override
  String get obFirstSubtitle => 'Imagine-le. C\'est vers ça que tu avances.';

  @override
  String get obFirstWardrobe => 'Renouveler ma garde-robe';

  @override
  String get obFirstMuscle => 'Prendre du muscle';

  @override
  String get obFirstPhotos => 'Poster plus de photos';

  @override
  String get obFirstTeam => 'Tenter ma chance dans une équipe';

  @override
  String get obFirstFeelGood => 'Rien de spécial, juste me sentir bien';

  @override
  String get obBuiltChip => 'Fait pour toi';

  @override
  String get obBuiltTitle => 'Ton plan, construit autour de toi';

  @override
  String get obBuiltReason => 'Ta raison';

  @override
  String get obBuiltGoal => 'Objectif';

  @override
  String get obBuiltWhen => 'Quand tu y seras';

  @override
  String get obBuiltBlockers => 'Ce qui te freine, et notre réponse';

  @override
  String get obFixForget => 'Des rappels aux heures que tu as choisies';

  @override
  String get obFixTime =>
      'Des entraînements courts, souvent 15 minutes environ';

  @override
  String get obFixExercises => 'Des exercices guidés en vidéo, pas à pas';

  @override
  String get obFixMotivation =>
      'Des séries et des niveaux pour garder le rythme';

  @override
  String get obFixBedtime =>
      'Un objectif de sommeil et un rappel avant le coucher';

  @override
  String get obFixMeals => 'Un objectif de protéines et un plan de repas';

  @override
  String get obNotifTitle => 'BeTaller te le rappelle au bon moment';

  @override
  String get obNotifSubtitle =>
      'Réglés sur les heures que tu nous as données. Tu peux les changer à tout moment.';

  @override
  String get obNotifWorkout => 'Entraînement';

  @override
  String obNotifWorkoutDetail(String time) {
    return '30 min avant ton entraînement de $time';
  }

  @override
  String get obNotifMeal => 'Repas et protéines';

  @override
  String obNotifMealDetail(String time) {
    return 'À ton repas de $time';
  }

  @override
  String get obNotifWater => 'Eau';

  @override
  String get obNotifWaterDetail => 'Une pause eau l\'après-midi';

  @override
  String get obNotifSleep => 'Place au calme';

  @override
  String obNotifSleepDetail(String time) {
    return 'Une heure avant ton coucher à $time';
  }

  @override
  String get obNotifAllow => 'Activer les rappels';

  @override
  String get obNotifNotNow => 'Pas maintenant';

  @override
  String get obNotifNow => 'maintenant';

  @override
  String get ftOneFree => '1 gratuit';

  @override
  String get ftFreeToday => 'Gratuit aujourd\'hui';

  @override
  String get ftContinuePro => 'Continuer avec Pro';

  @override
  String get ftNotNow => 'Pas maintenant';

  @override
  String get ftOutWorkoutTitle => 'Tu as utilisé ton entraînement gratuit';

  @override
  String get ftOutWorkoutBody =>
      'Garde ta série avec Pro : un entraînement guidé chaque jour, chaque exercice chronométré pour toi.';

  @override
  String get ftOutDayTitle => 'Ta première journée gratuite est terminée';

  @override
  String get ftOutDayBody =>
      'Ton plan, tes objectifs et tes progrès restent ici à lire. Garde ta série avec Pro : coche ton plan et note ton eau et ton sommeil chaque jour.';

  @override
  String get ftOutPostureTitle =>
      'Tu as utilisé ton contrôle de posture gratuit';

  @override
  String get ftOutPostureBody =>
      'Ton résultat reste ici. Refais le contrôle chaque semaine avec Pro et vois ta posture s\'améliorer.';

  @override
  String get ftOutPhotosTitle =>
      'Tu as utilisé ta comparaison de photos gratuite';

  @override
  String get ftOutPhotosBody =>
      'Cette paire reste à toi. Ajoute d\'autres photos et compare-en deux au choix avec Pro.';

  @override
  String get ftOutReportTitle => 'Tu as utilisé ton rapport hebdo gratuit';

  @override
  String get ftOutReportBody =>
      'Reçois ton rapport complet chaque semaine avec Pro : chaque jour noté, tes objectifs et un point à améliorer.';

  @override
  String get ftOutScoreTitle => 'Tu as vu le détail gratuit de ton score';

  @override
  String get ftOutScoreBody =>
      'Ton score reste affiché. Vois chaque jour avec Pro ce qui le compose et quoi faire ensuite.';

  @override
  String get ftOutArticleTitle => 'Tu as lu ton article gratuit';

  @override
  String get ftOutArticleBody =>
      'Cet article reste ouvert pour toi. Lis toute la bibliothèque avec Pro.';

  @override
  String get ftWhyWorkout => 'Les entraînements guidés font partie de Pro';

  @override
  String get ftWhyPlan => 'Cocher ton plan fait partie de Pro';

  @override
  String get ftWhyProgram => 'Le programme de 70 jours fait partie de Pro';

  @override
  String get ftWhyWater => 'Noter ton eau chaque jour fait partie de Pro';

  @override
  String get ftWhySleep => 'Noter ton sommeil chaque jour fait partie de Pro';

  @override
  String get ftWhyNutrition => 'Ton plan nutrition du jour fait partie de Pro';

  @override
  String get ftWhyPosture =>
      'Les contrôles de posture chaque semaine font partie de Pro';

  @override
  String get ftWhyPhotos => 'Les comparaisons de photos font partie de Pro';

  @override
  String get ftWhyReport => 'Ton rapport hebdo fait partie de Pro';

  @override
  String get ftWhyScore => 'Le détail de ton score fait partie de Pro';

  @override
  String get ftWhyArticle => 'Toute la bibliothèque fait partie de Pro';

  @override
  String get ftPlanLocked =>
      'Ton plan reste ici à lire. Le cocher fait partie de Pro.';

  @override
  String get ftNutritionLocked =>
      'Tes objectifs et tes repas restent ici à lire. Les cocher fait partie de Pro.';

  @override
  String get ftPreviewTag => 'Aperçu';

  @override
  String get ftPreviewTitle => 'C\'était ton aperçu';

  @override
  String get ftPreviewBody =>
      'La suite de cet entraînement fait partie de Pro. Voici ce qui t\'attend :';

  @override
  String get ftFreeWorkoutUsed =>
      'C\'était ton entraînement guidé gratuit. Avec Pro, il y en a un chaque jour.';

  @override
  String get ftScoreLockedTitle => 'Ce qui compose ton score';

  @override
  String get ftScoreLockedBody =>
      'Chaque partie de ton score, sur quoi elle repose et la prochaine chose à faire.';

  @override
  String get ftReportLockedTitle => 'Ta semaine complète';

  @override
  String get ftReportLockedBody =>
      'Chaque jour noté selon ton plan, tes objectifs, ta taille et un objectif pour la semaine prochaine.';

  @override
  String get ftPhotosLockedTitle => 'Compare ces deux photos';

  @override
  String get ftPhotosLockedBody =>
      'Ta comparaison gratuite est utilisée. Avec Pro, fais glisser entre deux photos au choix.';

  @override
  String get ftArticleFreeLine =>
      'Ton premier article est gratuit. Choisis celui que tu veux.';

  @override
  String get plFinishWorkout => 'Terminer';

  @override
  String get obTriedMostApps => 'La plupart des applis';

  @override
  String get obTriedThatsIt => 'Un chiffre, et c\'est tout.';

  @override
  String get obTriedPlanLabel => 'Ta journée avec BeTaller';

  @override
  String get obTriedProteinSub => 'Réparti sur tes repas';

  @override
  String get obTriedSleepSub => 'Un rappel avant de dormir';

  @override
  String get obTriedFeatVideo => 'Exercices en vidéo';

  @override
  String get obTriedFeatReminders => 'Rappels à tes horaires';

  @override
  String get obTriedFeatStreaks => 'Séries et niveaux';

  @override
  String get obBedtimeUnknown => 'Je ne sais pas, ça varie';

  @override
  String obBedtimeUnknownHint(String time) {
    return 'On te propose $time, selon le sommeil dont tu as besoin à ton âge. Tu peux changer quand tu veux.';
  }

  @override
  String get obWorkoutTimeUnknown =>
      'Je ne sais pas, je n\'ai pas d\'heure fixe';

  @override
  String obWorkoutTimeUnknownHint(String time) {
    return 'On part sur $time pour l\'instant. Tu peux changer quand tu veux.';
  }

  @override
  String obNotifSleepDetailSuggested(String time) {
    return 'Suggestion : coucher vers $time. Modifiable à tout moment.';
  }

  @override
  String obNotifWorkoutDetailSuggested(String time) {
    return 'Suggestion : entraînement vers $time. Modifiable à tout moment.';
  }

  @override
  String get obNotifSubtitleSuggested =>
      'Réglés sur tes horaires, avec une suggestion là où tu ne savais pas. Tu peux les changer quand tu veux.';

  @override
  String get plFoodBrownRice => 'Riz complet';

  @override
  String get unitHeightTitle => 'Unité de taille';

  @override
  String get unitWeightTitle => 'Unité de poids';

  @override
  String get unitWaterTitle => 'Unité d\'eau';

  @override
  String get unitOptCm => 'Centimètres';

  @override
  String get unitOptFtIn => 'Pieds et pouces';

  @override
  String get unitOptKg => 'Kilogrammes';

  @override
  String get unitOptLb => 'Livres';

  @override
  String get unitOptStLb => 'Stones et livres';

  @override
  String get unitOptLiters => 'Litres';

  @override
  String get unitOptFlOz => 'Onces liquides';

  @override
  String achieveGrowthImp(String amount) {
    return '$amount de croissance';
  }

  @override
  String achieveGrowthImpDesc(String amount) {
    return 'Enregistre $amount de croissance au total';
  }

  @override
  String get postureBenefitIn =>
      'Tête, épaules et bas du dos. Se tenir droit montre jusqu\'à environ 1 pouce de plus de ta vraie taille.';

  @override
  String get notifPostureBodyIn =>
      'Dos droit, épaules en arrière. Bonne posture = environ 1 pouce !';

  @override
  String get painPostureDescIn =>
      'Une bonne posture peut ajouter instantanément jusqu\'à environ 1 pouce. La routine posturale quotidienne de BeTaller installe ça en quelques semaines.';

  @override
  String get routinePostureDescIn =>
      'Garde le dos droit, les épaules en arrière. Vérifie toutes les heures. Une bonne posture = environ 1 pouce de différence.';

  @override
  String get sciPostureCheckIn =>
      'Une bonne posture peut te faire paraître environ 1 pouce plus grand tout de suite et évite la compression de la colonne';

  @override
  String get routineProteinDescLb =>
      'Œufs, poulet, poisson, produits laitiers. Au moins 0,7 g de protéines par lb de poids corporel par jour.';

  @override
  String pwPersonalTitle(String height) {
    return 'Ton plan pour atteindre $height est prêt';
  }

  @override
  String get pwPersonalEstimate =>
      'Potentiel estimé d\'après tes réponses, pas une garantie';

  @override
  String pwPersonalReason(String reason) {
    return 'Ta raison : $reason';
  }

  @override
  String pwPersonalBedtime(String time) {
    return 'Un rappel avant ton coucher de $time';
  }

  @override
  String get obParentUnknown => 'Je ne sais pas';

  @override
  String get obParentUnknownHint =>
      'On utilisera la taille adulte moyenne à la place. C\'est moins précis, et tu peux l\'ajouter dans ton profil quand tu veux.';

  @override
  String get obEthnicityWhy =>
      'Sert uniquement à estimer la taille du parent que tu ne connais pas.';

  @override
  String get resultNoParentNote =>
      'Estimé sans la taille d\'un de tes parents, donc moins précis. Ajoute-la dans ton profil quand tu veux.';

  @override
  String get resultNoParentsNote =>
      'Estimé sans la taille de tes parents, donc moins précis. Ajoute-les dans ton profil quand tu veux.';

  @override
  String get resultFootnoteEstimated =>
      'Estimation basée sur des courbes de croissance et des tailles adultes moyennes. Ce n\'est pas un avis médical.';

  @override
  String get obBudgetChip => 'PRIX JUSTE';

  @override
  String get obBudgetTitle =>
      'BeTaller est pensé pour le budget de chaque ado qui veut grandir';

  @override
  String get obBudgetDesc =>
      'Ta taille ne devrait pas dépendre de ton argent. C\'est pourquoi le prix est fixé pays par pays.';

  @override
  String obBudgetWeek(String price) {
    return 'Une semaine de Pro ici : $price';
  }

  @override
  String get obBudgetLocalTitle => 'Prix adapté à ton pays';

  @override
  String get obBudgetLocalDesc =>
      'Pas converti depuis le dollar : fixé pour les budgets de là où tu vis.';

  @override
  String get obBudgetWeekTitle => 'Commence par une semaine';

  @override
  String get obBudgetWeekDesc =>
      'Pas de gros paiement au départ. Annule quand tu veux dans les réglages de ton identifiant Apple.';

  @override
  String get obBudgetAllTitle => 'Tout dans une seule offre';

  @override
  String get obBudgetAllDesc =>
      'Exercices, sommeil, nutrition, posture et rapports de progrès.';

  @override
  String get obRateTitle => 'BeTaller a été créé pour vraiment t\'aider';

  @override
  String get obRateDesc =>
      'Si notre attention et notre honnêteté t\'ont plu, on serait ravis que tu nous notes.';

  @override
  String get obRateCta => 'Noter BeTaller';

  @override
  String get obRateLater => 'Plus tard';

  @override
  String paywallStartTrial(String days) {
    return 'Commencer $days jours gratuits';
  }

  @override
  String obBudgetTrial(String days) {
    return 'Ou essaie d\'abord $days jours gratuitement.';
  }

  @override
  String get obNameTitle => 'Comment on t\'appelle ?';

  @override
  String get obNameSubtitle =>
      'Facultatif. Ton plan et tes rappels l\'utiliseront.';

  @override
  String get obNameHint => 'Ton prénom';

  @override
  String get nWb1Title => 'Tu as zappé hier';

  @override
  String nWb1Body(String height) {
    return 'Ton plan $height t\'attend toujours. 10 minutes et c\'est réglé.';
  }

  @override
  String get nWb2Title => 'Tu as laissé tomber ta taille ?';

  @override
  String get nWb2Body => 'Ton plan dit que tu n\'as pas fini.';

  @override
  String nWb3Title(String gain) {
    return 'Et tes $gain ?';
  }

  @override
  String get nWb3Body =>
      'C\'est la part de ton estimation qui dépend de tes habitudes.';

  @override
  String nWb5Title(String name) {
    return '$name, ta courbe est à plat';
  }

  @override
  String get nWb5TitleNoName => 'Ta courbe est à plat';

  @override
  String get nWb5Body => 'Aucune mesure depuis 5 jours. Tu en es où ?';

  @override
  String get nWb7Title => 'Une semaine de perdue';

  @override
  String get nWb7Body =>
      'Tes potes n\'ont pas arrêté de grandir cette semaine. Et toi ?';

  @override
  String get nWb10Title => 'Ton estimation a peut-être changé';

  @override
  String get nWb10Body => 'Mesure-toi une fois et découvre le nouveau chiffre.';

  @override
  String nWb14Title(String height) {
    return 'Toujours $height ?';
  }

  @override
  String get nWb14Body => 'Ta dernière mesure date de deux semaines. Vérifie.';

  @override
  String get nWb21Title => 'Tu veux toujours ton plan ?';

  @override
  String get nWb21Body => 'Il est sauvegardé. Un appui et tu reprends.';

  @override
  String nWb30Title(String name) {
    return 'Dernier message, $name';
  }

  @override
  String get nWb30TitleNoName => 'Dernier message';

  @override
  String get nWb30Body =>
      'Tes données sont toujours là. Reviens quand tu veux.';

  @override
  String nTrainHookTitle(int minutes) {
    return '$minutes minutes te séparent du plan du jour';
  }

  @override
  String get nWaterHookTitle => 'Tu as bu de l\'eau ?';

  @override
  String nWaterHookBody(String liters) {
    return '$liters aujourd\'hui. Un verre maintenant.';
  }

  @override
  String nProteinHookTitle(int grams) {
    return '$grams g de protéines aujourd\'hui. Tu as commencé ?';
  }

  @override
  String nSleepHookTitle(String name) {
    return 'Lâche ton téléphone, $name';
  }

  @override
  String get nSleepHookTitleNoName => 'Lâche ton téléphone';

  @override
  String get nMeasureHookTitle => 'Tu as grandi cette semaine ?';

  @override
  String get nMeasureHookBody => 'Mesure-toi le matin pour le savoir.';

  @override
  String nStreakHookTitle(int streak) {
    return 'Ta série de $streak jours meurt ce soir';
  }

  @override
  String get nStreakHookBody => 'Une routine suffit à la sauver.';

  @override
  String get nPostureHookTitle => 'Vérifie ton dos tout de suite';

  @override
  String get nPostureHookBody => 'Épaules en arrière, menton droit.';

  @override
  String hkReturn(int days) {
    return '$days jours sans toi. Voyons ce qui a changé.';
  }

  @override
  String hkHabits(String gain) {
    return '$gain de ton estimation dépend de tes habitudes';
  }

  @override
  String hkStreakDay(int day) {
    return 'Jour $day. Ta série est encore plus dure à casser.';
  }

  @override
  String get hkPredictionUpdated =>
      'Ton estimation vient d\'être mise à jour. Touche pour la voir.';

  @override
  String get hkMeasureDue => 'Ton graphique attend la mesure de cette semaine';

  @override
  String get hkLeaveTitle => 'Ton plan est prêt. Tu pars sans l\'ouvrir ?';

  @override
  String get hkLeaveOpen => 'Voir mon plan';

  @override
  String get rsLockedSubtitle =>
      'On a calculé la taille que tu pourrais atteindre. Ton chiffre est verrouillé ci-dessous.';

  @override
  String get rsUnlock => 'Débloquer mon résultat';

  @override
  String get rsPaywallHeadline => 'Ton chiffre est prêt. On l\'ouvre ?';

  @override
  String get rsLockedChart => 'Vois où tu vas';

  @override
  String get rsLineHeight => 'Ta taille adulte';

  @override
  String get rsLineGrowth => 'Ce qu\'il te reste à grandir';

  @override
  String get rsLineRank => 'Ton rang à ton âge';

  @override
  String get rsProgressTitle => 'Tes séries et ta progression';

  @override
  String get rsStageStart => 'Début';

  @override
  String get rsStageNow => 'Plus fort';

  @override
  String get rsStagePeak => 'Pleine forme';

  @override
  String get rsLevelLine => 'Séries, progression et force';

  @override
  String get pwBuyWeekly => 'Démarrer l\'offre hebdo';

  @override
  String get pwBuyMonthly => 'Démarrer l\'offre mensuelle';

  @override
  String get pwBuyLifetime => 'Acheter à vie';

  @override
  String get obGenderSub =>
      'La croissance ne suit pas la même courbe chez les garçons et les filles.';

  @override
  String get obBirthSub =>
      'Le mois et l\'année suffisent. On voit ainsi où tu en es dans ta croissance.';

  @override
  String obAgeLine(int age) {
    return 'Tu as $age ans';
  }

  @override
  String get obAgeReplyGrowing =>
      'Tu es en pleine croissance. C\'est vraiment le moment où on va te faire grandir ensemble !';

  @override
  String get obAgeReplyLate =>
      'À cet âge, la croissance ralentit, mais elle ne s\'arrête pas au même moment pour tout le monde. On calcule la tienne dans un instant.';

  @override
  String get obAgeReplyAdult =>
      'À cet âge, les os ne s\'allongent presque plus. Ton plan mise sur la posture : c\'est là que reviennent les centimètres perdus à cause du dos rond.';

  @override
  String get obHwSub => 'L\'estimation part de ta taille d\'aujourd\'hui.';

  @override
  String get obFootSub =>
      'Les pieds grandissent avant le reste du corps, donc ta pointure donne un indice sur où tu en es.';

  @override
  String obFootLength(String length) {
    return 'Environ $length';
  }

  @override
  String get obWorkoutSub =>
      'On s\'en sert pour fixer tes objectifs de protéines et de calories.';

  @override
  String obNameNotif(String name) {
    return '$name, ton plan du jour est prêt';
  }

  @override
  String get obNameNotifAnon => 'Ton plan du jour est prêt';

  @override
  String get obNameNotifBody => 'Quelques exercices, environ 15 minutes.';

  @override
  String get obNamePreviewLabel => 'Tes rappels ressembleront à ça';

  @override
  String get obReplyTriedStopped =>
      'Alors promis, tu ne lâcheras pas BeTaller !';

  @override
  String get obReplyTriedStill =>
      'Alors tu verras vite la différence. En plus du chiffre, BeTaller te donne un plan à cocher chaque jour.';

  @override
  String get obReplyTriedFirst =>
      'Alors, vraiment bienvenue ! Pour grandir, tu viens de faire l\'un des meilleurs choix.';

  @override
  String get obReplyWhyConfidence =>
      'Quelqu\'un qui se tient droit paraît plus grand et plus à l\'aise. Ton plan commence par la posture.';

  @override
  String get obReplyWhyImpression =>
      'Une bonne part de la première impression vient de ta façon de te tenir. On s\'y met dès la première semaine.';

  @override
  String get obReplyWhySports =>
      'Les étirements et la suspension aident aussi sur le terrain. Ton plan a les deux.';

  @override
  String get obReplyWhyClothes =>
      'Les mêmes vêtements tombent autrement sur un dos droit. On s\'en occupe en premier.';

  @override
  String get obReplyWhyPhotos =>
      'En photo, c\'est la posture qui change le plus ta taille. Tu peux aussi comparer tes photos avant et après dans l\'appli.';

  @override
  String get obReplyWhyPotential =>
      'Ça marche. Encore quelques questions et on calcule ton potentiel.';

  @override
  String get obReplyWorkoutLow =>
      'Pas de souci. Ton plan commence par des entraînements courts, souvent 15 minutes environ.';

  @override
  String get obReplyWorkoutMid =>
      'Bon rythme. À cette cadence, le plan s\'intégrera sans mal.';

  @override
  String get obReplyWorkoutHigh =>
      'Tu t\'entraînes beaucoup. On augmente ton objectif de protéines en conséquence.';

  @override
  String get obReplyFirstWardrobe =>
      'Tu peux déjà penser à ta nouvelle longueur de pantalon.';

  @override
  String get obReplyFirstMuscle =>
      'Les exercices de ton plan préparent aussi le terrain pour ça.';

  @override
  String get obReplyFirstPhotos =>
      'Prends une photo le premier jour. Plus tard, tu aimeras les mettre côte à côte.';

  @override
  String get obReplyFirstTeam =>
      'On règle tes rappels pour que tu tiennes le rythme jusqu\'aux sélections.';

  @override
  String get obReplyFirstFeelGood => 'Il n\'y a pas de raison plus solide.';

  @override
  String get obDayTitle => 'Voici une journée avec BeTaller';

  @override
  String get obDayBody =>
      'Construite à partir de ce que tu nous as dit jusqu\'ici. Tu coches au fur et à mesure.';

  @override
  String obDayProtein(int grams) {
    return '$grams g de protéines';
  }

  @override
  String get obDayProteinSub => 'Ton premier repas est prêt';

  @override
  String obDaySleep(String time) {
    return 'Ton rappel sommeil de $time';
  }

  @override
  String get obDaySleepSub => 'Le rappel qui fait continuer ton aventure';

  @override
  String get obParentsSub =>
      'L\'essentiel de ta taille vient de tes parents. Ces deux chiffres sont la base de l\'estimation.';

  @override
  String get obSleepSub =>
      'L\'hormone de croissance est surtout libérée pendant le sommeil profond.';

  @override
  String obDreamDelta(String delta) {
    return '$delta de plus que ta taille actuelle';
  }

  @override
  String get obEthnicitySubAll =>
      'La taille adulte moyenne varie de quelques centimètres selon l\'origine.';

  @override
  String obEthReplyHigh(String avg) {
    return 'Les adultes de cette origine mesurent en moyenne $avg, au-dessus de la moyenne mondiale. Ton potentiel est très élevé !';
  }

  @override
  String obEthReplyMid(String avg) {
    return 'Les adultes de cette origine mesurent en moyenne environ $avg. Ton potentiel est élevé, et de bonnes habitudes peuvent t\'emmener au-dessus de la moyenne.';
  }

  @override
  String obEthReplyRising(String avg) {
    return 'Les adultes de cette origine mesurent en moyenne environ $avg, et ce chiffre monte vite depuis quelques générations. Ton potentiel est peut-être plus élevé que tu ne le penses.';
  }

  @override
  String get obEthReplyNoAnswer =>
      'Pas de souci. On part de tes parents et de tes propres mesures.';

  @override
  String obEthAbove(String avg, String you) {
    return 'Les adultes de cette origine mesurent en moyenne $avg. Tu fais déjà $you, au-dessus de la moyenne !';
  }

  @override
  String obEthNear(String avg, String you) {
    return 'Les adultes de cette origine mesurent en moyenne $avg. Avec $you, tu es pile dans la moyenne, et le but est de la dépasser.';
  }

  @override
  String obEthBelowYoung(String avg, String you) {
    return 'Les adultes de cette origine mesurent en moyenne $avg. Tu fais $you et tu es encore en pleine croissance, tu as donc le temps de la dépasser.';
  }

  @override
  String obEthBelowAdult(String avg, String you) {
    return 'Les adultes de cette origine mesurent en moyenne $avg. Tu fais $you, et la posture peut combler une partie de cet écart.';
  }

  @override
  String get obMealsUnknown => 'Je ne connais pas bien les heures';

  @override
  String get obMealsUnknownReply =>
      'Pas de souci, on a créé un plan heure par heure rien que pour toi.';

  @override
  String get obUnknownPlanned =>
      'Pas de souci, on planifie ça pour toi. Tu peux le changer quand tu veux.';

  @override
  String get obReplyWeCalc =>
      'Ne t\'inquiète pas, on calcule déjà ça pour toi.';

  @override
  String get obGoalDaysTitle => 'D\'ici quand veux-tu vraiment avoir grandi ?';

  @override
  String get obGoalDaysSub => 'Fixons une échéance à ton objectif.';

  @override
  String obGoalDaysN(int n) {
    return '$n jours';
  }

  @override
  String get obGoalYear => 'D\'ici 1 an';

  @override
  String get obGoalOpen => 'Autant que je peux grandir';

  @override
  String get obReplyGoal90 =>
      '90 jours, c\'est une bonne durée pour que la posture et les habitudes s\'installent. Tu verras le premier changement dans ta façon de te tenir.';

  @override
  String get obReplyGoal120 =>
      'En 120 jours, les habitudes sont en place. On suivra tes mesures ensemble tout du long.';

  @override
  String get obReplyGoal180 =>
      'Six mois, c\'est une durée réaliste pour voir la croissance sur le mètre.';

  @override
  String get obReplyGoal365 =>
      'Un an, c\'est le plan le plus solide. Grandir demande de la patience, et on est avec toi chaque jour.';

  @override
  String get obReplyGoalOpen =>
      'C\'est la bonne façon de voir les choses. Aussi loin que ton corps le permet, et on est avec toi chaque jour.';

  @override
  String get tv4TrackTitle => 'Eau et sommeil en un seul geste';

  @override
  String get tv4TrackDesc =>
      'Tes objectifs du jour sont calculés selon ton âge et ton poids. Coche-les au fil de la journée.';

  @override
  String get tv4PhotosTitle => 'Photos avant et après';

  @override
  String get tv4PhotosDesc =>
      'Prends la même pose, puis mets les semaines côte à côte.';

  @override
  String get tv4PostureTitle =>
      'Un contrôle de posture avec ton appareil photo';

  @override
  String get tv4PostureDesc =>
      'Il note ta façon de te tenir et te dit quoi corriger.';

  @override
  String get tv4ReportTitle => 'Ton rapport hebdo';

  @override
  String get tv4ReportDesc =>
      'Entraînement, sommeil et alimentation sur une seule page, chaque semaine.';

  @override
  String get tv4BreakdownTitle => 'Ce qui fait monter ton score';

  @override
  String get tv4BreakdownDesc =>
      'Il montre la part de chaque facteur et ta prochaine étape.';

  @override
  String get reminderProTitle => 'Les rappels sont inclus dans Pro';

  @override
  String get reminderProDesc =>
      'On te prévient à l\'heure de ton entraînement, de tes repas et du coucher.';

  @override
  String get nFw1Title => 'Jour deux, nouveaux exercices';

  @override
  String get nFw1Body =>
      'L\'entraînement d\'aujourd\'hui change de celui d\'hier. Il prend quelques minutes.';

  @override
  String get nFw2Title => 'Ton premier badge de série approche';

  @override
  String get nFw2Body =>
      'Termine trois jours d\'affilée et le badge Série de 3 jours se débloque.';

  @override
  String get nFw3Title => 'Jour de mesure';

  @override
  String get nFw3Body =>
      'Mesure ta taille et enregistre-la. Ton graphique gagne un nouveau point aujourd\'hui.';

  @override
  String get nFw4Title => 'Regardons ta posture';

  @override
  String get nFw4Body =>
      'Le contrôle de posture en photo prend une minute. Découvre ton score.';

  @override
  String get nFw5Title => 'Prends ta première photo';

  @override
  String get nFw5Body =>
      'Prends une photo aujourd\'hui. Dans quelques semaines, tu les mettras côte à côte.';

  @override
  String get nFw6Title => 'Ta première semaine se termine demain';

  @override
  String get nFw6Body =>
      'Termine aujourd\'hui et ton rapport hebdo sera prêt demain.';

  @override
  String get nFw7Title => 'Ta première semaine est bouclée';

  @override
  String get nFw7Body =>
      'Ton rapport hebdo est prêt. Mesure aussi ta taille encore une fois.';

  @override
  String nPmFirstTitle(String name) {
    return '$name, c\'est l\'heure de ton premier repas.';
  }

  @override
  String get nPmFirstTitleNoName => 'C\'est l\'heure de ton premier repas.';

  @override
  String get nPmFirstBody =>
      'Ton repas personnalisé est prêt. Si tu n\'en veux pas, tes macros et les nutriments qu\'il te faut sont prêts aussi. Ne saute surtout pas le premier repas.';

  @override
  String nPmMealTitle(String name, int n) {
    return '$name, c\'est l\'heure du repas $n.';
  }

  @override
  String nPmMealTitleNoName(int n) {
    return 'C\'est l\'heure du repas $n.';
  }

  @override
  String nPmMealBody(int protein, int calcium) {
    return '$protein g de protéines et $calcium mg de calcium. Ne saute surtout pas ce repas.';
  }

  @override
  String get nPmWaterTitle => 'Tu bois assez d\'eau ?';

  @override
  String nPmWaterBody(String name, String liters) {
    return '$name, pense à boire de l\'eau tout au long de la journée. Ton objectif du jour : $liters.';
  }

  @override
  String nPmWaterBodyNoName(String liters) {
    return 'Pense à boire de l\'eau tout au long de la journée. Ton objectif du jour : $liters.';
  }

  @override
  String get nPmTrainTitle => 'Ton entraînement commence dans 30 minutes !';

  @override
  String nPmTrainBody(int count, int minutes) {
    return 'Ton programme personnalisé t\'attend. Aujourd\'hui : $count exercices, environ $minutes minutes.';
  }

  @override
  String get nPmHabitTitle =>
      'Dans la journée, tu peux sauter un peu à la corde et t\'étirer';

  @override
  String nPmHabitBody(String name) {
    return '$name, n\'oublie pas ces petites habitudes.';
  }

  @override
  String get nPmHabitBodyNoName => 'N\'oublie pas ces petites habitudes.';

  @override
  String nPmSleepTitle(String name) {
    return '$name, l\'heure du coucher approche.';
  }

  @override
  String get nPmSleepTitleNoName => 'L\'heure du coucher approche.';

  @override
  String get pwMoreFeatures => 'Et bien d\'autres fonctionnalités.';

  @override
  String get libTitle => 'Bibliothèque d\'exercices';

  @override
  String libCount(int count) {
    return '$count exercices';
  }

  @override
  String get libJump => 'Sauts';

  @override
  String get libHang => 'Suspension';

  @override
  String get libStretch => 'Étirements';

  @override
  String get libStrength => 'Force';

  @override
  String get libPosture => 'Posture';

  @override
  String get libWeights => 'Poids';

  @override
  String get libWeightsNote =>
      'Il te faut des haltères ou un élastique. Choisis une charge qui te permet de finir chaque répétition proprement.';

  @override
  String get plFoodTurkey => 'Blanc de dinde';

  @override
  String get plFoodCod => 'Cabillaud';

  @override
  String get plFoodBeans => 'Haricots rouges';

  @override
  String get plFoodQuinoa => 'Quinoa';

  @override
  String get plFoodSweetPotato => 'Patate douce';

  @override
  String get plFoodApple => 'Pomme';

  @override
  String get plFoodBerries => 'Fraises';

  @override
  String get plFoodMozzarella => 'Mozzarella';

  @override
  String get plFoodHummus => 'Houmous';

  @override
  String get plFoodGreenBeans => 'Haricots verts';

  @override
  String get mgTitle => 'Jour de mesure';

  @override
  String mgBody(int days) {
    return 'Ta dernière mesure date d\'il y a $days jours. Mesure ta taille avant de continuer.';
  }

  @override
  String get mgTip1 => 'Sans chaussures, talons contre le mur.';

  @override
  String get mgTip2 =>
      'Regarde droit devant et pose un livre à plat sur ta tête.';

  @override
  String get mgTip3 =>
      'Mesure-toi le matin. La taille diminue un peu dans la journée.';

  @override
  String get mgLater => 'Pas possible aujourd\'hui';

  @override
  String get paTitle => 'Tes réponses du plan';

  @override
  String get paSubtitle =>
      'Ton plan et tes rappels en dépendent. Change une réponse et ils sont mis à jour.';

  @override
  String get paRowSubtitle => 'Jours d\'entraînement, objectif et horaires';

  @override
  String get paWorkout => 'Entraînement par semaine';

  @override
  String get paGoal => 'Durée du programme';

  @override
  String get paBedtime => 'Heure du coucher';

  @override
  String get paWorkoutTime => 'Heure d\'entraînement';

  @override
  String get restoreDone => 'Ton achat est restauré.';

  @override
  String get planPlaceTitle => 'Où tu t\'entraînes';

  @override
  String get planPlaceHome => 'À la maison, au poids du corps';

  @override
  String get planPlaceGym => 'En salle ou avec haltères';
}
