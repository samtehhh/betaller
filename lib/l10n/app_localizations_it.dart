// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get navHome => 'Home';

  @override
  String get navAnalysis => 'Analisi';

  @override
  String get navRoutines => 'Routine';

  @override
  String get disciplineTitle => 'Disciplina';

  @override
  String get disciplineProgramTitle => 'Programma di disciplina';

  @override
  String disciplineJourneyDay(int done, int total) {
    return '$done/$total giorni';
  }

  @override
  String get disciplineCompleteDay => 'Completa la giornata';

  @override
  String disciplineDayN(int n) {
    return 'Giorno $n';
  }

  @override
  String get disciplineLevels => 'Livelli';

  @override
  String get disciplineLevelDone => 'Fatto';

  @override
  String get disciplineLocked => 'Bloccato';

  @override
  String get disciplineTodayIs => 'Oggi';

  @override
  String get disciplineToday => 'Oggi';

  @override
  String get disciplineTodayPlan => 'Piano di oggi';

  @override
  String get disciplineWeek => 'Questa settimana';

  @override
  String get disciplineMonth => 'Questo mese';

  @override
  String get disciplineLevel => 'Livello di disciplina';

  @override
  String disciplineStreakDays(int days) {
    return '$days giorni di fila';
  }

  @override
  String disciplineToNext(int days) {
    return '$days giorni al prossimo livello';
  }

  @override
  String get disciplineMaxTier => 'Livello massimo raggiunto';

  @override
  String get disciplineTierSpark => 'Scintilla';

  @override
  String get disciplineTierSteady => 'Costante';

  @override
  String get disciplineTierSharp => 'Affilato';

  @override
  String get disciplineTierSolid => 'Solido';

  @override
  String get disciplineTierRelentless => 'Instancabile';

  @override
  String get disciplineTierUnbroken => 'Indomabile';

  @override
  String get disciplineTierLegend => 'Leggenda';

  @override
  String get goalPerfectDays => 'Giorni con il piano completo';

  @override
  String get goalWorkouts => 'Sessioni di allenamento';

  @override
  String get goalMeasurement => 'Misurazione dell\'altezza';

  @override
  String get goalPhoto => 'Foto dei progressi';

  @override
  String get goalPostureCheck => 'Controllo della postura';

  @override
  String get disciplineAllDone => 'Giornata completata';

  @override
  String disciplineDayProgress(int done, int total) {
    return '$done/$total completato';
  }

  @override
  String get navProgress => 'Progressi';

  @override
  String get trackingSection => 'I tuoi strumenti di monitoraggio';

  @override
  String get photosBenefit =>
      'Prima e dopo, fianco a fianco. Vedi il cambiamento invece di leggerlo.';

  @override
  String get postureBenefit =>
      'Testa, spalle e zona lombare. Stare dritto mostra fino a 2-3 cm in più della tua altezza reale.';

  @override
  String get reportBenefit =>
      'Valuta la tua settimana giorno per giorno e scopri dove hai perso il ritmo.';

  @override
  String get photosCta => 'Aggiungi una foto';

  @override
  String get postureCta => 'Analizza';

  @override
  String get reportCta => 'Apri il report';

  @override
  String get toolStateReady => 'Pronto';

  @override
  String get photosSummaryEmpty => 'Aggiungi la tua prima foto';

  @override
  String photosSummaryCount(int count) {
    return '$count foto';
  }

  @override
  String get postureSummaryEmpty => 'Ancora nessuna analisi';

  @override
  String postureSummaryScore(int score) {
    return '$score/100 postura';
  }

  @override
  String get navProfile => 'Profilo';

  @override
  String greeting(String name) {
    return 'Ciao, $name';
  }

  @override
  String get currentHeight => 'Altezza attuale';

  @override
  String get target => 'Obiettivo';

  @override
  String completed(String pct) {
    return '$pct% completato';
  }

  @override
  String remaining(String cm, String unit) {
    return '+$cm $unit rimanenti';
  }

  @override
  String get updateAnalysis => 'Aggiorna analisi';

  @override
  String get analysisSubtitle => 'Ottieni stime da altezze passate + abitudini';

  @override
  String get dailyRoutines => 'Routine giornaliere';

  @override
  String get allRoutinesDone => 'Tutte le routine completate!';

  @override
  String get water => 'Acqua';

  @override
  String get sleep => 'Sonno';

  @override
  String get growthSummary => 'Riepilogo crescita';

  @override
  String get total => 'TOTALE';

  @override
  String get last => 'ULTIMO';

  @override
  String get measurement => 'MIS.';

  @override
  String get dailyTip => 'Consiglio del giorno';

  @override
  String get waterTracking => 'Monitoraggio acqua';

  @override
  String get waterGoalReached => 'Obiettivo giornaliero raggiunto';

  @override
  String waterRemaining(String amount) {
    return 'Mancano $amount';
  }

  @override
  String get undo => 'Annulla';

  @override
  String waterToday(String amount) {
    return 'Oggi: $amount L';
  }

  @override
  String get sleepTracking => 'Monitoraggio sonno';

  @override
  String sleepTarget(String hours) {
    return 'Obiettivo: $hours ore';
  }

  @override
  String get hours => 'ore';

  @override
  String get save => 'Salva';

  @override
  String get cancel => 'Annulla';

  @override
  String get analysis => 'Analisi';

  @override
  String get betallerScore => 'Punteggio BeTaller';

  @override
  String get genetic => 'Genetico';

  @override
  String get growth => 'Crescita';

  @override
  String get nutrition => 'Nutrizione';

  @override
  String get sleepLabel => 'Sonno';

  @override
  String get discipline => 'Disciplina';

  @override
  String get improveScore => 'Migliora il tuo punteggio';

  @override
  String gradeProgress(String current, String next) {
    return '$current → $next';
  }

  @override
  String get nutritionCritical => 'Nutrizione critica!';

  @override
  String get nutritionStrengthen => 'Rafforza la nutrizione';

  @override
  String get sleepRecordAdd => 'Aggiungi registro sonno';

  @override
  String get sleepPoor => 'Programma di sonno scarso';

  @override
  String get sleepImprove => 'Migliora il sonno';

  @override
  String get startToday => 'Inizia oggi!';

  @override
  String routinesRemaining(int count) {
    return '$count routine rimanenti';
  }

  @override
  String get keepStreak => 'Mantieni la serie';

  @override
  String get addFirstMeasurement => 'Aggiungi prima misurazione';

  @override
  String get addMeasurement => 'Aggiungi misurazione';

  @override
  String waterHalfNotReached(String amount) {
    return 'Non hai raggiunto metà del tuo obiettivo d\'acqua oggi. Bevi ancora $amount L.';
  }

  @override
  String waterAlmostDone(String amount) {
    return 'Mancano $amount L per raggiungere l\'obiettivo d\'acqua. Ci sei quasi!';
  }

  @override
  String bmiLow(String bmi) {
    return 'Il tuo IMC è $bmi, un po\' basso. Aumenta proteine e calorie.';
  }

  @override
  String get bodyFactsTitle => 'Il tuo corpo';

  @override
  String get dailyNeedsTitle => 'I tuoi obiettivi giornalieri';

  @override
  String bmiHigh(String bmi) {
    return 'Il tuo IMC è $bmi, un po\' alto. Punta su un\'alimentazione sana.';
  }

  @override
  String get nutritionDefault =>
      'Completa il tuo obiettivo d\'acqua e mantieni una nutrizione equilibrata.';

  @override
  String sleepNoRecord(String hours) {
    return 'Nessun registro di sonno oggi. Punta a $hours ore e registralo.';
  }

  @override
  String sleepInsufficient(String current, String missing) {
    return 'Oggi hai dormito $current ore, ti mancano $missing ore. Vai a letto prima!';
  }

  @override
  String sleepAlmost(String hours) {
    return 'Quasi fatto. Raggiungere $hours ore massimizzerà l\'ormone della crescita.';
  }

  @override
  String get sleepGood => 'Ottimo programma di sonno! Continua così.';

  @override
  String noRoutinesDone(int total) {
    return 'Nessuna routine completata oggi. Inizia con una delle $total!';
  }

  @override
  String routinesPartial(int done, int total, int left) {
    return '$done/$total routine fatte oggi. Ancora $left da fare!';
  }

  @override
  String streakBuilding(int needed) {
    return 'Ottimo lavoro oggi! Ancora $needed giorni per iniziare una serie.';
  }

  @override
  String streakContinue(int days) {
    return 'Serie di $days giorni! Il tuo punteggio sale mentre continui.';
  }

  @override
  String get noMeasurements =>
      'Ancora nessuna misurazione dell\'altezza. Aggiungi la prima per stime accurate.';

  @override
  String fewMeasurements(int count) {
    return 'Aggiungi altre $count misurazioni per calcolare la velocità di crescita.';
  }

  @override
  String goodMeasurements(int count) {
    return 'Hai $count misurazioni. Raggiungere 5 migliorerà molto la precisione.';
  }

  @override
  String get keepMeasuring =>
      'Continua ad aggiungere misurazioni. Ogni nuovo dato migliora le stime.';

  @override
  String get heightPrediction => 'Stima altezza';

  @override
  String get predictedHeightAt21 => 'Altezza stimata a 21 anni';

  @override
  String get predictionMethod =>
      'Calcolato combinando dati genetici (genitori), velocità di crescita, IMC ed età.';

  @override
  String get growthStatus => 'Stato di crescita';

  @override
  String get growthRemaining => 'Ancora davanti a te';

  @override
  String get growthBreakdown => 'Da dove vengono questi centimetri';

  @override
  String get geneticGainLabel => 'Guadagno genetico';

  @override
  String get lifestyleLabel => 'Stile di vita';

  @override
  String get geneticCeilingLabel => 'Massimo';

  @override
  String get reachableTargetHeight => 'La tua altezza obiettivo raggiungibile';

  @override
  String get geneticCeilingProgress => 'Progresso verso il limite genetico';

  @override
  String get completionLabel => 'COMPLETAMENTO';

  @override
  String get growthVelocity => 'VELOCITÀ DI CRESCITA';

  @override
  String get noData => 'NESSUN DATO';

  @override
  String growthRate(String rating) {
    return 'Tasso di crescita: $rating';
  }

  @override
  String get bmi => 'IMC';

  @override
  String get calories => 'Calorie';

  @override
  String get kcalDay => 'kcal/giorno';

  @override
  String get daily => 'giornaliero';

  @override
  String get protein => 'Proteine';

  @override
  String get minimum => 'minimo';

  @override
  String get age => 'Età';

  @override
  String get male => 'Maschio';

  @override
  String get female => 'Femmina';

  @override
  String get yearlyPrediction => 'STIMA ANNUALE';

  @override
  String ageYear(int age) {
    return '$age anni';
  }

  @override
  String get progressTitle => 'Monitoraggio progressi';

  @override
  String get totalGrowth => 'Totale';

  @override
  String get lastDiff => 'Ultima diff.';

  @override
  String get measurementCount => 'Mis.';

  @override
  String get heightChart => 'Grafico altezza';

  @override
  String get chartMinData => 'Servono almeno 2 misurazioni per il grafico';

  @override
  String get chartInstruction =>
      'Aggiungi misurazioni per vedere il grafico dei progressi!';

  @override
  String get addMeasurementButton => 'AGGIUNGI NUOVA MISURAZIONE';

  @override
  String get measurementHistory => 'STORICO MISURAZIONI';

  @override
  String get deleteTitle => 'Elimina misurazione';

  @override
  String get deleteMessage => 'Eliminare questa misurazione?';

  @override
  String get dismiss => 'Annulla';

  @override
  String get delete => 'Elimina';

  @override
  String get newMeasurement => 'Nuova misurazione altezza';

  @override
  String get routines => 'Routine';

  @override
  String streakDays(int days) {
    return '$days giorni';
  }

  @override
  String get progressStatus => 'Stato progressi';

  @override
  String get completedLabel => 'Completato!';

  @override
  String get all => 'Tutto';

  @override
  String get exercise => 'Esercizio';

  @override
  String get posture => 'Postura';

  @override
  String bestStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days giorni',
      one: '$days giorno',
    );
    return 'Migliore: $_temp0';
  }

  @override
  String get editProfile => 'Modifica profilo';

  @override
  String get editProfileSubtitle =>
      'Aggiorna informazioni su altezza, peso ed età';

  @override
  String get name => 'Nome';

  @override
  String birthDate(String date) {
    return 'Nascita: $date';
  }

  @override
  String get heightCm => 'Altezza (cm)';

  @override
  String get weightKg => 'Peso (kg)';

  @override
  String get fatherHeight => 'Altezza del padre (cm)';

  @override
  String get motherHeight => 'Altezza della madre (cm)';

  @override
  String get notifications => 'Notifiche';

  @override
  String get reminderNextLabel => 'Prossimo promemoria';

  @override
  String get reminderManageHint => 'Gestisci i tuoi promemoria';

  @override
  String get reminderOffCta => 'Attiva le notifiche';

  @override
  String get stateOn => 'Attivo';

  @override
  String get stateOff => 'Disattivo';

  @override
  String get reminderMasterTitle => 'Notifiche';

  @override
  String reminderActiveCount(int count) {
    return '$count promemoria attivi';
  }

  @override
  String get reminderBuiltIn => 'Promemoria integrati';

  @override
  String get reminderYourOwn => 'I tuoi promemoria';

  @override
  String get reminderAdd => 'Aggiungi promemoria';

  @override
  String get reminderDays => 'Giorni';

  @override
  String get reminderEveryDay => 'Ogni giorno';

  @override
  String get reminderLabelHint => 'Cosa ti ricordiamo?';

  @override
  String get reminderEmptyHint =>
      'Aggiungi il tuo: allenamento, vitamine, stretching, ciò che ti serve.';

  @override
  String get reminderCustom => 'Promemoria';

  @override
  String get reminderCustomBody => 'È arrivata l\'ora che hai impostato.';

  @override
  String get reminderExercise => 'Esercizio';

  @override
  String get reminderNutrition => 'Alimentazione';

  @override
  String get reminderWater => 'Acqua';

  @override
  String get reminderPosture => 'Postura';

  @override
  String get reminderRoutine => 'Routine giornaliera';

  @override
  String get reminderSleep => 'Sonno';

  @override
  String get reminderMeasurement => 'Misurazione dell\'altezza';

  @override
  String get notificationsOn => 'Promemoria attivi';

  @override
  String get notificationsOff => 'Promemoria disattivati';

  @override
  String get premium => 'Passa a Premium';

  @override
  String get premiumSubtitle => 'Sblocca tutte le funzionalità';

  @override
  String get rateUs => 'Valutaci';

  @override
  String get rateSubtitle => 'Ti piace l\'app? Dacci 5 stelle!';

  @override
  String get share => 'Condividi l\'app';

  @override
  String get shareSubtitle => 'Racconta ai tuoi amici di BeTaller';

  @override
  String get shareText =>
      'Ho scoperto il mio potenziale di crescita con BeTaller! Provalo anche tu: https://apps.apple.com/app/id6761445065';

  @override
  String get feedback => 'Invia feedback';

  @override
  String get feedbackSubtitle => 'Contattaci';

  @override
  String get resetData => 'Azzera tutti i dati';

  @override
  String get resetSubtitle => 'Tutti i dati verranno eliminati';

  @override
  String get resetTitle => 'Azzera i dati';

  @override
  String get resetMessage =>
      'Tutti i dati verranno eliminati e tornerai alla schermata iniziale. Questa azione non può essere annullata!';

  @override
  String get reset => 'Azzera';

  @override
  String get premiumSoon => 'Premium in arrivo!';

  @override
  String get brandingSubtitle => 'Scopri il tuo potenziale di crescita';

  @override
  String get statistics => 'Statistiche';

  @override
  String get profileGroupSupport => 'Supporto';

  @override
  String get profileGroupAccount => 'Account';

  @override
  String get profileGroupApp => 'App';

  @override
  String get profileGroupDanger => 'Zona pericolosa';

  @override
  String profileMemberSince(String date) {
    return 'Dal $date';
  }

  @override
  String get profileYourJourney => 'Il tuo percorso';

  @override
  String get profileTotalGrowth => 'Totale';

  @override
  String get currentStreak => 'Serie attuale';

  @override
  String get bestStreakLabel => 'Miglior serie';

  @override
  String get achievementLabel => 'Traguardo';

  @override
  String get achievements => 'Traguardi';

  @override
  String get achievementUnlockedTitle => '🏆 Obiettivo sbloccato!';

  @override
  String get reminderTapHint =>
      'Tocca un promemoria per cambiarne ora e giorni';

  @override
  String get earned => 'Ottenuto!';

  @override
  String get notEarned => 'Non ancora ottenuto';

  @override
  String get ok => 'OK';

  @override
  String get language => 'Lingua';

  @override
  String get languageSubtitle => 'Cambia lingua dell\'app';

  @override
  String get onboardingTitle => 'BeTaller';

  @override
  String get onboardingSubtitle => 'Scopri il tuo potenziale di crescita';

  @override
  String get onboardingMeetYou => 'Conosciamoci';

  @override
  String get onboardingInfoNeeded =>
      'Informazioni di base necessarie per l\'analisi.';

  @override
  String get gender => 'SESSO';

  @override
  String get birthDateLabel => 'DATA DI NASCITA';

  @override
  String get bodyMeasurements => 'Misure corporee';

  @override
  String get bodyInfo =>
      'La tua altezza e il tuo peso attuali sono necessari per l\'analisi.';

  @override
  String get geneticData => 'Dati genetici';

  @override
  String get geneticInfo =>
      'L\'altezza dei genitori determina il tuo potenziale genetico.';

  @override
  String get pastHeights => 'Altezze passate';

  @override
  String get pastHeightsInfo =>
      'Inserisci le altezze che ricordi a diverse età. Puoi lasciare spazi vuoti.';

  @override
  String get heightHint => 'Inserisci altezza...';

  @override
  String get ageLabel => 'età';

  @override
  String get habits => 'Le tue abitudini';

  @override
  String get habitsInfo =>
      'Il tuo stile di vita influisce direttamente sulle stime.';

  @override
  String get weeklyExercise => 'Esercizio settimanale';

  @override
  String get dailySleep => 'Sonno giornaliero';

  @override
  String get nutritionQuality => 'QUALITÀ NUTRIZIONALE';

  @override
  String get nutritionDesc =>
      'Assunzione di proteine, latticini, verdure e frutta';

  @override
  String get nutritionBad => 'Pessima';

  @override
  String get nutritionPoor => 'Scarsa';

  @override
  String get nutritionMedium => 'Media';

  @override
  String get nutritionGood => 'Buona';

  @override
  String get nutritionGreat => 'Ottima';

  @override
  String get startAnalysis => 'Inizia analisi';

  @override
  String get continueBtn => 'Continua';

  @override
  String get analyzeBtn => 'Analizza';

  @override
  String get analyzing => 'Analizzando';

  @override
  String get analysisComplete => 'Completato!';

  @override
  String get analysisDataReceivedTitle => 'Dati ricevuti';

  @override
  String get analysisDataReceivedSubtitle => 'La tua analisi sta iniziando...';

  @override
  String get yourScore => 'Il tuo punteggio BeTaller';

  @override
  String get letsStart => 'Iniziamo';

  @override
  String get splashJourneySubtitle => 'Il tuo viaggio comincia. 🚀';

  @override
  String get splashPlanSubtitle =>
      'Il tuo piano personalizzato è pronto.\nScopriamo il tuo potenziale di altezza?';

  @override
  String get doneBtn => 'Fatto';

  @override
  String get analysisStep1 => 'Analizzando dati genetici...';

  @override
  String get analysisStep2 => 'Calcolando velocità di crescita...';

  @override
  String get analysisStep3 => 'Elaborando dati di nutrizione e sonno...';

  @override
  String get analysisStep4 => 'Generando stima di altezza...';

  @override
  String get analysisStep5 => 'Calcolando punteggio BeTaller...';

  @override
  String growthPotential(String cm, String unit) {
    return '+$cm $unit di potenziale di crescita';
  }

  @override
  String get heightAt21 => 'a 21 anni';

  @override
  String confidenceLevel(String pct) {
    return '$pct% livello di confidenza';
  }

  @override
  String heightRange(String min, String max, String unit) {
    return 'Intervallo $min - $max $unit';
  }

  @override
  String get currentLabel => 'ATTUALE';

  @override
  String get predictedLabel => 'PREVISTO';

  @override
  String get yearlyPredictions => 'Stime annuali';

  @override
  String get tipMorningMeasure =>
      'Misurati al mattino. La pressione sui dischi ti fa perdere un po\' di altezza durante il giorno, quindi la misurazione più precisa è quella del mattino.';

  @override
  String get tipProteinSpread =>
      'Distribuisci l\'assunzione di proteine tra i pasti. Non mangiare tutto in una volta, includi proteine in ogni pasto.';

  @override
  String get tipGrowthHormone =>
      'L\'ormone della crescita raggiunge il picco durante il sonno. Dormi tra le 22 e le 2!';

  @override
  String get tipVitaminD =>
      '15 minuti di esposizione solare giornaliera aumentano la produzione di vitamina D. La vitamina D è essenziale per l\'assorbimento del calcio.';

  @override
  String get tipBarHanging =>
      'Appendersi alla sbarra allunga spalle e schiena. Prova 3x30 secondi al giorno.';

  @override
  String get tipSwimming =>
      'Il nuoto è il miglior sport per un allenamento completo e per supportare la crescita in altezza.';

  @override
  String get tipStress =>
      'Lo stress sopprime l\'ormone della crescita. Riduci lo stress con meditazione e yoga.';

  @override
  String get routineMorningStretch => 'Stretching mattutino';

  @override
  String get routineMorningStretchDesc =>
      'Fai 10 minuti di stretching appena sveglio. Allunga la colonna vertebrale e i muscoli delle gambe.';

  @override
  String get routineBarHanging => 'Appendersi alla sbarra';

  @override
  String get routineBarHangingDesc =>
      'Appenditi a una sbarra per allungare spalle e schiena. 3 serie da 30 secondi.';

  @override
  String get routineCobraStretch => 'Stretching del cobra';

  @override
  String get routineCobraStretchDesc =>
      'Sdraiati a pancia in giù e solleva il busto. Allunga la colonna. 3 serie da 15 secondi.';

  @override
  String get routineJumping => 'Esercizi di salto';

  @override
  String get routineJumpingDesc =>
      'Salto con la corda o squat jump. Aiuta a rafforzare le ossa. 3 serie da 20 ripetizioni.';

  @override
  String get routineSwimming => 'Nuoto o pallacanestro';

  @override
  String get routineSwimmingDesc =>
      'Pratica uno sport che ti piace per migliorare forma fisica e forza. Almeno 30 minuti.';

  @override
  String get routineYoga => 'Yoga e stretching serale';

  @override
  String get routineYogaDesc =>
      'Routine di yoga e stretching prima di dormire. Rilascia lo stress, rilassa i muscoli.';

  @override
  String get routineProtein => 'Assunzione di proteine';

  @override
  String get routineProteinDesc =>
      'Uova, pollo, pesce, latticini. Almeno 1,5 g/kg di proteine al giorno.';

  @override
  String get routineCalcium => 'Calcio e vitamina D';

  @override
  String get routineCalciumDesc =>
      'Consuma latte, formaggio, yogurt. Prendi il sole 15 min. Essenziale per lo sviluppo osseo.';

  @override
  String get routineWater => 'Obiettivo acqua';

  @override
  String get routineWaterDesc =>
      'Bevi almeno 2-3 litri d\'acqua al giorno. Essenziale per il metabolismo e la crescita.';

  @override
  String get routineAvoidJunk => 'Evita il cibo spazzatura';

  @override
  String get routineAvoidJunkDesc =>
      'Stai lontano da fast food, bevande zuccherate e cibi processati.';

  @override
  String get routineSleep => 'Sonno di qualità (8-10 ore)';

  @override
  String get routineSleepDesc =>
      'L\'ormone della crescita viene rilasciato durante il sonno. La fascia migliore è dalle 22 alle 6.';

  @override
  String get routineNoScreen => 'Pausa schermi prima di dormire';

  @override
  String get routineNoScreenDesc =>
      'Metti via telefono e computer 1 ora prima di dormire. Non bloccare la produzione di melatonina.';

  @override
  String get routinePosture => 'Controllo della postura';

  @override
  String get routinePostureDesc =>
      'Tieni la schiena dritta, spalle indietro. Controlla ogni ora. Buona postura = 2-3 cm di differenza.';

  @override
  String get routineWallStand => 'Esercizio alla parete';

  @override
  String get routineWallStandDesc =>
      'Appoggiati alla parete: talloni, fianchi, spalle e testa a contatto con il muro. Mantieni 5 min.';

  @override
  String get routineSprintIntervals => 'Intervalli di sprint';

  @override
  String get routineSprintIntervalsDesc =>
      'Brevi scatti con camminate di recupero migliorano forma fisica e forza delle gambe.';

  @override
  String get routineHiitWorkout => 'Allenamento HIIT';

  @override
  String get routineHiitWorkoutDesc =>
      'L\'allenamento a intervalli ad alta intensità migliora forma fisica e forza.';

  @override
  String get routineSquats => 'Squat a corpo libero';

  @override
  String get routineSquatsDesc =>
      'Gli squat a corpo libero rafforzano le gambe e i muscoli della postura.';

  @override
  String get routineDeadliftStretch => 'Stretching stile stacco';

  @override
  String get routineDeadliftStretchDesc =>
      'Allungamento stile stacco per femorali flessibili e una schiena più forte.';

  @override
  String get routineOverheadPress => 'Shoulder press';

  @override
  String get routineOverheadPressDesc =>
      'Le spinte sopra la testa rafforzano le spalle e i muscoli della postura.';

  @override
  String get routineSkippingRope => 'Salto con la corda';

  @override
  String get routineSkippingRopeDesc =>
      'Il salto ripetuto con la corda carica le ossa delle gambe e aiuta a rafforzarle.';

  @override
  String get routinePilatesCore => 'Pilates per il core';

  @override
  String get routinePilatesCoreDesc =>
      'Il Pilates per il core aiuta l\'allineamento della colonna e la postura.';

  @override
  String get routineInversionHang => 'Sospensione invertita';

  @override
  String get routineInversionHangDesc =>
      'L\'inversione può rilassare i muscoli della schiena. Ogni variazione di altezza è temporanea.';

  @override
  String get routineZincIntake => 'Alimenti ricchi di zinco';

  @override
  String get routineZincIntakeDesc =>
      'Consuma alimenti ricchi di zinco durante la giornata per la produzione di ormone della crescita.';

  @override
  String get routineVitaminDSunlight => 'Vitamina D e luce solare';

  @override
  String get routineVitaminDSunlightDesc =>
      'Prendi almeno 15 minuti di luce solare diretta per la sintesi di vitamina D e la crescita ossea.';

  @override
  String get routineArginineFoods => 'Alimenti ricchi di arginina';

  @override
  String get routineArginineFoodsDesc =>
      'Mangia alimenti ricchi di arginina per stimolare la secrezione di ormone della crescita.';

  @override
  String get routineDailyCalories => 'Obiettivo calorico giornaliero';

  @override
  String get routineDailyCaloriesDesc =>
      'Raggiungi il tuo obiettivo calorico giornaliero. Mangiare troppo poco rallenta la crescita.';

  @override
  String get routineSleepEnvironment => 'Ottimizza l\'ambiente del sonno';

  @override
  String get routineSleepEnvironmentDesc =>
      'Crea un ambiente di sonno buio e fresco per massimizzare il rilascio di melatonina e ormone della crescita.';

  @override
  String get routinePreSleepRoutine => 'Routine prima di dormire';

  @override
  String get routinePreSleepRoutineDesc =>
      'Una routine costante prima di dormire migliora la qualità del sonno profondo del 23%.';

  @override
  String get routineNeckStretches => 'Stretching del collo';

  @override
  String get routineNeckStretchesDesc =>
      'Lo stretching del collo allevia la compressione e migliora l\'allineamento cervicale.';

  @override
  String get routineShoulderRolls => 'Rotazioni e aperture delle spalle';

  @override
  String get routineShoulderRollsDesc =>
      'Aprire le spalle corregge la postura in avanti e può aggiungere 1-2 cm nell\'aspetto.';

  @override
  String get achieveCommitment => 'Impegno';

  @override
  String get achieveCommitmentDesc =>
      'Inserisci tutti i tuoi dati, esplora completamente l\'app e inizia a usarla';

  @override
  String get achieveFirstDay => 'Primo passo';

  @override
  String get achieveFirstDayDesc => 'Completa il tuo primo giorno';

  @override
  String get achieveThreeStreak => 'Serie di 3 giorni';

  @override
  String get achieveThreeStreakDesc =>
      'Completa le routine per 3 giorni di fila';

  @override
  String get achieveWeekStreak => 'Serie di 7 giorni';

  @override
  String get achieveWeekStreakDesc =>
      'Completa le routine per 7 giorni di fila';

  @override
  String get achieveTwoWeekStreak => 'Serie di 14 giorni';

  @override
  String get achieveTwoWeekStreakDesc => 'Continua per 14 giorni di fila';

  @override
  String get achieveMonthStreak => 'Serie di 30 giorni';

  @override
  String get achieveMonthStreakDesc => 'Completa 30 giorni di fila';

  @override
  String get achieveTwoMonthStreak => 'Serie di 60 giorni';

  @override
  String get achieveTwoMonthStreakDesc => 'Completa 60 giorni di fila';

  @override
  String get achieveHundredStreak => 'Serie di 100 giorni';

  @override
  String get achieveHundredStreakDesc => 'Completa 100 giorni di fila';

  @override
  String get achieveFirstMeasure => 'Prima misurazione';

  @override
  String get achieveFirstMeasureDesc =>
      'Registra la tua prima misurazione di altezza';

  @override
  String get achieveThreeMeasures => 'Buon ritmo';

  @override
  String get achieveThreeMeasuresDesc => 'Registra 3 misurazioni di altezza';

  @override
  String get achieveFiveMeasures => 'Misura regolare';

  @override
  String get achieveFiveMeasuresDesc => 'Registra 5 misurazioni di altezza';

  @override
  String get achieveTenMeasures => 'Cacciatore di dati';

  @override
  String get achieveTenMeasuresDesc => 'Registra 10 misurazioni di altezza';

  @override
  String get achieveFirstCm => 'Primo centimetro';

  @override
  String get achieveFirstCmDesc => 'Registra 1 cm di crescita totale';

  @override
  String get achieveThreeCm => '3 cm di crescita';

  @override
  String get achieveThreeCmDesc => 'Registra 3 cm di crescita totale';

  @override
  String get achieveFiveCm => '5 cm di crescita';

  @override
  String get achieveFiveCmDesc => 'Registra 5 cm di crescita totale';

  @override
  String get achieveTenCm => '10 cm di crescita';

  @override
  String get achieveTenCmDesc => 'Registra 10 cm di crescita totale';

  @override
  String get quote1 => 'Sii migliore di ieri, ogni giorno.';

  @override
  String get quote2 =>
      'La crescita non avviene dall\'oggi al domani, ma ogni notte ti avvicina.';

  @override
  String get quote3 => 'La crescita richiede pazienza, continua così!';

  @override
  String get quote4 =>
      'Il passo che fai oggi costruisce le fondamenta di domani.';

  @override
  String get quote5 => 'La disciplina inizia dove finisce la motivazione.';

  @override
  String get quote6 => 'Il tuo corpo ti ringrazierà, continua così!';

  @override
  String get quote7 => 'Sei tu a stabilire i limiti del tuo potenziale.';

  @override
  String get quote8 => 'Piccoli passi creano grandi cambiamenti.';

  @override
  String get quote9 => 'Il miglior investimento è in te stesso.';

  @override
  String get quote10 => 'Ogni giorno sei più vicino al tuo obiettivo.';

  @override
  String get quote11 => 'Il cambiamento è difficile, ma il rimpianto è peggio.';

  @override
  String get quote12 => 'Il tuo corpo è un tempio, prenditi cura di esso.';

  @override
  String get quote13 => 'Il tuo rivale sei tu ieri. Superati oggi!';

  @override
  String get quote14 => 'BeTaller = pazienza + disciplina + fiducia';

  @override
  String get quote15 => 'Credi in te, il percorso ti formerà.';

  @override
  String get quote16 =>
      'Non dire «non posso» oggi e non te ne pentirai domani.';

  @override
  String get quote17 => 'Mostra progressi ogni giorno, anche solo l\'1%.';

  @override
  String get quote18 => 'Lo specchio mostrerà i tuoi progressi, abbi pazienza.';

  @override
  String get bmiNormal => 'Normale';

  @override
  String get bmiUnderweight => 'Sottopeso';

  @override
  String get bmiOverweight => 'Sovrappeso';

  @override
  String get bmiObese => 'Obeso';

  @override
  String get velocityExcellent => 'Eccellente';

  @override
  String get velocityNormal => 'Normale';

  @override
  String get velocitySlow => 'Lento';

  @override
  String get velocityVeryLow => 'Molto basso';

  @override
  String durationMinutes(String min) {
    return '$min min';
  }

  @override
  String get durationAllDay => 'Tutto il giorno';

  @override
  String get durationNight => 'Notte';

  @override
  String durationHours(String hours) {
    return '$hours ore';
  }

  @override
  String get onboardingStep1 => 'Inserisci le tue informazioni personali';

  @override
  String get onboardingStep2 => 'Condividi le tue altezze passate';

  @override
  String get onboardingStep3 => 'Valuta le tue abitudini';

  @override
  String get onboardingStep4 => 'Scopri la tua stima e il tuo punteggio';

  @override
  String get hoursShort => 'ore';

  @override
  String get selectLanguage => 'Seleziona lingua';

  @override
  String get systemLanguage => 'Lingua di sistema';

  @override
  String get emailSubject => 'Feedback su BeTaller';

  @override
  String get pastHeightsTip =>
      'Puoi lasciare vuote le età che non ricordi. Inserire 1-2 altezze passate è sufficiente.';

  @override
  String get obPastHeightsTitle => 'Altezze passate';

  @override
  String get obPastHeightsSubPart1 =>
      'Le tue altezze passate rendono la stima più precisa.';

  @override
  String get obPastHeightsSubPart2 => ' ';

  @override
  String obHowTallAtAge(String age) {
    return 'Qual era la tua altezza a $age anni?';
  }

  @override
  String get obSkip => 'Salta';

  @override
  String get obNext => 'Avanti';

  @override
  String get obSkipAll => 'Salta tutto';

  @override
  String get currentSuffix => '(attuale)';

  @override
  String personalizedProtein(String amount) {
    return 'Uova, pollo, pesce, latticini. Mangia almeno $amount g di proteine al giorno.';
  }

  @override
  String personalizedWater(String amount) {
    return 'Bevi almeno $amount L di acqua al giorno. Essenziale per metabolismo e crescita.';
  }

  @override
  String personalizedSleep(String hours) {
    return 'L\'ormone della crescita viene rilasciato durante il sonno. Dormi almeno $hours ore. La fascia migliore è dalle 22 alle 6.';
  }

  @override
  String personalizedCalcium(String calories) {
    return 'Consuma latte, formaggio, yogurt. 15 min di sole. Obiettivo calorico: $calories kcal.';
  }

  @override
  String get scoreS =>
      'Eccellente! Stai raggiungendo il massimo del tuo potenziale.';

  @override
  String get scoreA =>
      'Stai andando alla grande! Piccoli miglioramenti possono portarti in cima.';

  @override
  String get scoreB =>
      'Sulla strada giusta. Concentrati un po\' di più su routine e nutrizione.';

  @override
  String get scoreC =>
      'C\'è margine di miglioramento. Le routine regolari faranno la differenza.';

  @override
  String get scoreD => 'Alto potenziale ma devi passare all\'azione.';

  @override
  String get scoreF =>
      'Inizia ora! Un piccolo passo ogni giorno fa una grande differenza.';

  @override
  String get cmPerYear => 'cm/anno';

  @override
  String get howToDoIt => 'Come si fa';

  @override
  String get musclesTargeted => 'Muscoli e ossa coinvolti';

  @override
  String get scientificBasis => 'Base scientifica';

  @override
  String setXofY(String current, String total) {
    return 'Serie $current di $total';
  }

  @override
  String restBeforeSet(String set) {
    return 'Riposo prima della serie $set';
  }

  @override
  String get allSetsComplete => 'Tutte le serie completate!';

  @override
  String get setTimer => 'Timer della serie';

  @override
  String get setTracker => 'Conteggio serie';

  @override
  String get builtInTimer => 'Timer integrato';

  @override
  String get markComplete => 'Segna come completato';

  @override
  String get markIncomplete => 'Segna come incompleto';

  @override
  String get done => 'Fatto';

  @override
  String get doneExclamation => 'Fatto!';

  @override
  String get start => 'Inizia';

  @override
  String get pause => 'Pausa';

  @override
  String get resetTimer => 'Azzera';

  @override
  String get skipRest => 'Salta il riposo';

  @override
  String get restart => 'Ricomincia';

  @override
  String get perSet => 'per serie';

  @override
  String get rest => 'RIPOSO';

  @override
  String get reps => 'rip.';

  @override
  String get difficultyBeginner => 'Principiante';

  @override
  String get difficultyIntermediate => 'Intermedio';

  @override
  String get difficultyAdvanced => 'Avanzato';

  @override
  String get learnTitle => 'Impara';

  @override
  String get learnSubtitle => 'Conoscenze scientifiche per la crescita';

  @override
  String get categoryAll => 'Tutti';

  @override
  String get categoryScience => 'Scienza';

  @override
  String get categoryNutrition => 'Nutrizione';

  @override
  String get categoryExercise => 'Esercizio';

  @override
  String get categorySleep => 'Sonno';

  @override
  String get categoryMyths => 'Miti';

  @override
  String get scientificReferences => 'Riferimenti scientifici';

  @override
  String get relatedRoutines => 'Routine correlate';

  @override
  String get nutritionTitle => 'Nutrizione';

  @override
  String get sectionMealPlan => 'Piano pasti';

  @override
  String get sectionNutrients => 'Nutrienti';

  @override
  String get sectionFoods => 'Alimenti';

  @override
  String get sectionSupplements => 'Integratori';

  @override
  String todaysPlan(String day) {
    return 'Piano di oggi, $day';
  }

  @override
  String get breakfast => 'Colazione';

  @override
  String get lunch => 'Pranzo';

  @override
  String get dinner => 'Cena';

  @override
  String get snacks => 'Spuntini';

  @override
  String get searchFoods => 'Cerca alimenti...';

  @override
  String nFoods(String count) {
    return '$count alimenti';
  }

  @override
  String dailyLabel(String amount) {
    return 'Giornaliero: $amount';
  }

  @override
  String get dailyNeedByAge => 'FABBISOGNO GIORNALIERO PER ETÀ';

  @override
  String agePrefix(String range) {
    return 'Età $range';
  }

  @override
  String get topFoodSources => 'MIGLIORI FONTI ALIMENTARI';

  @override
  String get categoryDairy => 'Latticini';

  @override
  String get categoryMeatFish => 'Carne e pesce';

  @override
  String get categoryVegetables => 'Verdure';

  @override
  String get categoryFruits => 'Frutta';

  @override
  String get categoryGrains => 'Cereali e legumi';

  @override
  String get categoryNutsSeeds => 'Frutta secca e semi';

  @override
  String get weeklyReportTitle => 'Report settimanale';

  @override
  String get weeklyScoreLabel => 'Punteggio settimanale';

  @override
  String get weeklyDailyCompletion => 'Giorno per giorno';

  @override
  String get weeklyHabits => 'Abitudini';

  @override
  String get overview => 'Panoramica';

  @override
  String get routinesLabel => 'Routine';

  @override
  String get streakLabel => 'Serie';

  @override
  String get heightLabel => 'Altezza';

  @override
  String get weightLabel => 'Peso';

  @override
  String get dadLabel => 'Papà';

  @override
  String get motherLabel => 'Mamma';

  @override
  String get metricShort => 'Metrico';

  @override
  String get imperialShort => 'Imperiale';

  @override
  String get dailyScores => 'Punteggi giornalieri';

  @override
  String get waterToday2 => 'Acqua oggi';

  @override
  String get sleepToday => 'Sonno oggi';

  @override
  String get routineCompletion => 'Completamento routine';

  @override
  String get xpAndLevel => 'XP e livello';

  @override
  String xpToNextLevel(String xp) {
    return '$xp XP al prossimo livello';
  }

  @override
  String get activeChallenges => 'Sfide attive';

  @override
  String nOfMCompleted(String n, String m) {
    return '$n/$m completati';
  }

  @override
  String get shareYourProgress => 'Condividi i tuoi progressi';

  @override
  String get shareComingSoon => 'Funzione di condivisione in arrivo!';

  @override
  String get premiumTest => 'Premium (test)';

  @override
  String get premiumActive => 'Attivo';

  @override
  String get premiumFree => 'Gratis';

  @override
  String get weeklyReportMenu => 'Report settimanale';

  @override
  String get weeklyReportMenuSubtitle => 'Il tuo riepilogo di progressi';

  @override
  String get unlockGrowthPotential =>
      'Sblocca tutto il tuo potenziale di crescita';

  @override
  String get featureGrowthAnalysis => 'Analisi di crescita e punteggio';

  @override
  String get featureHeightPrediction => 'Stima dell\'altezza';

  @override
  String get featureAllRoutines => 'Tutte le 14 routine giornaliere';

  @override
  String get featureWaterSleep => 'Monitoraggio acqua e sonno';

  @override
  String get featureProgress => 'Progressi e misurazioni';

  @override
  String get featureAchievements => 'Traguardi e serie';

  @override
  String get planMonthly => 'Mensile';

  @override
  String get planYearly => 'Annuale';

  @override
  String get bestValue => 'MIGLIOR OFFERTA';

  @override
  String get premiumLabel => 'Premium';

  @override
  String lvl(String level) {
    return 'LIV $level';
  }

  @override
  String get levelBeginner => 'Principiante';

  @override
  String get levelStarter => 'Novizio';

  @override
  String get levelCommitted => 'Impegnato';

  @override
  String get levelDedicated => 'Dedicato';

  @override
  String get levelConsistent => 'Costante';

  @override
  String get levelFocused => 'Concentrato';

  @override
  String get levelDetermined => 'Determinato';

  @override
  String get levelDisciplined => 'Disciplinato';

  @override
  String get levelStrong => 'Forte';

  @override
  String get levelAdvanced => 'Avanzato';

  @override
  String get levelExpert => 'Esperto';

  @override
  String get levelMaster => 'Maestro';

  @override
  String get levelElite => 'Elite';

  @override
  String get levelChampion => 'Campione';

  @override
  String get levelLegend => 'Leggenda';

  @override
  String get levelTitan => 'Titano';

  @override
  String get levelMythic => 'Mitico';

  @override
  String get levelImmortal => 'Immortale';

  @override
  String get levelTranscendent => 'Trascendente';

  @override
  String get levelUltimate => 'Supremo';

  @override
  String get challengeCompleteAllRoutines => 'Completare tutte le routine';

  @override
  String get challengeCompleteAllRoutinesDesc => 'Termina ogni routine oggi';

  @override
  String get challengeHydrationHero => 'Eroe dell\'idratazione';

  @override
  String get challengeHydrationHeroDesc =>
      'Raggiungi l\'obiettivo d\'acqua giornaliero';

  @override
  String get challengeEarlySleeper => 'A letto presto';

  @override
  String get challengeEarlySleeperDesc => 'Registra 8+ ore di sonno';

  @override
  String get challengeExerciseTrio => 'Trio di esercizi';

  @override
  String get challengeExerciseTrioDesc => 'Completa 3 routine di esercizio';

  @override
  String get challengeMorningStretch => 'Stretching mattutino';

  @override
  String get challengeMorningStretchDesc => 'Fai stretching prima delle 9';

  @override
  String get challenge7DayWarrior => 'Guerriero dei 7 giorni';

  @override
  String get challenge7DayWarriorDesc =>
      'Completa tutte le routine per 7 giorni consecutivi';

  @override
  String get challengeGrowthTracker => 'Crescita sotto controllo';

  @override
  String get challengeGrowthTrackerDesc =>
      'Registra una misurazione di altezza questa settimana';

  @override
  String get challengeHydrationWeek => 'Settimana idratazione';

  @override
  String get challengeHydrationWeekDesc =>
      'Raggiungi l\'obiettivo d\'acqua 5 giorni questa settimana';

  @override
  String get challengeFitnessChampion => 'Campione fitness';

  @override
  String get challengeFitnessChampionDesc =>
      'Completa 15 routine di esercizio questa settimana';

  @override
  String get challengeSleepMaster => 'Maestro del sonno';

  @override
  String get challengeSleepMasterDesc =>
      'Registra 8+ ore di sonno per 5 giorni';

  @override
  String get performanceDashboard => 'PANNELLO PRESTAZIONI';

  @override
  String get tierA => 'LIVELLO A';

  @override
  String get tierB => 'LIVELLO B';

  @override
  String get tierC => 'LIVELLO C';

  @override
  String get tierD => 'LIVELLO D';

  @override
  String get tierE => 'LIVELLO E';

  @override
  String get maxTierReached => 'LIVELLO MASSIMO RAGGIUNTO';

  @override
  String nextTierHint(String tier, String pts) {
    return 'Prossimo: $tier · +$pts punti necessari';
  }

  @override
  String get premiumBadge => 'Premium';

  @override
  String get manageRoutines => 'Gestisci routine';

  @override
  String get manageRoutinesSubtitle =>
      'Mostra o nascondi routine dalla tua lista quotidiana';

  @override
  String nVisibleOfTotal(String visible, String total) {
    return '$visible su $total attive';
  }

  @override
  String get showAll => 'Mostra tutto';

  @override
  String get hideAll => 'Nascondi tutto';

  @override
  String get heightAnalysis => 'Analisi dell\'altezza';

  @override
  String get heightVsPopulation =>
      'La tua posizione sulla curva di crescita CDC';

  @override
  String get globalAveragesTable => 'Altezza media per età (CDC)';

  @override
  String get standingTall => 'Altezza notevole';

  @override
  String get standingAboveAverage => 'Sopra la media';

  @override
  String get standingBelowAverage => 'Sotto la media';

  @override
  String get standingShort => 'Sotto la tua età';

  @override
  String get yourHeightStanding => 'LA TUA POSIZIONE IN ALTEZZA';

  @override
  String get bellCurveCaption => 'Come è distribuita l\'altezza alla tua età';

  @override
  String get bellShorterThanYou => 'più bassi di te';

  @override
  String get yourHeight => 'Tu';

  @override
  String peerAvg(int age) {
    return 'Media età $age';
  }

  @override
  String get aboveAvg => 'Sopra media';

  @override
  String get belowAvg => 'Sotto media';

  @override
  String get whoDataSource => 'Curve di crescita CDC (USA)';

  @override
  String get percentileShort5 => 'P5';

  @override
  String get percentileShort50 => 'P50';

  @override
  String get percentileShort95 => 'P95';

  @override
  String get youLabel => 'Tu';

  @override
  String get avgHeightLabel => 'MED';

  @override
  String get percentileLabel => 'PCT';

  @override
  String get diffLabel => 'DIFF';

  @override
  String get whoSourceNote =>
      'Fonte: curve di crescita CDC 2000 degli Stati Uniti (statura per età, da 2 a 20 anni). I percentili ti confrontano con la popolazione statunitense e possono variare per paese.';

  @override
  String get quickPhotos => 'Foto';

  @override
  String get quickPosture => 'Postura';

  @override
  String get quickWellness => 'Benessere';

  @override
  String get quickRecipes => 'Ricette';

  @override
  String get wellnessTitle => 'Registro benessere';

  @override
  String get wellnessHeader => 'BENESSERE';

  @override
  String get wellnessSubtitle =>
      'Monitora i fattori che influenzano la tua crescita';

  @override
  String get caffeineToday => 'Caffeina di oggi';

  @override
  String get withinLimits => 'Entro i limiti sani';

  @override
  String get approachingLimit => 'Vicino al limite';

  @override
  String get overLimit => 'Oltre il limite, influisce sull\'HGH';

  @override
  String get resetToday => 'Azzera oggi';

  @override
  String get stressToday => 'Stress oggi';

  @override
  String get stressVeryCalmLabel => 'Molto calmo, ottimo per la crescita';

  @override
  String get stressCalmLabel => 'Calmo';

  @override
  String get stressNeutralLabel => 'Neutro';

  @override
  String get stressStressedLabel => 'Stressato';

  @override
  String get stressVeryStressedLabel =>
      'Molto stressato, il cortisolo blocca l\'HGH';

  @override
  String get stressTapToLog => 'Tocca per registrare come ti senti';

  @override
  String get todaysJournal => 'Diario di oggi';

  @override
  String get journalNoNote => '(nessuna nota)';

  @override
  String get journalEdit => 'Modifica';

  @override
  String get journalHowWasToday => 'Com\'è andata oggi?';

  @override
  String get journalSaved => 'Diario salvato · +5 XP';

  @override
  String get journalSaveEntry => 'Salva';

  @override
  String get weeklyInsight => 'Analisi settimanale';

  @override
  String get weeklyInsightCaffeine => 'CAFFEINA';

  @override
  String get weeklyInsightStress => 'STRESS';

  @override
  String get weeklyInsightMood => 'UMORE';

  @override
  String get wellnessInfoTitle => 'Perché il benessere conta';

  @override
  String get wellnessInfoBody =>
      'La caffeina interferisce col sonno profondo, quando viene rilasciata la maggior parte dell\'ormone della crescita (HGH). Lo stress cronico aumenta il cortisolo, che sopprime direttamente l\'HGH. Tenere un diario aiuta a mantenere abitudini che supportano la crescita.';

  @override
  String get wellnessInfoGotIt => 'Capito';

  @override
  String get insightCaffeineHigh =>
      'La caffeina è alta questa settimana. Riducila per dormire meglio e aiutare l\'HGH.';

  @override
  String get insightStressHigh =>
      'Il tuo stress è alto questa settimana. Prova qualche esercizio di respirazione: il cortisolo blocca la crescita.';

  @override
  String get insightMoodLow =>
      'L\'umore è stato basso ultimamente. Luce solare, sonno ed esercizio leggero aiutano.';

  @override
  String get insightGreat =>
      'Ottimo equilibrio questa settimana. Il tuo benessere supporta una crescita ottimale.';

  @override
  String get insightDefault =>
      'Il tuo benessere è sulla buona strada. Continua a registrare per analisi più approfondite.';

  @override
  String get insightNeedMoreData =>
      'Registra per qualche giorno in più per vedere le analisi.';

  @override
  String get progressPhotosTitle => 'Foto dei progressi';

  @override
  String get progressPhotosHeader => 'FOTO DEI PROGRESSI';

  @override
  String get progressPhotosSubtitle => 'Segui il tuo percorso visivo';

  @override
  String get addProgressPhoto => 'Aggiungi foto';

  @override
  String get captureJourney => 'Cattura il tuo percorso visivo';

  @override
  String get takePhoto => 'Scatta foto';

  @override
  String get chooseFromLibrary => 'Scegli dalla galleria';

  @override
  String get deletePhotoTitle => 'Eliminare la foto?';

  @override
  String get deletePhotoBody =>
      'Questa foto sarà rimossa dalla tua timeline di progresso.';

  @override
  String get timelineTab => 'Cronologia';

  @override
  String photoLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'foto',
      one: 'foto',
    );
    return '$_temp0';
  }

  @override
  String photoGainInDays(String cm, int days, String unit) {
    return '$cm $unit in $days giorni';
  }

  @override
  String dayLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'giorni',
      one: 'giorno',
    );
    return '$_temp0';
  }

  @override
  String cmGained(String unit) {
    return '$unit guadagnati';
  }

  @override
  String get firstPhotoMessage =>
      'Scatta la tua prima foto per iniziare a seguire il tuo progresso visivo.';

  @override
  String get takeFirstPhoto => 'Prima foto';

  @override
  String get beforeAfter => 'PRIMA / DOPO';

  @override
  String get beforeLabel => 'PRIMA';

  @override
  String get afterLabel => 'DOPO';

  @override
  String get yourHeightDialog => 'La tua altezza';

  @override
  String get heightDialogMessage =>
      'Inserisci la tua altezza attuale per questa foto';

  @override
  String get postureAnalysisTitle => 'Analisi della postura';

  @override
  String get postureCoachHeader => 'COACH POSTURA';

  @override
  String get postureCoachSubtitle => 'Controllo con la foto di profilo';

  @override
  String get latestScore => 'ULTIMO PUNTEGGIO';

  @override
  String get latestAnalysis => 'ULTIMA ANALISI';

  @override
  String get headPosition => 'Posizione della testa';

  @override
  String get progressLabel => 'PROGRESSO';

  @override
  String get choosePhotoSource => 'Scegli fonte foto';

  @override
  String get sideProfileHint =>
      'Profilo laterale, corpo intero nell\'inquadratura';

  @override
  String get howToTakePhoto => 'COME SCATTARE LA FOTO';

  @override
  String get takePosturePhoto => 'Foto postura';

  @override
  String get postureExcellent => 'Eccellente';

  @override
  String get postureGood => 'Buono';

  @override
  String get postureNeedsWork => 'Da migliorare';

  @override
  String get posturePoor => 'Scarso';

  @override
  String get recommendedExercises => 'ESERCIZI RACCOMANDATI';

  @override
  String get postureWallStand => 'Postura al muro';

  @override
  String get postureWallStandDesc =>
      'Stai con la schiena contro il muro per 2 minuti al giorno.';

  @override
  String get postureChestOpener => 'Apertura toracica';

  @override
  String get postureChestOpenerDesc =>
      'Apre i pettorali tesi che tirano le spalle in avanti.';

  @override
  String get postureChinTucks => 'Retrazione del mento';

  @override
  String get postureChinTucksDesc =>
      'Corregge la testa in avanti, 3×10 ripetizioni.';

  @override
  String get postureDeadbug => 'Deadbug';

  @override
  String get postureDeadbugDesc =>
      'Rafforza il core profondo per il controllo della lordosi.';

  @override
  String get recipesTitle => 'Ricette';

  @override
  String get recipesHeader => 'RICETTE';

  @override
  String get recipesSubtitle => 'Alimenta la tua crescita';

  @override
  String get recipesCategoryAll => 'Tutte';

  @override
  String get recipesCategoryBreakfast => 'Colazione';

  @override
  String get recipesCategoryLunch => 'Pranzo';

  @override
  String get recipesCategoryDinner => 'Cena';

  @override
  String get recipesCategorySnack => 'Spuntino';

  @override
  String get recipesGoalAll => 'Tutti';

  @override
  String get recipeDiffEasy => 'Facile';

  @override
  String get recipeDiffMedium => 'Media';

  @override
  String get recipeDiffHard => 'Difficile';

  @override
  String get recipesFilterType => 'TIPO';

  @override
  String get recipesFilterNutrient => 'RICCO DI';

  @override
  String get recipesGoalVitaminD => 'Vitamina D';

  @override
  String get recipesGoalZinc => 'Zinco';

  @override
  String get recipesGoalMagnesium => 'Magnesio';

  @override
  String recipesCountLabel(int count) {
    return '$count ricette';
  }

  @override
  String get recipeIngredients => 'Ingredienti';

  @override
  String get recipeSteps => 'Preparazione';

  @override
  String get recipesGoalProtein => 'Alto in proteine';

  @override
  String get recipesGoalCalcium => 'Calcio';

  @override
  String get recipesGoalOmega3 => 'Omega-3';

  @override
  String get recipesGoalIron => 'Ferro';

  @override
  String get recipesNoMatch => 'Nessuna ricetta corrisponde a questi filtri';

  @override
  String get recipesIngredients => 'Ingredienti';

  @override
  String get recipesInstructions => 'Istruzioni';

  @override
  String get recipesClose => 'CHIUDI';

  @override
  String get recipesAboutTitle => 'Info sulle ricette';

  @override
  String get recipesAboutBody =>
      'Ricette selezionate per alimentare la tua crescita. Filtra per tipo di pasto o obiettivo nutrizionale per trovare la scelta perfetta.';

  @override
  String get animHintSpinalDecomp => 'Allungamento spalle e schiena';

  @override
  String get animHintGravityReversal => 'Rilassamento della schiena';

  @override
  String get animHintImpactBones => 'Impatto che rafforza le ossa';

  @override
  String get animHintHighImpact => 'Alto impatto per le ossa';

  @override
  String get animHintMetabolicBurst => 'Allenamento metabolico intenso';

  @override
  String get animHintFullBodyStretch => 'Stretching completo del risveglio';

  @override
  String get animHintSpinalExtension => 'Estensione della colonna';

  @override
  String get animHintCervicalDecomp => 'Rilassamento del collo';

  @override
  String get animHintShoulderMobility => 'Mobilità delle spalle';

  @override
  String get animHintFullBodyMotion => 'Movimento corporeo completo';

  @override
  String get animHintPosteriorChain => 'Stretching della catena posteriore';

  @override
  String get animHintMuscleGrowth => 'Carburante per la crescita muscolare';

  @override
  String get animHintBoneDensity => 'Supporto alla densità ossea';

  @override
  String get animHintSpinalDisc => 'Idratazione dei dischi';

  @override
  String get animHintCleanNutrition => 'Alimentazione sana';

  @override
  String get animHintIgf1 => 'Ottimizzazione dell\'IGF-1';

  @override
  String get animHintHghAmino => 'Amminoacido precursore dell\'HGH';

  @override
  String get animHintCalciumAbsorption => 'Assorbimento del calcio';

  @override
  String get animHintSpinalAlignment => 'Allineamento della colonna';

  @override
  String get animHintPostureCorrection => 'Correzione della postura';

  @override
  String get animHintMindBody => 'Equilibrio mente-corpo';

  @override
  String get animHintCoreStability => 'Stabilità del core';

  @override
  String get animHintLegPower => 'Forza delle gambe';

  @override
  String get animHintVerticalPower => 'Potenza verticale';

  @override
  String get animHintHghSurge => 'Allenamento ad alta intensità';

  @override
  String get animHintPeakHgh => 'Picco di rilascio dell\'HGH';

  @override
  String get animHintMelatonin => 'Ottimizzazione della melatonina';

  @override
  String get animHintDeepSleep => 'Preparare un sonno profondo';

  @override
  String get animHintSleepOpt => 'Ottimizzazione del sonno';

  @override
  String get animHintExercise => 'Esercizio';

  @override
  String get formMorningStretch =>
      'Inizia con rotazioni del collo, poi allunga tutto il corpo. Tieni ogni posizione 20-30 secondi, senza molleggiare.';

  @override
  String get formBarHanging =>
      'Afferra la sbarra alla larghezza delle spalle, rilassa il corpo e senti l\'allungamento in spalle e schiena. Evita di dondolare.';

  @override
  String get formCobraStretch =>
      'Sdraiati a pancia in giù, mani sotto le spalle. Solleva lentamente il busto tenendo i fianchi a terra. Guarda in alto.';

  @override
  String get formJumping =>
      'Fai squat jump o salta la corda. Atterra morbido sull\'avampiede. Riposa 30 secondi tra le serie.';

  @override
  String get formSwimmingBasketball =>
      'Scegli il nuoto (stile libero o dorso) o il basket. Punta su salti, braccia allungate e movimenti ampi.';

  @override
  String get formEveningYoga =>
      'Fai posizioni dolci: gatto-mucca, bambino, cane a testa in giù, piegamento in avanti. Respira a fondo e tieni ognuna 30-60 secondi.';

  @override
  String get formSprintIntervals =>
      'Riscaldati 5 minuti, poi scatta al massimo per 30 secondi. Cammina o corri piano per 90 secondi. Ripeti.';

  @override
  String get formHiitWorkout =>
      'Fai burpee, mountain climber e squat jump alla massima intensità per 45 secondi, poi riposa 15 secondi.';

  @override
  String get formSquats =>
      'Piedi alla larghezza delle spalle. Scendi finché le cosce sono parallele al pavimento. Schiena dritta, ginocchia dietro le punte dei piedi.';

  @override
  String get formDeadliftStretch =>
      'Piedi alla larghezza dei fianchi, piegati dai fianchi con la schiena piatta. Vai verso le punte dei piedi e senti allungare femorali e schiena.';

  @override
  String get formOverheadPress =>
      'In piedi, schiena dritta, spingi le braccia sopra la testa fino a distenderle. Usa pesi leggeri o nessun peso. Addome contratto, senza inarcare la schiena.';

  @override
  String get formSkippingRope =>
      'Salta a piedi uniti e atterra morbido sull\'avampiede. Fai salti bassi e regolari. Riposa tra le serie.';

  @override
  String get formPilatesCore =>
      'Fai plank, dead bug, bird dog, ponte e sollevamenti delle gambe. Concentrati su movimenti controllati e respirazione.';

  @override
  String get formInversionHang =>
      'Usa una panca a inversione o gli stivali gravitazionali. Parti con poca inclinazione e aumenta un po\' alla volta. Tieni tempi brevi.';

  @override
  String get formProtein =>
      'Distribuisci le proteine su 3-4 pasti. Mangia uova, pollo, pesce, latticini e legumi.';

  @override
  String get formCalciumVitaminD =>
      'Assumi 3 porzioni di latticini al giorno e prendi 15 minuti di sole perché il corpo produca vitamina D.';

  @override
  String get formWater =>
      'Bevi acqua con regolarità durante tutta la giornata. Porta con te una borraccia e imposta promemoria ogni ora.';

  @override
  String get formAvoidJunk =>
      'Sostituisci il fast food con cibi semplici e poco lavorati. Cambia le bibite zuccherate con l\'acqua. Leggi le etichette ed evita gli ingredienti trasformati.';

  @override
  String get formZincIntake =>
      'Inserisci carne rossa, semi di zucca, ceci, anacardi e ostriche nella tua dieta. Punta a 8-11 mg al giorno.';

  @override
  String get formVitaminDSunlight =>
      'Esponi braccia e viso al sole diretto per 15 minuti, meglio prima di mezzogiorno. Per così poco tempo non serve la crema solare.';

  @override
  String get formArginineFoods =>
      'Inserisci frutta secca, semi, tacchino, pollo, soia e latticini nei tuoi pasti. Meglio prima di dormire.';

  @override
  String get formDailyCalories =>
      'Distribuisci le calorie su 3-5 pasti e non saltare la colazione. Preferisci cibi integrali alle calorie vuote.';

  @override
  String get formQualitySleep =>
      'Vai a letto entro le 22. Tieni la stanza buia e fresca. Niente caffeina dopo le 14.';

  @override
  String get formNoScreen =>
      'Metti una sveglia 1 ora prima di dormire. Metti via tutti gli schermi. Leggi un libro o fai un po\' di stretching leggero.';

  @override
  String get formSleepEnvironment =>
      'Usa tende oscuranti, tieni la stanza a 18-20 °C ed elimina ogni fonte di luce. Dormi su un materasso e un cuscino comodi.';

  @override
  String get formPreSleepRoutine =>
      'Inizia 30 minuti prima di dormire: abbassa le luci, leggi un libro, fai esercizi di respirazione, evita ciò che ti attiva.';

  @override
  String get formPostureCheck =>
      'Stai in piedi con le spalle indietro e basse. Attiva leggermente l\'addome. Immagina un filo che ti tira su dalla cima della testa.';

  @override
  String get formWallStand =>
      'Talloni, glutei, scapole e testa a contatto con il muro. Resta così 5 minuti. Respira normalmente.';

  @override
  String get formNeckStretches =>
      'Inclina lentamente la testa da ogni lato, in avanti e indietro. Tieni ogni direzione 30 secondi. Non forzare.';

  @override
  String get formShoulderRolls =>
      'Ruota le spalle 15 volte in avanti, poi 15 volte indietro. Continua con aperture del petto da 20 secondi.';

  @override
  String get sciMorningStretch =>
      'Lo stretching mattutino allevia la rigidità notturna e mette in moto i muscoli';

  @override
  String get sciBarHanging =>
      'Appendersi allunga spalle e schiena e allena la presa. Ogni variazione di altezza è temporanea';

  @override
  String get sciCobraStretch =>
      'La posizione del cobra apre il petto e allevia la rigidità dovuta allo stare seduti a lungo';

  @override
  String get sciJumping =>
      'I salti ad alto impatto caricano le ossa e aiutano a rafforzarle durante l\'adolescenza';

  @override
  String get sciSwimmingBasketball =>
      'Nuoto e basket migliorano forma fisica, coordinazione e forza, e i salti del basket aiutano a rafforzare le ossa';

  @override
  String get sciEveningYoga =>
      'Lo yoga serale aiuta a staccare e rilassa i muscoli prima di dormire';

  @override
  String get sciSprintIntervals =>
      'Brevi scatti con camminate di recupero migliorano forma fisica e forza delle gambe';

  @override
  String get sciHiitWorkout =>
      'L\'allenamento a intervalli ad alta intensità migliora forma fisica e forza';

  @override
  String get sciSquats =>
      'Gli squat a corpo libero rafforzano le gambe e i muscoli della postura';

  @override
  String get sciDeadliftStretch =>
      'Allungamento stile stacco per femorali flessibili e una schiena più forte';

  @override
  String get sciOverheadPress =>
      'Le spinte sopra la testa rafforzano le spalle e i muscoli della postura';

  @override
  String get sciSkippingRope =>
      'Il salto ripetuto con la corda carica le ossa delle gambe e aiuta a rafforzarle';

  @override
  String get sciPilatesCore =>
      'Un core forte sostiene l\'allineamento della colonna e la tua postura';

  @override
  String get sciInversionHang =>
      'L\'inversione può rilassare i muscoli della schiena. Ogni variazione di altezza è temporanea';

  @override
  String get sciProtein =>
      'Le proteine forniscono gli aminoacidi che servono a ossa e muscoli per crescere, soprattutto durante gli scatti di crescita';

  @override
  String get sciCalciumVitaminD =>
      'Calcio e vitamina D sono la base della densità ossea e della crescita delle ossa in lunghezza';

  @override
  String get sciWater =>
      'Idratarti bene porta i nutrienti alle cartilagini di accrescimento e mantiene sana la cartilagine delle articolazioni';

  @override
  String get sciAvoidJunk =>
      'I cibi trasformati e lo zucchero causano infiammazione e picchi di insulina che frenano la secrezione dell\'ormone della crescita';

  @override
  String get sciZincIntake =>
      'Lo zinco è essenziale per produrre l\'ormone della crescita';

  @override
  String get sciVitaminDSunlight =>
      'La vitamina D è fondamentale per assorbire il calcio e far crescere le ossa';

  @override
  String get sciArginineFoods =>
      'La L-arginina stimola la secrezione dell\'ormone della crescita';

  @override
  String get sciDailyCalories =>
      'Un deficit calorico prolungato abbassa l\'IGF-1 e indebolisce i picchi dell\'ormone della crescita, rallentando direttamente la crescita lineare durante l\'adolescenza';

  @override
  String get sciQualitySleep =>
      'Il 70-80% dell\'ormone della crescita della giornata viene rilasciato nel sonno profondo, soprattutto tra le 22 e le 2';

  @override
  String get sciNoScreen =>
      'La luce blu degli schermi frena la melatonina, ritarda l\'addormentamento e peggiora il sonno profondo';

  @override
  String get sciSleepEnvironment =>
      'Una stanza buia e fresca favorisce melatonina e ormone della crescita';

  @override
  String get sciPreSleepRoutine =>
      'Una routine costante prima di dormire migliora la qualità del sonno profondo del 23%';

  @override
  String get sciPostureCheck =>
      'Una postura corretta può farti sembrare subito 2-3 cm più alto e protegge la colonna dalla compressione';

  @override
  String get sciWallStand =>
      'Stare contro il muro allena la memoria muscolare della tua postura, per tenere la colonna allineata tutto il giorno';

  @override
  String get sciNeckStretches =>
      'Lo stretching del collo allevia la compressione e migliora l\'allineamento cervicale';

  @override
  String get sciShoulderRolls =>
      'Aprire le spalle corregge la postura curva in avanti e può farti sembrare 1-2 cm più alto';

  @override
  String get muscleSpine => 'Colonna';

  @override
  String get muscleLegs => 'Gambe';

  @override
  String get muscleBack => 'Schiena';

  @override
  String get muscleShoulders => 'Spalle';

  @override
  String get muscleArms => 'Braccia';

  @override
  String get muscleCore => 'Addominali';

  @override
  String get muscleChest => 'Petto';

  @override
  String get muscleCalves => 'Polpacci';

  @override
  String get muscleFullBody => 'Corpo intero';

  @override
  String get muscleHips => 'Fianchi';

  @override
  String get muscleBones => 'Ossa';

  @override
  String get muscleMuscles => 'Muscoli';

  @override
  String get muscleNeck => 'Collo';

  @override
  String get muscleUpperSpine => 'Colonna sup.';

  @override
  String get muscleUpperBack => 'Schiena alta';

  @override
  String get createRoutine => 'Crea routine';

  @override
  String get createRoutineTitle => 'Crea routine personalizzata';

  @override
  String get createRoutineSubtitle => 'Crea la tua routine quotidiana';

  @override
  String get routineIcon => 'Icona';

  @override
  String get routineTitleField => 'Titolo';

  @override
  String get routineDescField => 'Descrizione';

  @override
  String get routineDescHint => 'Breve riepilogo della routine';

  @override
  String get routineCategoryField => 'Categoria';

  @override
  String get routineDifficultyField => 'Difficoltà';

  @override
  String get routineDurationField => 'Durata';

  @override
  String get routineSetsRepsField => 'Serie x ripetizioni';

  @override
  String get routineFormField => 'Istruzioni';

  @override
  String get routineFormHint => 'Facoltativo: come eseguire questa routine';

  @override
  String get diffBeginner => 'Principiante';

  @override
  String get diffIntermediate => 'Intermedio';

  @override
  String get diffAdvanced => 'Avanzato';

  @override
  String get catExercise => 'Esercizio';

  @override
  String get catNutrition => 'Nutrizione';

  @override
  String get catSleep => 'Sonno';

  @override
  String get catPosture => 'Postura';

  @override
  String get postureTip1 =>
      'Mettiti di lato (di profilo) rispetto alla fotocamera.';

  @override
  String get postureTip2 => 'Resta a circa 2 metri dall\'obiettivo.';

  @override
  String get postureTip3 => 'Braccia rilassate, sguardo dritto davanti a te.';

  @override
  String get postureTip4 =>
      'Indossa vestiti aderenti per un punteggio preciso.';

  @override
  String get postureTip5 => 'Scegli una buona luce e uno sfondo semplice.';

  @override
  String get kyphosisLabel => 'Cifosi (schiena alta)';

  @override
  String get lordosisLabel => 'Lordosi (schiena bassa)';

  @override
  String get analyzingPosture => 'ANALISI DELLA POSTURA';

  @override
  String get privacyPolicy => 'Informativa sulla privacy';

  @override
  String get termsOfService => 'Termini di servizio';

  @override
  String version(String ver) {
    return 'Versione $ver';
  }

  @override
  String get rateApp => 'Valuta BeTaller';

  @override
  String get rateAppSubtitle => 'La tua recensione ci aiuta a crescere!';

  @override
  String get unitSystem => 'Sistema di misura';

  @override
  String get unitMetric => 'Metrico (cm, kg)';

  @override
  String get unitImperial => 'Imperiale (ft-in, lbs)';

  @override
  String get healthDisclaimer => 'Avvertenza sulla salute';

  @override
  String get healthDisclaimerBody =>
      'BeTaller offre indicazioni generali su benessere e forma fisica. I risultati variano in base a età, genetica e fattori personali. Questa app non fornisce consigli medici. Gli esercizi puntano su miglioramento della postura, salute della colonna e supporto all\'ormone della crescita con abitudini naturali. Consulta un professionista sanitario prima di iniziare un nuovo programma di esercizio o alimentazione. Dopo la chiusura delle cartilagini di accrescimento (di solito tra 18 e 25 anni), i cambiamenti di altezza derivano soprattutto da una postura migliore.';

  @override
  String routineProteinAmountDesc(int grams) {
    return 'Assumi oggi almeno $grams g di proteine, in base al tuo peso.';
  }

  @override
  String routineWaterAmountDesc(String liters) {
    return 'Bevi oggi almeno $liters L di acqua, in base al tuo peso.';
  }

  @override
  String routineCalorieAmountDesc(int kcal) {
    return 'Punta oggi a circa $kcal kcal per sostenere la crescita.';
  }

  @override
  String routineVitaminDAmountDesc(int iu) {
    return 'Assumi oggi $iu UI di vitamina D, con sole, cibo o un integratore.';
  }

  @override
  String routineZincAmountDesc(int mg) {
    return 'Assumi oggi $mg mg di zinco per sostenere la produzione dell\'ormone della crescita.';
  }

  @override
  String get nutritionSupplementsTitle => 'INTEGRATORI';

  @override
  String get nutritionSupplementsDisclaimer =>
      'Un supporto facoltativo, non un sostituto del cibo. Parla con un medico prima di iniziare qualsiasi integratore, soprattutto se sei minorenne.';

  @override
  String get supplementVitaminDName => 'Vitamina D3';

  @override
  String get supplementVitaminDDose => '3.000 UI';

  @override
  String get supplementVitaminDBenefit =>
      'Migliora l\'assorbimento del calcio per la densità ossea e la salute delle cartilagini di accrescimento';

  @override
  String get supplementZincName => 'Zinco';

  @override
  String get supplementZincDose => '8-11 mg';

  @override
  String get supplementZincBenefit =>
      'Un minerale chiave per la produzione dell\'ormone della crescita';

  @override
  String get supplementMagnesiumName => 'Magnesio';

  @override
  String get supplementMagnesiumDose => '300-400 mg';

  @override
  String get supplementMagnesiumBenefit =>
      'Favorisce la fase di sonno profondo, quando viene rilasciato più ormone della crescita';

  @override
  String get supplementCalciumName => 'Calcio';

  @override
  String get supplementCalciumDose => '1.000-1.300 mg';

  @override
  String get supplementCalciumBenefit =>
      'L\'elemento fondamentale per la densità ossea e le cartilagini di accrescimento';

  @override
  String get supplementOmega3Name => 'Omega-3';

  @override
  String get supplementOmega3Dose => '1.000 mg';

  @override
  String get supplementOmega3Benefit =>
      'Riduce l\'infiammazione e favorisce il corretto funzionamento delle cartilagini di accrescimento';

  @override
  String get supplementCollagenName => 'Collagene + vitamina C';

  @override
  String get supplementCollagenDose => '10 g + 500 mg';

  @override
  String get supplementCollagenBenefit =>
      'La vitamina C aiuta il tuo corpo a usare il collagene per costruire cartilagine e matrice ossea';

  @override
  String get sciSourcePrefix => 'Fonte: ';

  @override
  String get program => 'Programma';

  @override
  String get todaysExercises => 'ESERCIZI DI OGGI';

  @override
  String get dailyNutritionPlan => 'PIANO NUTRIZIONALE GIORNALIERO';

  @override
  String get nutritionGoalsComplete =>
      '🎉 Tutti gli obiettivi nutrizionali completati!';

  @override
  String get nutritionGoalsIncomplete =>
      'Completa i tuoi obiettivi nutrizionali per una crescita ottimale';

  @override
  String get postureDetectingAlignment =>
      'Rilevamento dell\'allineamento della colonna...';

  @override
  String get testimonial1 =>
      'Non avevo speranza per la mia età, ma sono cresciuto con BeTaller.';

  @override
  String get testimonialDuration1 => '4 mesi';

  @override
  String get testimonial2 =>
      'Tutti dicevano che non potevo più crescere. BeTaller li ha sorpresi.';

  @override
  String get testimonialDuration2 => '3 mesi';

  @override
  String get testimonial3 =>
      'Dopo le routine, sono cresciuto e la mia postura è migliorata.';

  @override
  String get testimonialDuration3 => '6 mesi';

  @override
  String get testimonial4 =>
      'Sono ancora in fase di crescita e l\'effetto di BeTaller è incredibile.';

  @override
  String get testimonialDuration4 => '3 mesi';

  @override
  String get testimonial5 =>
      'Ho notato una differenza reale rapidamente. Lo consiglio vivamente.';

  @override
  String get testimonialDuration5 => '4 mesi';

  @override
  String get designedForYou => 'Progettato per te';

  @override
  String get designedForYouDesc =>
      'BeTaller è fatto per farti raggiungere il tuo limite genetico, e anche superarlo. Ogni funzione, per te.';

  @override
  String get greetingAllDone => 'Ottimo lavoro! 🎯';

  @override
  String get greetingAllDoneSub => 'Hai completato le attività di oggi.';

  @override
  String greetingStreak30(int streak) {
    return 'Serie di $streak giorni. Livello leggendario.';
  }

  @override
  String greetingStreak7(int streak) {
    return 'Serie di $streak giorni. Continua così.';
  }

  @override
  String greetingStreak3(int streak) {
    return '$streak giorni di fila. La maggior parte molla. Tu no.';
  }

  @override
  String get greetingMorning => 'Buongiorno. Nuovo giorno, nuova possibilità.';

  @override
  String get greetingAfternoon => 'Oggi è perfetto per iniziare la serie.';

  @override
  String get greetingEvening => 'Completa le attività, inizia la serie.';

  @override
  String get todayCompleted => 'Oggi completato ✓';

  @override
  String get todayGoals => 'Obiettivi di oggi';

  @override
  String get challengesLabel => 'Sfide';

  @override
  String get dailyChallengesLabel => 'SFIDE GIORNALIERE';

  @override
  String get expiresTonight => 'Scade stasera';

  @override
  String get allChallengesCompleted => 'Tutte completate ✓';

  @override
  String get challengesLoading => 'Nuove sfide in arrivo.';

  @override
  String get challengesLoadingTitle => 'Sfide giornaliere';

  @override
  String get behindPace => 'Sei in ritardo';

  @override
  String get growthTracking => 'Monitoraggio crescita';

  @override
  String get growthEmptyFirst => 'Registra la tua prima altezza per iniziare.';

  @override
  String get growthEmptySecond =>
      'Aggiungi la 2ª misurazione per vedere il grafico.';

  @override
  String get growthSectionLabel => 'CRESCITA';

  @override
  String get generalPerformance => 'PRESTAZIONI GENERALI';

  @override
  String get analysisBalance => 'Il tuo equilibrio';

  @override
  String get analysisWeakest => 'Il tuo punto debole';

  @override
  String get analysisPrediction => 'Stima dell\'altezza';

  @override
  String get analysisComparison => 'Confronto';

  @override
  String get analysisGrowth => 'Stato della crescita';

  @override
  String get analysisWeakestHint =>
      'Qui puoi migliorare il tuo punteggio più rapidamente.';

  @override
  String get exploreLabel => 'ESPLORA';

  @override
  String get explorePosture => 'Analisi della postura';

  @override
  String get explorePostureSub => 'Analisi e consigli postura';

  @override
  String get explorePhotos => 'Foto dei progressi';

  @override
  String get explorePhotosSub => 'Segui la trasformazione con foto';

  @override
  String get exploreNutrition => 'Nutrizione';

  @override
  String get exploreNutritionSub => 'Guida proteine, calcio e vitamine';

  @override
  String get exploreHealth => 'Salute';

  @override
  String get exploreHealthSub => 'Monitoraggio stress, caffeina e benessere';

  @override
  String get exploreRecipes => 'Ricette crescita';

  @override
  String get exploreRecipesSub => 'Ricette che supportano la crescita';

  @override
  String get educationLabel => 'FORMAZIONE';

  @override
  String get educationTitle => 'Scienza della\ncrescita';

  @override
  String get educationSubtitle => 'Contenuti esperti, ricerche e guide';

  @override
  String get aiAnalysisLabel => 'ANALISI DELLA CRESCITA';

  @override
  String get peerCompareLabel => 'CONFRONTA CON LA TUA ETÀ';

  @override
  String peerCompareText(int topPct) {
    return 'Sei nel top $topPct% della tua età';
  }

  @override
  String get notifWaterTitle => '💧 Non dimenticare di bere!';

  @override
  String get notifWaterBody =>
      'Hai raggiunto l\'obiettivo d\'acqua? Bevi un altro bicchiere!';

  @override
  String get notifMorningTitle => '🌅 Buongiorno! È ora di muoversi';

  @override
  String get notifMorningBody =>
      'Fai il tuo stretching del mattino! 10 minuti per colonna e gambe.';

  @override
  String get notifRoutineTitle => '🔥 Completa le tue routine!';

  @override
  String get notifRoutineBody =>
      'Controlla le tue routine prima di fine giornata.';

  @override
  String get notifProteinTitle => '🥚 Giorno delle proteine!';

  @override
  String get notifProteinBody =>
      'Inizia la settimana alla grande! Proteine a ogni pasto.';

  @override
  String get notifNewWeekTitle => '✨ Nuova settimana!';

  @override
  String get notifNewWeekBody =>
      'Non saltare le routine questa settimana. Piccoli passi, grandi risultati!';

  @override
  String get notifSleepTitle => '😴 Ora di dormire!';

  @override
  String get notifSleepBody =>
      'L\'ormone della crescita è al massimo tra le 22 e le 2. Posa il telefono!';

  @override
  String get notifPostureTitle => '🧍 Controlla la postura!';

  @override
  String get notifPostureBody =>
      'Schiena dritta, spalle indietro. Una buona postura = 2-3 cm!';

  @override
  String get notifVitaminDTitle => '☀️ È ora della vitamina D!';

  @override
  String get notifVitaminDBody =>
      '15 min di sole! La vitamina D aiuta ad assorbire il calcio.';

  @override
  String get notifMidweekTitle => '✨ Sei già a metà!';

  @override
  String get notifMidweekBody =>
      'Metà settimana. Crescere richiede pazienza, la costanza vince!';

  @override
  String get notifScreenTitle => '📵 Schermi spenti!';

  @override
  String get notifScreenBody =>
      'Niente schermi 1 h prima di dormire. La luce blu blocca la melatonina!';

  @override
  String get notifJumpTitle => '🦘 Ora di saltare!';

  @override
  String get notifJumpBody =>
      'Saltare aiuta a rafforzare le ossa. Prova 3 x 20 ripetizioni!';

  @override
  String get notifCalciumTitle => '🥛 È ora del calcio!';

  @override
  String get notifCalciumBody =>
      'Un bicchiere di latte o uno yogurt. Il calcio è fondamentale per le ossa!';

  @override
  String get notifPostureCheckTitle => '🧍 Controlla la postura!';

  @override
  String get notifPostureCheckBody =>
      'Non piegare il collo sul telefono! Siediti e cammina a schiena dritta.';

  @override
  String get notifWeekendTitle => '✨ Motivazione del weekend';

  @override
  String get notifWeekendBody =>
      'Non saltare le routine nel weekend! La disciplina vale ogni giorno.';

  @override
  String get notifWeeklyProgressTitle => '📊 Progresso settimanale';

  @override
  String get notifWeeklyProgressBody =>
      'Com\'è andata la settimana? Guarda il tuo grafico!';

  @override
  String get notifMeasureTitle => '📏 Misurazione settimanale!';

  @override
  String get notifMeasureBody =>
      'Misurati e registra la tua altezza! Al mattino è più preciso.';

  @override
  String get notifEarlySleepTitle => '😴 A letto presto!';

  @override
  String get notifEarlySleepBody =>
      'Domani è lunedì! Inizia bene la settimana: dormi almeno 8 ore.';

  @override
  String get notifStreak3Title => '🔥 Serie di 3 giorni!';

  @override
  String get notifStreak3Body =>
      'Ottimo inizio! 3 giorni di fila. Continua fino a 7!';

  @override
  String get notifStreak7Title => '🏆 1 settimana di fila!';

  @override
  String get notifStreak7Body => 'Incredibile! 7 giorni di routine di fila!';

  @override
  String get notifStreak14Title => '⭐ 2 settimane di fila!';

  @override
  String get notifStreak14Body =>
      '14 giorni di disciplina! Il tuo corpo inizia a cambiare.';

  @override
  String get notifStreak30Title => '👑 1 mese di fila!';

  @override
  String get notifStreak30Body => '30 giorni! Livello campione!';

  @override
  String get notifStreak60Title => '🌟 60 giorni di fila!';

  @override
  String get notifStreak60Body => '60 giorni! Un traguardo incredibile.';

  @override
  String get notifStreak100Title => '💎 100 GIORNI! LEGGENDARIO!';

  @override
  String get notifStreak100Body => '100 giorni di fila! Ora sei una leggenda.';

  @override
  String get notifStreakRiskTitle => '⚠️ Non perdere la serie!';

  @override
  String notifStreakRiskBody(int streak) {
    return 'La tua serie di $streak giorni è a rischio! Completa le tue routine.';
  }

  @override
  String get paywallStat1 => 'cm di potenziale bloccato';

  @override
  String get paywallTitle1 => 'Quanti cm puoi\ncrescere?';

  @override
  String get paywallBullet1a => 'Tetto genetico calcolato, vederlo?';

  @override
  String get paywallBullet1b => 'Come influisce il tuo stile di vita?';

  @override
  String get paywallBullet1c => 'La tua roadmap aspetta';

  @override
  String get paywallStat2 => 'routine personalizzata pronta';

  @override
  String get paywallTitle2 => 'Il tuo piano\nè pronto';

  @override
  String get paywallBullet2a => '8 minuti ogni mattina per la tua colonna';

  @override
  String get paywallBullet2b =>
      'Sonno, nutrizione, acqua: tutto sotto controllo';

  @override
  String get paywallBullet2c => 'Un passo avanti ogni giorno';

  @override
  String get paywallStat3 => 'grafici in tempo reale';

  @override
  String get paywallTitle3 => 'Segui la tua\ncrescita';

  @override
  String get paywallBullet3a => 'Misurazioni mensili: guarda la tua crescita';

  @override
  String get paywallBullet3b =>
      'Guadagna 2 cm ora con l\'analisi della postura';

  @override
  String get paywallBullet3c => 'Foto dei progressi: vedrai la differenza';

  @override
  String get paywallStat4 => 'programma giornaliero, livello dopo livello';

  @override
  String get paywallTitle4 => 'Più forte\nogni giorno';

  @override
  String get paywallBullet4a => 'XP e livelli: le abitudini diventano un gioco';

  @override
  String get paywallBullet4b =>
      'Chi ha raggiunto l\'obiettivo è passato da qui';

  @override
  String get paywallBullet4c => 'Inizia, prima settimana gratis';

  @override
  String get paywallRestore => 'Nessun acquisto trovato';

  @override
  String get paywallRestoreNotFound => 'Nessun acquisto trovato';

  @override
  String get paywallPromoCode => 'Hai un codice promozionale?';

  @override
  String get paywallHeightUnit => 'altezza obiettivo';

  @override
  String get paywallHeightTitle => 'Quanti cm puoi ancora crescere?';

  @override
  String get paywallHeightDesc =>
      'Analizziamo genetica, stile di vita e postura insieme e tracciamo la stima anno per anno. Nulla è fisso: ogni passo la aggiorna.';

  @override
  String get paywallGrowthUnit => 'quest\'anno';

  @override
  String get paywallGrowthTitle => 'Seguiamo la tua crescita con te';

  @override
  String get paywallGrowthDesc =>
      'Ogni misurazione entra subito nel grafico. Vedi i progressi mese dopo mese, centimetro dopo centimetro.';

  @override
  String get paywallPostureUnit => 'punteggio postura';

  @override
  String get paywallPostureTitle => 'La postura è la chiave delle tue routine';

  @override
  String get paywallPostureDesc =>
      'Un controllo rapido di 3 domande su testa, spalle e zona lombare, con gli esercizi giusti per correggere ognuno.';

  @override
  String get paywallReportUnit => 'routine completate';

  @override
  String get paywallReportTitle => 'Ti valutiamo ogni settimana';

  @override
  String get paywallReportDesc =>
      'Acqua, sonno, routine e serie in una sola schermata. Ogni settimana troviamo i tuoi punti forti e le lacune.';

  @override
  String get paywallNutritionUnit => 'pasti al giorno';

  @override
  String get paywallNutritionTitle => 'Il tuo piano alimentare è pronto';

  @override
  String get paywallNutritionDesc =>
      'Dalla colazione alla cena, un piano giornaliero completo con proteine, calcio, zinco e vitamina D già calcolati.';

  @override
  String get paywallScoreUnit => 'Punteggio BeTaller';

  @override
  String get paywallScoreTitle => 'Il sistema che ti spinge sempre avanti';

  @override
  String get paywallScoreDesc =>
      'Genetica, crescita, alimentazione, sonno e disciplina si uniscono in un solo punteggio. Appena scende, vedi dove migliorare.';

  @override
  String get paywallPhotosUnit => 'differenza visibile';

  @override
  String get paywallPhotosTitle => 'Dimostra il cambiamento con le foto';

  @override
  String get paywallPhotosDesc =>
      'I confronti prima/dopo si creano da soli e la foto di ogni mese resta sulla tua timeline.';

  @override
  String get paywallReportStat => '82%';

  @override
  String get journeyIntroTitle => 'Partiamo in tre passi';

  @override
  String get journeyIntroSubtitle =>
      'Configuriamo BeTaller insieme. Il prossimo passo ti aspetta.';

  @override
  String get journeyStep1Title => 'Raccolta dei tuoi dati';

  @override
  String get journeyStep1Desc =>
      'Prendiamo altezza, età e stile di vita e calcoliamo il tuo potenziale.';

  @override
  String get journeyStep2Title => 'Tour dell\'app';

  @override
  String get journeyStep2Desc =>
      'Passiamo in rassegna ogni funzione: a cosa serve e come si usa.';

  @override
  String get journeyStep3Title => 'Uso quotidiano';

  @override
  String get journeyStep3Desc =>
      'Porti avanti la tua routine e noi seguiamo i tuoi progressi.';

  @override
  String get journeyNow => 'ORA';

  @override
  String get journeyDone => 'FATTO';

  @override
  String get journeySoon => 'PRESTO';

  @override
  String get tourHomeStreakTitle => 'La tua serie';

  @override
  String get tourHomeStreakDesc =>
      'Cresce finché mantieni la disciplina. Salta un giorno e si azzera.';

  @override
  String get tourHomeXpTitle => 'Il tuo livello';

  @override
  String get tourHomeXpDesc =>
      'Sale con l\'XP che guadagni restando disciplinato. Non deragliare!';

  @override
  String get tourHomeGoalsTitle => 'Obiettivi di oggi';

  @override
  String get tourHomeGoalsDesc =>
      'Mostra a colpo d\'occhio le tue routine, le attività e l\'obiettivo d\'acqua del giorno.';

  @override
  String get tourHomeTrackTitle => 'Monitoraggio acqua e sonno';

  @override
  String get tourHomeTrackDesc =>
      'Registra qui la tua acqua e il tuo sonno giornalieri, in pochi secondi.';

  @override
  String get tourPlanTabsTitle => 'Tre schede: oggi, disciplina, nutrizione';

  @override
  String get tourPlanTabsDesc =>
      'La tua routine quotidiana, il tuo programma settimanale e il tuo piano nutrizionale sono tutti qui.';

  @override
  String get tourPlanLevelTitle => 'Il tuo livello di disciplina';

  @override
  String get tourPlanLevelDesc =>
      'Mostra quanto costantemente completi le tue routine. Sali di livello per risultati migliori.';

  @override
  String get tourPlanTodayTitle => 'Il piano di oggi';

  @override
  String get tourPlanTodayDesc =>
      'Spunta qui le tue routine quotidiane per far crescere la tua serie.';

  @override
  String get tourPlanTodayListTitle => 'Le tue routine di oggi';

  @override
  String get tourPlanTodayListDesc =>
      'Spuntale man mano che le fai. Tocca una routine per i dettagli.';

  @override
  String get tourPlanWeekGoalsTitle => 'Questa settimana';

  @override
  String get tourPlanWeekGoalsDesc =>
      'Giorni perfetti, allenamenti e la misurazione richiesta questa settimana, compresa quella obbligatoria.';

  @override
  String get tourPlanMonthGoalsTitle => 'Questo mese';

  @override
  String get tourPlanMonthGoalsDesc =>
      'Foto dei progressi, controllo della postura e le misurazioni di questo mese: quelle da non saltare.';

  @override
  String get tourProgressHeightTitle => 'La tua altezza attuale';

  @override
  String get tourProgressHeightDesc =>
      'Mostra la tua altezza attuale e il tuo guadagno totale. Aggiungi una nuova misurazione da qui.';

  @override
  String get tourProgressPhotosTitle => 'Foto dei progressi';

  @override
  String get tourProgressPhotosDesc =>
      'Segui la tua trasformazione visivamente con foto scattate regolarmente.';

  @override
  String get tourProgressPostureTitle => 'Analisi della postura';

  @override
  String get tourProgressPostureDesc =>
      'Fai analizzare la tua postura da una foto e scopri su cosa lavorare.';

  @override
  String get tourAnalysisScoreTitle => 'Il tuo punteggio BeTaller';

  @override
  String get tourAnalysisScoreDesc =>
      'Il tuo punteggio complessivo, calcolato da genetica, velocità, nutrizione e sonno.';

  @override
  String get tourAnalysisPredictionTitle => 'La tua stima di altezza';

  @override
  String get tourAnalysisPredictionDesc =>
      'Mostra la tua altezza finale stimata e il tuo andamento anno per anno.';

  @override
  String get tourAnalysisPeerTitle => 'Confrontati con la tua età';

  @override
  String get tourAnalysisPeerDesc =>
      'Guarda la tua posizione in classifica e confrontati con altri della tua età.';

  @override
  String get tourHomeGoalsRoutinesTitle => 'Le tue routine';

  @override
  String get tourHomeGoalsRoutinesDesc =>
      'Guarda quante routine di esercizio devi ancora completare oggi.';

  @override
  String get tourHomeGoalsChallengesTitle => 'Le tue attività';

  @override
  String get tourHomeGoalsChallengesDesc =>
      'Segui l\'avanzamento delle tue sfide attive proprio qui.';

  @override
  String get tourHomeGoalsWaterTitle => 'Il tuo obiettivo acqua';

  @override
  String get tourHomeGoalsWaterDesc =>
      'Guarda quanto sei vicino al tuo obiettivo giornaliero di acqua.';

  @override
  String get tourHomeReminderTitle => 'Il tuo prossimo promemoria';

  @override
  String get tourHomeReminderDesc =>
      'Guarda quando arriva il tuo prossimo promemoria e modificalo da qui.';

  @override
  String get tourHomeChallengesTitle => 'Le tue sfide';

  @override
  String get tourHomeChallengesDesc =>
      'Completa le sfide attive per guadagnare XP extra.';

  @override
  String get tourHomeGrowthTitle => 'La tua crescita';

  @override
  String get tourHomeGrowthDesc =>
      'Guarda la differenza tra la tua misurazione totale e quella più recente, e quante ne hai registrate.';

  @override
  String get tourHomeExploreTitle => 'Esplora';

  @override
  String get tourHomeExploreDesc =>
      'Guide nutrizionali, ricette per la crescita e altro ti aspettano qui.';

  @override
  String get tourPlanProgramHeaderTitle => 'Il tuo programma di 70 giorni';

  @override
  String get tourPlanProgramHeaderDesc =>
      'Guarda i tuoi progressi complessivi, il tuo livello attuale e il giorno in questo anello.';

  @override
  String get tourPlanProgramLevelsTitle => 'Livelli';

  @override
  String get tourPlanProgramLevelsDesc =>
      'Guarda a quale dei 10 livelli sei arrivato e quali sono ancora bloccati.';

  @override
  String get tourPlanNutritionHeaderTitle => 'I tuoi progressi nutrizionali';

  @override
  String get tourPlanNutritionHeaderDesc =>
      'Segui quante delle tue routine nutrizionali giornaliere hai completato.';

  @override
  String get tourPlanNutritionFirstTitle => 'Routine nutrizionali';

  @override
  String get tourPlanNutritionFirstDesc =>
      'Spunta le abitudini nutrizionali che supportano la tua crescita.';

  @override
  String get tourProgressChartTitle => 'Curva di crescita';

  @override
  String get tourProgressChartDesc =>
      'Guarda le tue misurazioni passate su un grafico e capisci dove stai andando.';

  @override
  String get tourProgressReportTitle => 'Report settimanale';

  @override
  String get tourProgressReportDesc =>
      'Consulta il report che riassume i progressi della tua settimana.';

  @override
  String get tourProgressHistoryTitle => 'La tua cronologia misurazioni';

  @override
  String get tourProgressHistoryDesc =>
      'Guarda ogni misurazione di altezza registrata su una timeline.';

  @override
  String get tourAnalysisRadarTitle => 'Il tuo grafico di equilibrio';

  @override
  String get tourAnalysisRadarDesc =>
      'Guarda il tuo equilibrio tra genetica, velocità di crescita, nutrizione, sonno e disciplina in un grafico radar, e scopri il tuo punto debole.';

  @override
  String get tourAnalysisDailyNeedsTitle => 'I tuoi bisogni giornalieri';

  @override
  String get tourAnalysisDailyNeedsDesc =>
      'Guarda il tuo fabbisogno giornaliero di proteine, calorie, sonno e acqua, calibrato sulla tua altezza e peso.';

  @override
  String get journeyDataDoneTitle => 'Primo passo completato';

  @override
  String get journeyDataDoneSubtitle =>
      'Abbiamo i tuoi dati e il tuo potenziale. Ora tocca al tour dell\'app.';

  @override
  String get journeyContinue => 'Continua';

  @override
  String get journeyEnterApp => 'Entra nell\'app';

  @override
  String get journeyProgressLabel => 'Avvio';

  @override
  String get journeyTourDoneTitle => 'Ti diamo il benvenuto su BeTaller!';

  @override
  String get journeyTourDoneSubtitle =>
      'Hai completato tutti e tre i passaggi. Ora tocca a te: inizia il tuo percorso completando la tua prima routine.';

  @override
  String get journeyViewPlansButton => 'Vedi i piani per iniziare';

  @override
  String get paywallRestoreLabel => 'Ripristina acquisti';

  @override
  String get paywallYearly => 'Annuale';

  @override
  String get paywallBestValue => 'Miglior valore';

  @override
  String paywallSavePercent(String percent) {
    return 'RISPARMIA $percent%';
  }

  @override
  String paywallPerWeek(String price) {
    return '$price/settimana';
  }

  @override
  String paywallPerMonth(String price) {
    return '$price/mese';
  }

  @override
  String paywallPerYear(String price) {
    return '$price/anno';
  }

  @override
  String get paywallMonthly => 'Mensile';

  @override
  String get paywallWeekly => 'Settimanale';

  @override
  String get paywallFreeTrial => '3 giorni gratis';

  @override
  String get paywallLoadError => 'Impossibile caricare le offerte, riprova';

  @override
  String get paywallCtaAlt => 'Continua';

  @override
  String get paywallTrialDisclaimer =>
      '3 giorni gratis · rinnovo auto · annulli quando vuoi';

  @override
  String get paywallYearlyDisclaimer =>
      'Rinnovo annuale auto · annulli quando vuoi';

  @override
  String paywallTrialThenWeekly(String days, String price) {
    return '$days giorni gratis, poi $price/settimana · annulli quando vuoi';
  }

  @override
  String paywallTrialThenMonthly(String days, String price) {
    return '$days giorni gratis, poi $price/mese · annulli quando vuoi';
  }

  @override
  String paywallTrialThenYearly(String days, String price) {
    return '$days giorni gratis, poi $price/anno · annulli quando vuoi';
  }

  @override
  String get paywallRenewsWeekly =>
      'Rinnovo settimanale auto · annulli quando vuoi';

  @override
  String get paywallRenewsMonthly =>
      'Rinnovo mensile auto · annulli quando vuoi';

  @override
  String get resultCardTitle => 'La tua altezza adulta stimata';

  @override
  String resultRange(String min, String max) {
    return 'Intervallo probabile: da $min a $max';
  }

  @override
  String resultPercentile(String percent) {
    return 'Superi il $percent% delle persone della tua età';
  }

  @override
  String resultGrowthLeft(String amount) {
    return 'Crescita residua stimata: $amount';
  }

  @override
  String get resultFootnote =>
      'Stima basata sull\'altezza dei tuoi genitori e sulle curve di crescita. Non è un parere medico.';

  @override
  String get postureCheckTitle => 'Controllo rapido della postura';

  @override
  String get postureCheckIntro =>
      'Mettiti con talloni, fianchi e scapole contro un muro e rispondi a tre domande. Il punteggio deriva dalle tue risposte; la foto viene salvata per il confronto prima e dopo.';

  @override
  String get postureQHead =>
      'La parte posteriore della testa tocca il muro senza alzare il mento?';

  @override
  String get postureQHeadA1 => 'Sì, senza sforzo';

  @override
  String get postureQHeadA2 => 'Solo se la spingo indietro';

  @override
  String get postureQHeadA3 => 'No, resta uno spazio';

  @override
  String get postureQShoulders =>
      'Nella foto di profilo, dove sono le spalle rispetto alle orecchie?';

  @override
  String get postureQShouldersA1 => 'In linea con le orecchie';

  @override
  String get postureQShouldersA2 => 'Un po\' in avanti';

  @override
  String get postureQShouldersA3 => 'Chiaramente curve in avanti';

  @override
  String get postureQLowerBack =>
      'Fai scorrere una mano dietro la zona lombare. Quanto spazio c\'è?';

  @override
  String get postureQLowerBackA1 => 'Ci passa appena una mano piatta';

  @override
  String get postureQLowerBackA2 => 'Nessuno spazio';

  @override
  String get postureQLowerBackA3 => 'Ci passa un pugno';

  @override
  String get postureCheckSave => 'Vedi il mio punteggio';

  @override
  String get postureCheckNote =>
      'Un\'autovalutazione, non una valutazione medica.';

  @override
  String get paywallTester => 'Tester';

  @override
  String get introTag1 => 'STIMA';

  @override
  String get introTag2 => 'CRESCITA';

  @override
  String get introTag3 => 'MONITORAGGIO';

  @override
  String get introTag4 => 'GAMIFICATION';

  @override
  String get introTag5 => 'COMUNITÀ';

  @override
  String get introTitle1 => 'Scopri il tuo\npotenziale di altezza';

  @override
  String get introSubtitle1 =>
      'Calcoliamo il tuo pieno potenziale\nin base a genetica, età e stile di vita.';

  @override
  String get introTitle2 => 'Un centimetro in più\nogni giorno';

  @override
  String get introSubtitle2 =>
      'Sfrutta il tuo potenziale con piani\npersonalizzati di esercizio e alimentazione.';

  @override
  String get introTitle3 => 'Segui ogni\ncentimetro';

  @override
  String get introSubtitle3 =>
      'Guarda come si sviluppano i tuoi\nprogressi reali con misurazioni mensili.';

  @override
  String get introTitle4 => 'Sali di livello,\nguadagna premi';

  @override
  String get introSubtitle4 =>
      'Completa programmi di 70 giorni,\nguadagna XP e sblocca nuovi livelli.';

  @override
  String get introTitle5 => 'Migliaia sono già\ncresciuti';

  @override
  String get introSubtitle5 =>
      'Unisciti alla community di utenti\nche hanno raggiunto il loro obiettivo.';

  @override
  String get criticalWindow => 'FINESTRA CRITICA';

  @override
  String get heightPotentialFading => 'I fatti sul tuo';

  @override
  String get fadingAway => 'potenziale di altezza';

  @override
  String get painHookDesc =>
      'Ogni giorno che passa senza le giuste abitudini, si perdono centimetri in modo permanente. Ma si può ancora invertire la rotta.';

  @override
  String get painGeneticTitle => 'La genetica non è tutto';

  @override
  String get painGeneticDesc =>
      'La genetica determina il 60%, il restante 40% lo determini tu. BeTaller è qui esattamente per quel 40%.';

  @override
  String get painGeneticTag => 'Analisi';

  @override
  String get painSleepTitle => 'Ottimizza la tua routine del sonno';

  @override
  String get painSleepDesc =>
      'Dormire bene ogni notte può aumentare la produzione dell\'ormone della crescita del 70%. BeTaller automatizza il monitoraggio del sonno, tu devi solo dormire.';

  @override
  String get painSleepTag => 'Registro';

  @override
  String get painPostureTitle => 'Guadagna centimetri subito con la postura';

  @override
  String get painPostureDesc =>
      'Una postura corretta può aggiungere istantaneamente 1,5-3 cm. La routine posturale quotidiana di BeTaller la stabilizza in poche settimane.';

  @override
  String get painPostureTag => 'Postura';

  @override
  String get painExerciseTitle => 'Il tuo piano di esercizi su misura è pronto';

  @override
  String get painExerciseDesc =>
      'Stretching mattutino, sospensioni, esercizi per la colonna: BeTaller li ha preparati e programmati per te. Solo 8-12 minuti al giorno.';

  @override
  String get painExerciseTag => 'Routine';

  @override
  String get painNutritionTitle =>
      'La tua alimentazione influisce direttamente sulla crescita';

  @override
  String get painNutritionDesc =>
      'Proteine, calcio, vitamina D: BeTaller ti ricorda ogni giorno quali nutrienti assumere e quando.';

  @override
  String get painNutritionTag => 'Alimentazione';

  @override
  String get painTrackingTitle => 'Monitora la tua crescita con i tuoi occhi';

  @override
  String get painTrackingDesc =>
      'Misurazioni mensili, foto dei progressi, grafico di crescita: vedi ogni centimetro guadagnato.';

  @override
  String get painTrackingTag => 'Progressi';

  @override
  String get selectYourGender => 'Seleziona il tuo genere';

  @override
  String get onboardingPredictSubtitle =>
      'Verrà usato per prevedere il tuo potenziale di altezza e creare il tuo piano personalizzato.';

  @override
  String get other => 'Altro';

  @override
  String get whenWereYouBorn => 'La tua data di nascita?';

  @override
  String get heightAndWeight => 'Altezza e peso';

  @override
  String get parentsHeight => 'Altezza dei genitori';

  @override
  String get weeklyWorkout => 'Allenamento settimanale';

  @override
  String get workoutsPerWeek => 'Allenamenti a settimana';

  @override
  String get whatsYourEthnicity => 'Qual è la tua etnia?';

  @override
  String get whiteCaucasian => 'Bianco / caucasico';

  @override
  String get blackAfricanAmerican => 'Nero / afroamericano';

  @override
  String get hispanicLatino => 'Ispanico / latino';

  @override
  String get asian => 'Asiatico';

  @override
  String get middleEasternIndigenous => 'Medio Oriente / indigeno';

  @override
  String get dontWantToAnswer => 'Preferisco non rispondere';

  @override
  String get footSizeLabel => 'Numero di scarpe';

  @override
  String get selectYourSize => 'Seleziona il tuo numero';

  @override
  String get whatsYourDreamHeight => 'Qual è la tua altezza ideale?';

  @override
  String get dreamHeightCalcSubtitle =>
      'In base ai tuoi dati, calcoleremo la probabilità di raggiungere questa altezza.';

  @override
  String get dreamHeightLabel => 'Altezza ideale';

  @override
  String get sleepQuestion => 'Quante ore dormi\nogni notte?';

  @override
  String get thousandsSucceeded => 'Migliaia ce\nl\'hanno già fatta';

  @override
  String get youCanToo => 'Puoi farcela anche tu';

  @override
  String get yearsOld => 'anni';

  @override
  String get verifiedLabel => 'Verificato';

  @override
  String get scientificData => 'DATI SCIENTIFICI';

  @override
  String get longTermResults => 'BeTaller crea\nrisultati a lungo termine';

  @override
  String get longTermResultsSubtitle =>
      'Molte persone non raggiungono la loro altezza massima a causa di cattive abitudini.';

  @override
  String get yourFinalHeight => 'La tua altezza finale';

  @override
  String get badHabitsLegend => 'Cattive abitudini';

  @override
  String get optimizedLegend => 'Ottimizzato';

  @override
  String get chartFact1Pct => '30%';

  @override
  String get chartFact1Desc => 'L\'altezza può cambiare\ncon le abitudini';

  @override
  String get chartFact2Pct => '9-10h';

  @override
  String get chartFact2Desc =>
      'Il sonno ideale aumenta\nl\'ormone della crescita';

  @override
  String get chartFact3Pct => '3 cm';

  @override
  String get chartFact3Desc => 'Si possono guadagnare\nmigliorando la postura';

  @override
  String get didYouKnow => 'Lo sapevi?';

  @override
  String get didYouKnowFact1 =>
      'Le abitudini quotidiane influenzano il 30% della tua altezza';

  @override
  String get didYouKnowFact2 =>
      'La compressione della colonna ti fa perdere 1,5-3 cm di altezza';

  @override
  String get didYouKnowFact3 => 'La mancanza di sonno riduce l\'HGH del 70%';

  @override
  String get transformJourneyBegins => 'La tua trasformazione\ninizia ora';

  @override
  String get transformJourneySubtitle =>
      'Un programma completo pensato per sostenere\nla tua crescita sana, passo dopo passo.';

  @override
  String get week1Label => '1S';

  @override
  String get week1Title => 'Settimana 1';

  @override
  String get week1Desc =>
      'L\'allineamento della colonna migliora, la postura si corregge';

  @override
  String get month1Label => '1M';

  @override
  String get month1Title => 'Mese 1';

  @override
  String get month1Desc =>
      'Primi centimetri visibili, migliore qualità del sonno';

  @override
  String get month3Label => '3M';

  @override
  String get month3Title => 'Mese 3';

  @override
  String get month3Desc => 'Guadagno medio di +1,5–2,5 cm, sviluppo muscolare';

  @override
  String get month6Label => '6M';

  @override
  String get month6Title => 'Mese 6';

  @override
  String get month6Desc =>
      'Raggiungi il massimo potenziale, vivi con la tua nuova altezza';

  @override
  String get reachYourGoal => 'Raggiungi il tuo obiettivo';

  @override
  String get journeyBullet1 => 'Sblocca il tuo massimo potenziale';

  @override
  String get journeyBullet2 => 'Inizia a vivere con la tua nuova altezza';

  @override
  String get journeyBullet3 => 'Scrivi la tua storia di successo';

  @override
  String get unlockButton => 'Sblocca tutto';

  @override
  String get dreamHeightOdds => 'Probabilità della tua\naltezza ideale';

  @override
  String get growthCompleteLabel => 'Crescita\ncompletata';

  @override
  String get tallerThanPct => 'Superi il 76,7% alla tua età';

  @override
  String get levelNovice => 'Novizio';

  @override
  String get levelBuilder => 'Costruttore';

  @override
  String get levelGrinder => 'Instancabile';

  @override
  String get levelWarrior => 'Guerriero';

  @override
  String get levelGodTier => 'Divino';

  @override
  String get levelDesc0 => 'Costruisci le tue basi';

  @override
  String get levelDesc1 => 'Accelera la crescita';

  @override
  String get levelDesc2 => 'Intensifica l\'allenamento';

  @override
  String get levelDesc3 => 'Supera i tuoi limiti';

  @override
  String get levelDesc4 => 'Senza fatica niente risultati';

  @override
  String get levelDesc5 => 'Mentalità da campione';

  @override
  String get levelDesc6 => 'Prestazione élite';

  @override
  String get levelDesc7 => 'Domina il tuo corpo';

  @override
  String get levelDesc8 => 'Disciplina leggendaria';

  @override
  String get levelDesc9 => 'Potenziale massimo';

  @override
  String levelLabel(int level) {
    return 'LIVELLO $level';
  }

  @override
  String daysLeftProgram(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days giorni rimasti',
      one: '$days giorno rimasto',
    );
    return '$_temp0 nel programma';
  }

  @override
  String get tapLabel => 'TOCCA';

  @override
  String kcalPer100g(int calories) {
    return '$calories kcal / 100 g';
  }

  @override
  String get dayShort => 'Giorno';

  @override
  String get legendShort => 'Basso';

  @override
  String get legendBelowAvg => 'Sotto media';

  @override
  String get legendAverage => 'Media';

  @override
  String get legendTall => 'Alto';

  @override
  String get legendVeryTall => 'Molto alto';

  @override
  String get pctBottom5 => '5% inferiore';

  @override
  String get pctBottom25 => '25% inferiore';

  @override
  String get pctMedian => 'Mediana';

  @override
  String get pctTop25 => '25% superiore';

  @override
  String get pctTop5 => '5% superiore';

  @override
  String get fallingBehind => 'Stai rimanendo indietro';

  @override
  String readTimeMinutes(int minutes) {
    return '$minutes min di lettura';
  }

  @override
  String get inThisArticle => 'In questo articolo';

  @override
  String get nextArticle => 'Articolo successivo';

  @override
  String get purchaseUnavailable =>
      'Non è stato possibile completare l\'acquisto. Riprova.';

  @override
  String get viewPlan => 'Vedi piano';

  @override
  String get viewPlanSubtitle => 'Consulta i dettagli del tuo abbonamento';

  @override
  String predictionConfidenceHint(String percent) {
    return 'Ogni misurazione porta la stima al $percent%';
  }

  @override
  String get paywallSlideHomeTitle => 'La tua giornata, una schermata';

  @override
  String get paywallSlideHomeCaption =>
      'Routine, acqua, sonno: tre anelli da chiudere.';

  @override
  String get paywallSlideProgressTitle => 'Vedi ogni centimetro';

  @override
  String get paywallSlideProgressCaption =>
      'Ogni misurazione entra subito nella curva.';

  @override
  String get paywallSlideAnalysisTitle => 'Cinque metriche, una forma';

  @override
  String get paywallSlideAnalysisCaption =>
      'Il radar indica il tuo anello debole.';

  @override
  String get paywallSlidePotentialTitle => 'Scopri il tuo potenziale';

  @override
  String get paywallSlidePotentialCaption =>
      'Guarda dove sei rispetto ai tuoi coetanei.';

  @override
  String get paywallSlideDisciplineTitle => 'Non spezzare la serie';

  @override
  String get paywallSlideDisciplineCaption =>
      'Ogni giorno alza il tuo livello.';

  @override
  String get paywallSlideRemindersTitle => 'Il promemoria al momento giusto';

  @override
  String get paywallSlideRemindersCaption =>
      'Imposta gli orari, al resto pensa l\'app.';

  @override
  String get paywallSlidePostureTitle => 'Correggi la postura';

  @override
  String get paywallSlidePostureCaption =>
      'Una foto di profilo, un controllo rapido, una routine chiara.';

  @override
  String paywallTrialHeadline(String days) {
    return '$days GIORNI GRATIS';
  }

  @override
  String paywallTrialThen(String price) {
    return 'Poi $price · annulli quando vuoi';
  }

  @override
  String paywallYearlyBilled(String price) {
    return '$price / anno · annulli quando vuoi';
  }

  @override
  String get obBedtimeTitle => 'A che ora vai a dormire?';

  @override
  String get obBedtimeSubtitle =>
      'Il promemoria del sonno seguirà questo orario.';

  @override
  String get obWorkoutTimeTitle => 'A che ora ti alleni?';

  @override
  String get obWorkoutTimeSubtitle =>
      'Così il promemoria arriva al momento giusto.';

  @override
  String get obMealsTitle => 'Quanti pasti al giorno?';

  @override
  String get obMealsSubtitle => 'Tocca un orario per adattarlo a te.';

  @override
  String obMealsCount(String count) {
    return '$count pasti';
  }

  @override
  String obMealLabel(String n) {
    return 'Pasto $n';
  }

  @override
  String get obProteinTitle => 'Quanti grammi di proteine al giorno?';

  @override
  String get obProteinSubtitle =>
      'Basta un valore indicativo per costruire il piano.';

  @override
  String get obCaloriesTitle => 'Quante calorie al giorno?';

  @override
  String get obCaloriesSubtitle =>
      'Una stima basta, la affiniamo insieme più avanti.';

  @override
  String get obNotSure => 'Non lo so';

  @override
  String get silNow => 'ORA';

  @override
  String get silPotential => 'POTENZIALE';

  @override
  String get chartMeasured => 'Le tue misurazioni';

  @override
  String chartPotential(String height) {
    return 'Potenziale $height';
  }

  @override
  String chartDream(String height) {
    return 'Il tuo obiettivo $height';
  }

  @override
  String get targetsTitle => 'Oggi, per te';

  @override
  String get targetsSubtitle => 'Calcolato su età, peso e allenamento.';

  @override
  String get targetProtein => 'Proteine';

  @override
  String get targetCalcium => 'Calcio';

  @override
  String get targetVitaminD => 'Vitamina D';

  @override
  String get targetWater => 'Acqua';

  @override
  String get targetSleep => 'Sonno';

  @override
  String get targetMove => 'Allenamento';

  @override
  String targetPerMeal(String g) {
    return '$g g a pasto';
  }

  @override
  String get unitHours => 'h';

  @override
  String get unitMinutes => 'min';

  @override
  String get planStrength => 'Forza';

  @override
  String get planJump => 'Salti e sprint';

  @override
  String get planMobility => 'Stretching';

  @override
  String get planSport => 'Sport';

  @override
  String get planPosture => 'Postura';

  @override
  String get planRest => 'Riposo';

  @override
  String planWeekTitle(int days) {
    return 'La tua settimana: $days giorni di allenamento';
  }

  @override
  String get planPreviewTitle => 'Il tuo piano è pronto';

  @override
  String planPreviewTraining(int days) {
    return '$days giorni di allenamento a settimana, pensati per crescere';
  }

  @override
  String planPreviewProtein(int grams) {
    return '$grams g di proteine al giorno, divisi nei pasti';
  }

  @override
  String planPreviewSleep(String hours) {
    return '$hours ore di sonno, con promemoria per andare a letto';
  }

  @override
  String nTrainTitle(String plan, int minutes) {
    return 'Oggi: $plan · $minutes min';
  }

  @override
  String get nRestTitle => 'Oggi giorno di riposo';

  @override
  String get nRestBody =>
      'Bastano dieci minuti di stretching. Il riposo fa parte del piano.';

  @override
  String nProteinTitle(int grams) {
    return 'Obiettivo proteine di oggi: $grams g';
  }

  @override
  String nProteinBody(int grams) {
    return 'Circa $grams g a pasto: uova, yogurt, pollo, lenticchie.';
  }

  @override
  String nWaterTitle(String liters) {
    return 'Obiettivo acqua: $liters';
  }

  @override
  String get nWaterBody => 'Un bicchiere adesso e resti in linea con oggi.';

  @override
  String get nSleepTitle => 'È ora di andare a letto';

  @override
  String nSleepBody(String hours) {
    return 'Obiettivo: $hours ore. Schermi spenti, luci basse.';
  }

  @override
  String nMeasureBody(String potential) {
    return 'Il tuo potenziale: $potential. Misurati al mattino e guarda il grafico avanzare.';
  }

  @override
  String get nTrialDay1Title => 'Il tuo piano ti aspetta';

  @override
  String nTrialDay1Body(String plan, int minutes) {
    return 'Oggi: $plan, $minutes min. Registra l\'altezza per far partire il grafico.';
  }

  @override
  String get nTrialEndTitle => 'La tua prova gratuita finisce domani';

  @override
  String nTrialEndBody(String price) {
    return 'Poi continua a $price. Piano e progressi restano comunque salvati.';
  }

  @override
  String get trophyContinue => 'Avanti';

  @override
  String get guideSteps => 'Passo dopo passo';

  @override
  String get guideMistakes => 'Errori comuni';

  @override
  String get guideTip => 'Consiglio';

  @override
  String get homeHeroTitle => 'La tua altezza e il tuo potenziale';

  @override
  String homeHeroGap(String cm) {
    return 'Hai ancora $cm davanti';
  }

  @override
  String get anSubtitle =>
      'Il tuo punteggio, cosa lo muove e dove stai andando';

  @override
  String get anScoreLabel => 'Punteggio BeTaller';

  @override
  String get anTierStarting => 'Inizio';

  @override
  String get anTierBuilding => 'In crescita';

  @override
  String get anTierRising => 'In ascesa';

  @override
  String get anTierStrong => 'Forte';

  @override
  String get anTierPeak => 'Vetta';

  @override
  String anTrendUp(int n) {
    return '+$n dalla scorsa settimana';
  }

  @override
  String anTrendDown(int n) {
    return '-$n dalla scorsa settimana';
  }

  @override
  String get anTrendFlat => 'Come la scorsa settimana';

  @override
  String get anTrendFirst =>
      'Il tuo trend settimanale parte la prossima settimana';

  @override
  String anNextTier(int n, String tier) {
    return '$n punti a $tier';
  }

  @override
  String get anTopTier => 'Livello massimo. Restaci';

  @override
  String anCoverage(int n, int total) {
    return 'Basato su $n segnali su $total';
  }

  @override
  String get anNoScoreTitle => 'Dati ancora insufficienti';

  @override
  String get anNoScoreBody =>
      'Registra oggi il sonno, un po\' d\'acqua o un allenamento e comparirà il tuo primo punteggio.';

  @override
  String get anFastestWin => 'Guadagno più rapido';

  @override
  String get anBreakdownTitle => 'Cosa forma il tuo punteggio';

  @override
  String get anBreakdownHint =>
      'Ogni segnale vale da 0 a 100 in base ai tuoi dati. La percentuale è quanto conta.';

  @override
  String anWeight(int n) {
    return '$n%';
  }

  @override
  String get anNoData => 'Ancora nessun dato';

  @override
  String get anNotCounted => 'Non conteggiato';

  @override
  String get anFTraining => 'Allenamento';

  @override
  String get anFConsistency => 'Costanza';

  @override
  String get anFSleep => 'Sonno';

  @override
  String get anFHydration => 'Idratazione';

  @override
  String get anFNutrition => 'Alimentazione';

  @override
  String get anFPosture => 'Postura';

  @override
  String get anFMeasuring => 'Misurazione';

  @override
  String get anFGrowth => 'Velocità di crescita';

  @override
  String get anFHeadroom => 'Margine di crescita';

  @override
  String anBTraining(int done, int planned) {
    return '$done giorni di allenamento su $planned previsti negli ultimi 7 giorni';
  }

  @override
  String get anBTrainingNone =>
      'Conta i giorni in cui ti alleni rispetto al piano settimanale.';

  @override
  String anBConsistency(int streak, int active, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      streak,
      locale: localeName,
      other: '$streak giorni',
      one: '$streak giorno',
    );
    return 'Serie di $_temp0, $active giorni su $days con metà piano fatto';
  }

  @override
  String get anBConsistencyNone =>
      'Conta la tua serie e i giorni in cui completi almeno metà del piano.';

  @override
  String anBSleep(String hours, String target, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days notti registrate',
      one: '$days notte registrata',
    );
    return '$hours h a notte in media, obiettivo $target h, $_temp0';
  }

  @override
  String get anBSleepNone => 'Nessun sonno registrato negli ultimi 7 giorni.';

  @override
  String anBHydration(String litres, String target, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days giorni registrati',
      one: '$days giorno registrato',
    );
    return '$litres al giorno in media, obiettivo $target, $_temp0';
  }

  @override
  String get anBHydrationNone =>
      'Nessuna acqua registrata negli ultimi 7 giorni.';

  @override
  String anBNutrition(int done, int planned) {
    return '$done abitudini alimentari su $planned fatte negli ultimi 7 giorni';
  }

  @override
  String get anBNutritionNone =>
      'Conta le abitudini di proteine, calcio, zinco e vitamina D del tuo piano.';

  @override
  String anBPosture(int raw, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days giorni',
      one: '$days giorno',
    );
    return 'Controllo al muro $raw/100, $_temp0 fa';
  }

  @override
  String anBPostureToday(int raw) {
    return 'Controllo al muro $raw/100, oggi';
  }

  @override
  String get anBPostureNone => 'Ancora nessun controllo della postura.';

  @override
  String anBMeasuring(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days giorni',
      one: '$days giorno',
    );
    return 'Ultima misurazione $_temp0 fa';
  }

  @override
  String get anBMeasuringToday => 'Misurato oggi';

  @override
  String get anBMeasuringNone => 'Ancora nessuna misurazione.';

  @override
  String anBGrowth(String v, String e) {
    return '$v all\'anno, tipico alla tua età $e';
  }

  @override
  String get anBGrowthNone =>
      'Servono due misurazioni a circa sei mesi di distanza.';

  @override
  String get anBGrowthAdult =>
      'Le cartilagini di accrescimento di solito si chiudono entro i 21 anni, quindi la velocità di crescita non conta per te.';

  @override
  String anBHeadroom(String cm) {
    return '$cm tra oggi e il tuo potenziale';
  }

  @override
  String get anATraining => 'Inizia l\'allenamento di oggi';

  @override
  String get anAConsistency => 'Completa metà del piano di oggi';

  @override
  String get anASleepLog => 'Registra il sonno di stanotte';

  @override
  String anASleep(String target) {
    return 'Dormi $target h stanotte';
  }

  @override
  String get anAHydrationLog => 'Registra un bicchiere d\'acqua';

  @override
  String anAHydration(String left) {
    return 'Bevi altri $left oggi';
  }

  @override
  String get anAHydrationDone => 'Obiettivo raggiunto. Domani di nuovo';

  @override
  String get anANutrition => 'Spunta le abitudini alimentari di oggi';

  @override
  String get anAPostureFirst => 'Fai il controllo della postura da 1 minuto';

  @override
  String get anAPostureRedo => 'Rifai il controllo della postura';

  @override
  String get anAPostureKeep => 'Mantieni la routine quotidiana di postura';

  @override
  String get anAMeasure => 'Misura la tua altezza ora';

  @override
  String get anAMeasureKeep => 'Misurati di nuovo la prossima settimana';

  @override
  String anAGrowthWait(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days giorni',
      one: '$days giorno',
    );
    return 'Misurati di nuovo tra $_temp0';
  }

  @override
  String get anAGrowth => 'Misurati ogni 2 settimane per seguirla';

  @override
  String get anAHeadroom => 'Guarda il tuo potenziale';

  @override
  String get anPotentialTitle => 'Il tuo potenziale';

  @override
  String get anPotentialLabel => 'Altezza adulta stimata';

  @override
  String anPotentialToGo(String cm) {
    return 'mancano +$cm';
  }

  @override
  String get anPotentialReached => 'Hai raggiunto la tua altezza stimata';

  @override
  String get anPotentialNote =>
      'Lo stesso numero in tutta l\'app. Può solo salire.';

  @override
  String anDreamLine(String h) {
    return 'Il tuo obiettivo: $h';
  }

  @override
  String get anSourcesTitle => 'Da dove arrivano i centimetri';

  @override
  String get anSourcesGenes => 'Geni ed età';

  @override
  String get anSourcesHabits => 'Sonno, cibo, allenamento';

  @override
  String get anSourcesPosture => 'Postura';

  @override
  String get anPctTitle => 'Altezza per la tua età';

  @override
  String anPctValue(int p) {
    return 'Superi il $p% delle persone della tua età';
  }

  @override
  String get anPctBasis => 'Curve di crescita CDC (USA), stessa età e sesso';

  @override
  String get anPctMore => 'Confronto completo';

  @override
  String get anNeedsBasis => 'Calcolato su età, peso e allenamento';

  @override
  String get anCalcium => 'Calcio';

  @override
  String get anVitaminD => 'Vitamina D';

  @override
  String get anMovement => 'Movimento';

  @override
  String get anUnitMin => 'min';

  @override
  String get anUnitHours => 'h';

  @override
  String get anPerDay => 'al giorno';

  @override
  String get anPerNight => 'a notte';

  @override
  String get anUnlockScoreTitle => 'Il tuo punteggio BeTaller completo';

  @override
  String get anUnlockScoreBody =>
      'Il punteggio, i nove segnali dietro e cosa fare dopo.';

  @override
  String get anUnlockSourcesTitle =>
      'Guarda da dove arrivano i tuoi centimetri';

  @override
  String get anUnlockNeedsTitle =>
      'I tuoi fabbisogni giornalieri, calcolati per te';

  @override
  String get anUnlockCta => 'Sblocca';

  @override
  String get anFlowResultTitle => 'Salvato nel tuo grafico';

  @override
  String get anFlowResultBody =>
      'Le tue altezze passate ora sono sulla stessa curva delle misurazioni e del potenziale.';

  @override
  String get anFlowOpenAnalysis => 'Apri la tua analisi';

  @override
  String anTopPct(int p) {
    return 'TOP $p%';
  }

  @override
  String get anNeedsTitle => 'I tuoi fabbisogni giornalieri';

  @override
  String get pgUnlockPro => 'Sblocca con Pro';

  @override
  String get pgPhotosLockedTitle => 'Guarda la tua trasformazione';

  @override
  String get pgPhotosLockedBody =>
      'Salva una foto con la tua altezza ogni due settimane e confronta due foto qualsiasi con un cursore.';

  @override
  String get pgTransformationTitle => 'La tua trasformazione';

  @override
  String get pgHeightChange => 'differenza di altezza';

  @override
  String get pgDaysApart => 'giorni di distanza';

  @override
  String pgCompareMeaningGrew(String delta, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days giorni',
      one: '$days giorno',
    );
    return '$delta tra queste due foto, scattate a $_temp0 di distanza.';
  }

  @override
  String pgCompareMeaningSame(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days giorni',
      one: '$days giorno',
    );
    return 'Stessa altezza, a $_temp0 di distanza. Postura e forma cambiano prima, l\'altezza segue nei mesi.';
  }

  @override
  String get pgModeSlider => 'Cursore';

  @override
  String get pgModeSideBySide => 'Affiancate';

  @override
  String get pgDragToReveal => 'Trascina per confrontare';

  @override
  String get pgOnePhotoTitle => 'La tua foto prima è salvata';

  @override
  String pgOnePhotoBody(String date) {
    return 'Scatta la prossima il $date nella stessa posa per vedere il tuo primo confronto.';
  }

  @override
  String get pgEmptyTitle => 'Inizia la tua trasformazione';

  @override
  String get pgEmptyBody =>
      'Una foto ogni due settimane, stessa posa, stesso posto, con la tua altezza. Tra qualche mese potrai scorrere tra il giorno 1 e oggi.';

  @override
  String get pgTakeFirstPhoto => 'Scatta la tua prima foto';

  @override
  String get pgPhotoDueNow => 'È ora di una nuova foto';

  @override
  String pgNextPhotoOn(String date) {
    return 'Prossima foto $date';
  }

  @override
  String pgDayN(int n) {
    return 'Giorno $n';
  }

  @override
  String get pgNewPhoto => 'Nuova foto';

  @override
  String get pgGuideTitle => 'Stessa posa, ogni volta';

  @override
  String get pgGuideSubtitle =>
      'Le foto si confrontano bene solo se scattate nello stesso modo.';

  @override
  String get pgGuideGhost =>
      'La tua ultima foto si vede in trasparenza. Allineati a quella.';

  @override
  String get pgGuideStep1 => 'Stai a 2 m, telefono all\'altezza del petto';

  @override
  String get pgGuideStep2 =>
      'Di fronte alla fotocamera, piedi uniti, braccia rilassate';

  @override
  String get pgGuideStep3 => 'Stesso posto, stessa luce, abiti aderenti';

  @override
  String get pgGuideDistance => '2 m';

  @override
  String get pgChestHeight => 'altezza del petto';

  @override
  String get pgTakePhoto => 'Scatta foto';

  @override
  String get pgFromGallery => 'Scegli dalla galleria';

  @override
  String get pgChoosePhoto => 'Scegli una foto';

  @override
  String get pgPostureTitle => 'Controllo postura';

  @override
  String get pgPostureLockedTitle => 'Trova i tuoi punti deboli';

  @override
  String get pgPostureLockedBody =>
      'Valuta testa, spalle e zona lombare, ricevi due esercizi per ognuna e segui il punteggio settimana dopo settimana.';

  @override
  String get pgAreaHead => 'Testa';

  @override
  String get pgAreaShoulders => 'Spalle';

  @override
  String get pgAreaLowerBack => 'Zona lombare';

  @override
  String get pgHeadMeaning0 =>
      'La testa è proprio sopra le spalle. Tienila lì con un breve richiamo ogni giorno.';

  @override
  String get pgHeadMeaning1 =>
      'La testa scivola in avanti quando ti rilassi. Molto comune con tanto telefono, e migliora in fretta.';

  @override
  String get pgHeadMeaning2 =>
      'La testa sta davanti alle spalle. Correggi questo per primo: ti fa sembrare più basso in ogni foto.';

  @override
  String get pgShouldersMeaning0 =>
      'Spalle in linea con le orecchie. La parte alta della schiena fa il suo lavoro.';

  @override
  String get pgShouldersMeaning1 =>
      'Spalle un po\' in avanti. Un petto rigido le tira dentro; aprirlo le riporta indietro.';

  @override
  String get pgShouldersMeaning2 =>
      'Spalle arrotondate. La parte alta della schiena si curva in avanti e ti toglie altezza in piedi.';

  @override
  String get pgLowerBackMeaning0 =>
      'Una curva neutra. Fianchi e core tengono la colonna dove deve stare.';

  @override
  String get pgLowerBackMeaning1 =>
      'Zona lombare piatta. Estensione leggera e mobilità riportano la curva naturale.';

  @override
  String get pgLowerBackMeaning2 =>
      'Un arco accentuato. I flessori dell\'anca rigidi inclinano il bacino in avanti; allungarli e un core più forte lo riequilibrano.';

  @override
  String get pgLegacyMeaning =>
      'Salvato da una versione precedente senza queste domande. Rifai il controllo per un consiglio su questa zona.';

  @override
  String get pgHowItWorks => 'Come funziona il controllo';

  @override
  String get pgYourPosture => 'La tua postura';

  @override
  String pgCheckedOn(String date) {
    return 'Fatto il $date';
  }

  @override
  String get pgOutOf100 => 'su 100';

  @override
  String get pgAllAreasGood =>
      'Tutte e tre le zone vanno bene. Mantienile così.';

  @override
  String pgStartWith(String area) {
    return 'Parti da qui: $area';
  }

  @override
  String pgVsLastCheck(String delta) {
    return '$delta dall\'ultimo';
  }

  @override
  String get pgStatusGood => 'Bene';

  @override
  String get pgStatusFair => 'Può migliorare';

  @override
  String get pgStatusFix => 'Da correggere prima';

  @override
  String get pgKeepItWith => 'Per mantenerla';

  @override
  String get pgFixItWith => 'Per correggerla';

  @override
  String get pgRetakeNow => 'È ora del controllo settimanale';

  @override
  String pgRetakeIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Prossimo controllo tra $n giorni',
      one: 'Prossimo controllo domani',
    );
    return '$_temp0';
  }

  @override
  String get pgRetakeBodyDue =>
      'Stesso muro, stesse tre domande. I controlli settimanali mostrano se gli esercizi funzionano.';

  @override
  String pgRetakeBodyWait(String date) {
    return 'Fai gli esercizi qui sopra fino a $date, poi rifai il controllo per vedere se hanno funzionato.';
  }

  @override
  String get pgRetakeCheck => 'Rifai il controllo';

  @override
  String get pgRetakeAnyway => 'Rifai ora';

  @override
  String get pgHistoryTitle => 'I tuoi punteggi';

  @override
  String pgSinceFirst(String delta) {
    return '$delta dal primo';
  }

  @override
  String get pgHistoryOne =>
      'È il tuo primo controllo. Rifallo tra 7 giorni e qui inizia il tuo andamento.';

  @override
  String get pgPostureIntroTitle => 'Com\'è la tua postura?';

  @override
  String get pgPostureIntroBody =>
      'Tre domande contro un muro, circa un minuto. Ottieni un punteggio e due esercizi per ogni punto debole.';

  @override
  String get pgPostureStep1 =>
      'Mettiti con talloni, fianchi e scapole contro un muro.';

  @override
  String get pgPostureStep2 =>
      'Scatta una foto di lato, corpo intero nell\'inquadratura, per poterla rivedere dopo.';

  @override
  String get pgPostureStep3 =>
      'Rispondi sinceramente a tre domande. Il punteggio viene dalle tue risposte.';

  @override
  String get pgPostureStep4 =>
      'Rifallo una volta a settimana, alla stessa ora del giorno.';

  @override
  String get pgStartCheck => 'Inizia il controllo';

  @override
  String pgWeekRange(String start, String end) {
    return 'Dal $start al $end';
  }

  @override
  String get pgGradeGreat => 'Settimana da campione';

  @override
  String get pgGradeGood => 'Settimana solida';

  @override
  String get pgGradeOk => 'Si parte';

  @override
  String get pgGradeStart => 'Un nuovo inizio';

  @override
  String get pgTopWeek => 'Settimana top';

  @override
  String pgVsLastWeek(String delta) {
    return '$delta dalla scorsa settimana';
  }

  @override
  String get pgDaysCompleted => 'giorni con il piano completo';

  @override
  String get pgDayStreak => 'giorni di fila';

  @override
  String pgBestDay(String day) {
    return 'Migliore: $day';
  }

  @override
  String get pgNextWeekFocus => 'Obiettivo della prossima settimana';

  @override
  String pgFocusPlan(int n, int done) {
    return 'Completa tutto il piano per $n giorni. Questa settimana ci sei riuscito $done volte.';
  }

  @override
  String pgFocusWorkouts(int n, int done) {
    return 'Inserisci $n allenamenti. Questa settimana ne hai fatti $done.';
  }

  @override
  String get pgFocusMeasure =>
      'Misura la tua altezza una volta, al mattino, a piedi nudi, nello stesso posto. Così vedi il vero cambiamento.';

  @override
  String pgFocusKeepDay(String day) {
    return 'Tutti gli obiettivi raggiunti. Ora rendi completo anche $day.';
  }

  @override
  String get pgFocusKeep =>
      'Tutti gli obiettivi raggiunti e ogni giorno completo. Stesso piano, stesso ritmo.';

  @override
  String get pgHeightThisWeek => 'Altezza questa settimana';

  @override
  String pgHeightNow(String height) {
    return 'Ora $height';
  }

  @override
  String get pgNoMeasurementWeek => 'Nessuna misurazione questa settimana';

  @override
  String get pgFirstMeasurement => 'La tua prima misurazione';

  @override
  String pgStartedAt(String height) {
    return 'Inizio $height';
  }

  @override
  String pgPotentialAt(String height) {
    return 'Potenziale $height';
  }

  @override
  String pgToPotential(String cm) {
    return 'Mancano $cm al tuo potenziale stimato.';
  }

  @override
  String get pgPotentialReached =>
      'Sei al tuo potenziale stimato. Il lavoro sulla postura può ancora aggiungere a ciò che mostri.';

  @override
  String get pgHabitsToday => 'Registrato oggi';

  @override
  String plWorkoutMeta(int moves, int minutes) {
    return '$moves esercizi · $minutes min';
  }

  @override
  String plDoneCount(int done, int total) {
    return '$done/$total fatti';
  }

  @override
  String get plStartWorkout => 'Inizia l\'allenamento';

  @override
  String get plContinueWorkout => 'Continua l\'allenamento';

  @override
  String get plWorkoutDoneToday => 'Allenamento di oggi fatto';

  @override
  String get plTraining => 'Allenamento';

  @override
  String get plHabits => 'Abitudini quotidiane';

  @override
  String get plRestDayNote =>
      'Giornata leggera: un breve flow di yoga ti tiene sciolto per domani.';

  @override
  String plDoseReps(int sets, int reps) {
    return '$sets x $reps rip.';
  }

  @override
  String plDoseSeconds(int sets, int seconds) {
    return '$sets x $seconds s';
  }

  @override
  String plDoseSecondsSide(int sets, int seconds) {
    return '$sets x $seconds s per lato';
  }

  @override
  String plDoseMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String plHabitProtein(int grams) {
    return '$grams g divisi nei tuoi pasti';
  }

  @override
  String plHabitWater(String liters) {
    return '$liters durante la giornata';
  }

  @override
  String plHabitSleep(String hours) {
    return '$hours h stanotte';
  }

  @override
  String get plYourRoutines => 'Le tue routine';

  @override
  String get plNewRoutine => 'Nuova routine';

  @override
  String get plCustomEmpty =>
      'Crea una routine tutta tua e spuntala qui ogni giorno.';

  @override
  String plDeleteRoutineQ(String name) {
    return 'Eliminare “$name”?';
  }

  @override
  String get plHoldToDelete => 'Tieni premuta una routine per eliminarla.';

  @override
  String plSetOf(int current, int total) {
    return 'Serie $current di $total';
  }

  @override
  String get plRest => 'Riposo';

  @override
  String get plStartSet => 'Inizia la serie';

  @override
  String get plSetDone => 'Serie fatta';

  @override
  String get plSkipRest => 'Salta il riposo';

  @override
  String get plNextMove => 'Esercizio successivo';

  @override
  String get plSkipMove => 'Salta';

  @override
  String plUpNext(String name) {
    return 'Prossimo: $name';
  }

  @override
  String get plLastMove => 'Ultimo esercizio';

  @override
  String get plWorkoutComplete => 'Allenamento completato';

  @override
  String plWorkoutSummary(int moves, int minutes) {
    return '$moves esercizi in circa $minutes min. Ogni sessione conta.';
  }

  @override
  String get plEachSide => 'Ogni lato';

  @override
  String get plMoveDone => 'Esercizio fatto';

  @override
  String plRepsBig(int reps) {
    return '$reps rip.';
  }

  @override
  String get plSessionHint =>
      'Vai al tuo ritmo e tocca fatto quando hai finito.';

  @override
  String plProgramDayOf(int day, int total) {
    return 'Giorno $day di $total';
  }

  @override
  String get plTodayStep => 'Il passo di oggi';

  @override
  String get plTickToComplete =>
      'Spunta ogni esercizio per completare la giornata';

  @override
  String plNextDayTomorrow(int day) {
    return 'Il giorno $day si apre domani. Recuperare fa parte della crescita.';
  }

  @override
  String plNextLevelIn(int days, int level) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days giorni',
      one: '$days giorno',
    );
    return '$_temp0 al livello $level';
  }

  @override
  String get plProgramFinished =>
      'Tutti i 70 giorni fatti. Hai finito il programma.';

  @override
  String plDayCompleteToast(int day) {
    return 'Giorno $day completato';
  }

  @override
  String get plLevelWeek => 'La settimana di questo livello';

  @override
  String get plProgressionTitle => 'Come diventa più dura';

  @override
  String get plNow => 'Ora';

  @override
  String plLevelN(int n) {
    return 'Lv $n';
  }

  @override
  String get plUnlockProgram => 'Sblocca il programma di 70 giorni';

  @override
  String get plProgramPitch =>
      '10 livelli, uno a settimana. Ognuno allunga le tenute, aggiunge salti e una serie al momento giusto.';

  @override
  String plDayLocked(int day) {
    return 'Prima finisci il giorno $day';
  }

  @override
  String plCurrentDay(int day) {
    return 'Giorno $day';
  }

  @override
  String get plTodaysTargets => 'I tuoi obiettivi di oggi';

  @override
  String get plTargetsBasis => 'Calcolati su età, peso e allenamento';

  @override
  String plProteinSplit(int meals, int grams) {
    return '$meals pasti x $grams g';
  }

  @override
  String get plZinc => 'Zinco';

  @override
  String get plMagnesium => 'Magnesio';

  @override
  String get plEnergy => 'Energia';

  @override
  String get plChecklist => 'La tua lista di oggi';

  @override
  String plCheckProtein(int grams) {
    return 'Proteine $grams g';
  }

  @override
  String plCheckCalcium(String mg) {
    return 'Calcio $mg mg';
  }

  @override
  String plCheckVitaminD(String iu) {
    return 'Vitamina D $iu UI';
  }

  @override
  String plCheckWater(String liters) {
    return 'Acqua $liters';
  }

  @override
  String plFromMeals(String amount) {
    return '$amount dai pasti spuntati';
  }

  @override
  String get plVitaminDNote =>
      '15 min di sole di mezzogiorno su braccia e viso, o un integratore approvato dal medico';

  @override
  String plWaterLogged(String liters) {
    return '$liters registrati finora';
  }

  @override
  String get plMealPlan => 'Il tuo piano pasti';

  @override
  String get plMealPlanSub =>
      'Cibi veri, grammi veri, calibrati sui tuoi obiettivi';

  @override
  String get plSnack => 'Spuntino';

  @override
  String plMealSum(int protein, String calcium, String kcal) {
    return '$protein g proteine · $calcium mg calcio · $kcal kcal';
  }

  @override
  String plMealGoal(int grams) {
    return 'obiettivo $grams g';
  }

  @override
  String get plMarkEaten => 'Segna come mangiato';

  @override
  String get plEaten => 'Mangiato';

  @override
  String get plPlanTotal => 'Totale del giorno';

  @override
  String plFillEnergy(String planKcal, String kcal) {
    return 'Questi pasti danno circa $planKcal delle tue $kcal kcal. Completa con frutta, verdura, pane o riso.';
  }

  @override
  String get plWeeklyMenu => 'Menu settimanale';

  @override
  String get plWeeklyMenuSub =>
      'Un piatto diverso ogni giorno, gli stessi obiettivi';

  @override
  String get plUnlockMenu => 'Sblocca tutto il menu settimanale';

  @override
  String get plRecipes => 'Ricette';

  @override
  String get plRecipesSub => 'Piatti veloci ricchi di proteine';

  @override
  String get plNutritionGuide => 'Guida alla nutrizione';

  @override
  String get plNutritionGuideSub => 'Nutrienti, alimenti, integratori';

  @override
  String plPieces(int n) {
    return '$n pz';
  }

  @override
  String get plFoodOats => 'Fiocchi d\'avena';

  @override
  String get plFoodMilk => 'Latte';

  @override
  String get plFoodBanana => 'Banana';

  @override
  String get plFoodWalnuts => 'Noci';

  @override
  String get plFoodGreekYogurt => 'Yogurt greco';

  @override
  String get plFoodYogurt => 'Yogurt bianco';

  @override
  String get plFoodEggs => 'Uova';

  @override
  String get plFoodBread => 'Pane integrale';

  @override
  String get plFoodWhiteCheese => 'Feta';

  @override
  String get plFoodHardCheese => 'Formaggio stagionato';

  @override
  String get plFoodSalad => 'Insalata di pomodori e cetrioli';

  @override
  String get plFoodOrange => 'Arancia';

  @override
  String get plFoodPeanutButter => 'Burro di arachidi';

  @override
  String get plFoodSpinach => 'Spinaci';

  @override
  String get plFoodCottageCheese => 'Fiocchi di latte';

  @override
  String get plFoodChicken => 'Petto di pollo';

  @override
  String get plFoodBulgur => 'Bulgur';

  @override
  String get plFoodAyran => 'Ayran (bevanda allo yogurt)';

  @override
  String get plFoodTuna => 'Tonno in scatola';

  @override
  String get plFoodPasta => 'Pasta';

  @override
  String get plFoodBeef => 'Manzo magro';

  @override
  String get plFoodRice => 'Riso';

  @override
  String get plFoodChickpeas => 'Ceci';

  @override
  String get plFoodSalmon => 'Salmone';

  @override
  String get plFoodBroccoli => 'Broccoli';

  @override
  String get plFoodPotato => 'Patate';

  @override
  String get plFoodLentils => 'Lenticchie';

  @override
  String get plFoodSardines => 'Sardine';

  @override
  String get plFoodAlmonds => 'Mandorle';

  @override
  String get plFoodKefir => 'Kefir';

  @override
  String get plFoodPumpkinSeeds => 'Semi di zucca';

  @override
  String get wtCoffee => 'Caffè';

  @override
  String get wtTea => 'Tè';

  @override
  String get wtCola => 'Cola';

  @override
  String get wtEnergyDrink => 'Energy';

  @override
  String get crCustomBadge => 'Personale';

  @override
  String get crNameHint => 'es. Stretching energetico del mattino';

  @override
  String get crDoseHint => 'es. 3x10 ripetizioni o 3x30 secondi';

  @override
  String get paywallLifetime => 'A vita';

  @override
  String paywallOnce(String price) {
    return '$price una tantum';
  }

  @override
  String get paywallLifetimeBadge => 'Nessun abbonamento';

  @override
  String get paywallLifetimeDisclaimer =>
      'Pagamento unico · nessun abbonamento, nessun rinnovo';

  @override
  String get pwSlidePotentialTitle => 'Scopri il tuo potenziale';

  @override
  String get pwSlidePotentialCaption =>
      'Calcolato dalla tua età, dalla tua altezza e da quella dei tuoi genitori.';

  @override
  String get pwSlideTodayTitle => 'Un piano per ogni giorno';

  @override
  String get pwSlideTodayCaption =>
      'Brevi allenamenti quotidiani con guide video.';

  @override
  String get pwSlideProgramTitle => '70 giorni, 10 livelli';

  @override
  String get pwSlideProgramCaption =>
      'Ogni settimana gli esercizi diventano un po\' più duri.';

  @override
  String get pwSlideNutritionTitle => 'Mangia per crescere';

  @override
  String get pwSlideNutritionCaption =>
      'I tuoi obiettivi giornalieri di proteine, calcio e vitamina D.';

  @override
  String get pwSlideChartTitle => 'Guarda salire la tua curva';

  @override
  String get pwSlideChartCaption =>
      'Ogni misurazione si aggiunge al percorso verso il tuo potenziale.';

  @override
  String get pwSlideScoreTitle => 'Un punteggio per le tue abitudini';

  @override
  String get pwSlideScoreCaption =>
      'Scopri quale abitudine migliorare per prima.';

  @override
  String get pwSlidePostureTitle => 'Raddrizza la schiena da oggi';

  @override
  String get pwSlidePostureCaption =>
      'Un rapido check della postura e gli esercizi per correggerla.';

  @override
  String get pwExample => 'Esempio';

  @override
  String pwYouLine(String now, String potential) {
    return 'Tu: $now → potenziale $potential';
  }

  @override
  String pwExampleLine(String now, String potential) {
    return 'Esempio: $now → potenziale $potential';
  }

  @override
  String get tv3NewEyebrow => 'Novità';

  @override
  String get tv3NewTitle => 'BeTaller ha un grande aggiornamento';

  @override
  String get tv3NewDesc =>
      'Nuovo piano, nuovo programma, nuovo look. Ecco le novità.';

  @override
  String get tv3PotentialTitle => 'Ecco il tuo potenziale';

  @override
  String get tv3PotentialDesc =>
      'La tua altezza di oggi accanto a quella che puoi raggiungere. Il piano colma la distanza.';

  @override
  String get tv3TodayTitle => 'Il tuo piano di oggi';

  @override
  String tv3TodayDesc(String button) {
    return 'Un allenamento breve pensato per oggi. Tocca $button e seguilo passo per passo.';
  }

  @override
  String get tv3ProgramTitle => '70 giorni di disciplina';

  @override
  String get tv3ProgramDesc =>
      'Un passo al giorno lungo 10 livelli. Ogni giorno parte da quello prima.';

  @override
  String get tv3NutritionTitle => 'I tuoi obiettivi del giorno';

  @override
  String get tv3NutritionDesc =>
      'Proteine, calcio, vitamina D e acqua, calcolati per il tuo corpo.';

  @override
  String get tv3ChartTitle => 'Guarda la tua curva';

  @override
  String get tv3ChartDesc =>
      'Misurati ogni una o due settimane e guarda la linea salire verso il tuo potenziale.';

  @override
  String get tv3ScoreTitle => 'Il tuo punteggio BeTaller';

  @override
  String get tv3ScoreDesc =>
      'Un numero per capire come stai andando. Migliora prima l\'area più debole.';

  @override
  String get tv3Next => 'Avanti';

  @override
  String get tv3ShowMe => 'Fammi vedere';

  @override
  String get tv3Done => 'Andiamo';

  @override
  String get obWhyTitle => 'Perché vuoi crescere in altezza?';

  @override
  String get obWhySubtitle =>
      'Scegli tutto ciò che vale per te. Il tuo piano parte dal tuo motivo.';

  @override
  String get obWhyConfidence => 'Avere più fiducia in me';

  @override
  String get obWhyImpression => 'Fare una prima impressione migliore';

  @override
  String get obWhySports => 'Andare meglio nello sport';

  @override
  String get obWhyClothes => 'Vestiti che cadono meglio';

  @override
  String get obWhyPhotos => 'Venire meglio in foto';

  @override
  String get obWhyPotential => 'Voglio solo conoscere il mio potenziale';

  @override
  String get obTriedTitle => 'Hai già provato altre app per l\'altezza?';

  @override
  String get obTriedSubtitle =>
      'Non c\'è una risposta sbagliata. Ci aiuta a mostrarti cosa cambia qui.';

  @override
  String get obTriedStopped => 'Sì, ma ho smesso';

  @override
  String get obTriedStill => 'Sì, ne uso ancora una';

  @override
  String get obTriedFirst => 'No, è la prima';

  @override
  String get obTriedStoppedTitle => 'Un numero da solo non ti fa andare avanti';

  @override
  String get obTriedStoppedBody =>
      'Quasi tutte le app ti danno un numero. BeTaller lo trasforma in un piano giornaliero da spuntare, con promemoria ai tuoi orari.';

  @override
  String get obTriedStillTitle => 'Tieni quello che funziona per te';

  @override
  String get obTriedStillBody =>
      'BeTaller aggiunge la parte quotidiana: un piano costruito sulle tue risposte, da spuntare un passo alla volta.';

  @override
  String get obTriedFirstTitle => 'Un buon punto di partenza';

  @override
  String get obTriedFirstBody =>
      'Qui non avrai solo un numero. BeTaller trasforma le tue risposte in un piano giornaliero da spuntare.';

  @override
  String get obTriedCardTitle => 'Cosa spunti ogni giorno';

  @override
  String get obTriedItem1 =>
      'Un allenamento breve, scelto per la tua settimana';

  @override
  String get obTriedItem2 => 'Il tuo obiettivo di proteine';

  @override
  String get obTriedItem3 => 'A letto in orario';

  @override
  String get obBlockTitle => 'Cosa ti frena?';

  @override
  String get obBlockSubtitle =>
      'Scegli tutto ciò che vale per te. Il tuo piano ne tiene conto.';

  @override
  String get obBlockForget => 'Me ne dimentico';

  @override
  String get obBlockTime => 'Poco tempo';

  @override
  String get obBlockExercises => 'Non so quali esercizi fare';

  @override
  String get obBlockMotivation => 'Perdo la motivazione';

  @override
  String get obBlockBedtime => 'Vado a letto tardi';

  @override
  String get obBlockMeals => 'Salto i pasti';

  @override
  String get obFirstTitle =>
      'Con qualche centimetro in più, cosa fai per prima cosa?';

  @override
  String get obFirstSubtitle => 'Immaginalo. È verso questo che stai andando.';

  @override
  String get obFirstWardrobe => 'Rinnovare il guardaroba';

  @override
  String get obFirstMuscle => 'Mettere su muscoli';

  @override
  String get obFirstPhotos => 'Postare più foto';

  @override
  String get obFirstTeam => 'Fare un provino per una squadra';

  @override
  String get obFirstFeelGood => 'Niente di speciale, solo sentirmi bene';

  @override
  String get obBuiltChip => 'Fatto per te';

  @override
  String get obBuiltTitle => 'Il tuo piano, costruito su di te';

  @override
  String get obBuiltReason => 'Il tuo motivo';

  @override
  String get obBuiltGoal => 'Obiettivo';

  @override
  String get obBuiltWhen => 'Quando ci arrivi';

  @override
  String get obBuiltBlockers => 'Cosa ti frena, e come lo risolviamo';

  @override
  String get obFixForget => 'Promemoria agli orari che hai scelto';

  @override
  String get obFixTime => 'Sessioni brevi, quasi tutte di circa 15 minuti';

  @override
  String get obFixExercises => 'Esercizi guidati da video, passo dopo passo';

  @override
  String get obFixMotivation => 'Serie e livelli che ti tengono in movimento';

  @override
  String get obFixBedtime =>
      'Un obiettivo di sonno e un promemoria prima di dormire';

  @override
  String get obFixMeals => 'Un obiettivo di proteine e un piano dei pasti';

  @override
  String get obNotifTitle => 'BeTaller ti avvisa quando conta';

  @override
  String get obNotifSubtitle =>
      'Sugli orari che ci hai dato. Puoi cambiarli quando vuoi.';

  @override
  String get obNotifWorkout => 'Allenamento';

  @override
  String obNotifWorkoutDetail(String time) {
    return '30 min prima dell\'allenamento delle $time';
  }

  @override
  String get obNotifMeal => 'Pasto e proteine';

  @override
  String obNotifMealDetail(String time) {
    return 'Al pasto delle $time';
  }

  @override
  String get obNotifWater => 'Acqua';

  @override
  String get obNotifWaterDetail => 'Una pausa acqua nel pomeriggio';

  @override
  String get obNotifSleep => 'Preparati a dormire';

  @override
  String obNotifSleepDetail(String time) {
    return 'Un\'ora prima di andare a letto alle $time';
  }

  @override
  String get obNotifAllow => 'Attiva i promemoria';

  @override
  String get obNotifNotNow => 'Non ora';

  @override
  String get obNotifNow => 'ora';

  @override
  String get ftOneFree => '1 gratis';

  @override
  String get ftFreeToday => 'Gratis oggi';

  @override
  String get ftContinuePro => 'Continua con Pro';

  @override
  String get ftNotNow => 'Non ora';

  @override
  String get ftOutWorkoutTitle => 'Hai usato il tuo allenamento gratis';

  @override
  String get ftOutWorkoutBody =>
      'Mantieni la tua serie con Pro: un allenamento guidato ogni giorno, ogni esercizio cronometrato per te.';

  @override
  String get ftOutDayTitle => 'Il tuo primo giorno gratis è finito';

  @override
  String get ftOutDayBody =>
      'Il tuo piano, i tuoi obiettivi e i tuoi progressi restano qui da leggere. Mantieni la tua serie con Pro: spunta il piano e registra acqua e sonno ogni giorno.';

  @override
  String get ftOutPostureTitle =>
      'Hai usato il tuo controllo della postura gratis';

  @override
  String get ftOutPostureBody =>
      'Il tuo risultato resta qui. Ricontrolla ogni settimana con Pro e guarda la tua postura migliorare.';

  @override
  String get ftOutPhotosTitle => 'Hai usato il tuo confronto foto gratis';

  @override
  String get ftOutPhotosBody =>
      'Quella coppia resta tua. Aggiungi altre foto e confrontane due a scelta con Pro.';

  @override
  String get ftOutReportTitle => 'Hai usato il tuo report settimanale gratis';

  @override
  String get ftOutReportBody =>
      'Ricevi il report completo ogni settimana con Pro: ogni giorno valutato, i tuoi obiettivi e una cosa da migliorare.';

  @override
  String get ftOutScoreTitle =>
      'Hai visto il dettaglio gratis del tuo punteggio';

  @override
  String get ftOutScoreBody =>
      'Il tuo punteggio resta visibile. Guarda ogni giorno con Pro da cosa è fatto e cosa fare dopo.';

  @override
  String get ftOutArticleTitle => 'Hai letto il tuo articolo gratis';

  @override
  String get ftOutArticleBody =>
      'Quell\'articolo resta aperto per te. Leggi tutta la biblioteca con Pro.';

  @override
  String get ftWhyWorkout => 'Gli allenamenti guidati fanno parte di Pro';

  @override
  String get ftWhyPlan => 'Spuntare il tuo piano fa parte di Pro';

  @override
  String get ftWhyProgram => 'Il programma di 70 giorni fa parte di Pro';

  @override
  String get ftWhyWater => 'Registrare l\'acqua ogni giorno fa parte di Pro';

  @override
  String get ftWhySleep => 'Registrare il sonno ogni giorno fa parte di Pro';

  @override
  String get ftWhyNutrition =>
      'Il tuo piano alimentare quotidiano fa parte di Pro';

  @override
  String get ftWhyPosture =>
      'I controlli della postura settimanali fanno parte di Pro';

  @override
  String get ftWhyPhotos => 'I confronti foto fanno parte di Pro';

  @override
  String get ftWhyReport => 'Il tuo report settimanale fa parte di Pro';

  @override
  String get ftWhyScore => 'Il dettaglio del tuo punteggio fa parte di Pro';

  @override
  String get ftWhyArticle => 'Tutta la biblioteca fa parte di Pro';

  @override
  String get ftPlanLocked =>
      'Il tuo piano resta qui da leggere. Spuntarlo fa parte di Pro.';

  @override
  String get ftNutritionLocked =>
      'I tuoi obiettivi e i pasti restano qui da leggere. Spuntarli fa parte di Pro.';

  @override
  String get ftPreviewTag => 'Anteprima';

  @override
  String get ftPreviewTitle => 'Questa era la tua anteprima';

  @override
  String get ftPreviewBody =>
      'Il resto di questo allenamento fa parte di Pro. Ecco cosa viene dopo:';

  @override
  String get ftFreeWorkoutUsed =>
      'Questo era il tuo allenamento guidato gratis. Con Pro ne hai uno ogni giorno.';

  @override
  String get ftScoreLockedTitle => 'Da cosa è fatto il tuo punteggio';

  @override
  String get ftScoreLockedBody =>
      'Ogni parte del tuo punteggio, su cosa si basa e la prossima cosa da fare.';

  @override
  String get ftReportLockedTitle => 'La tua settimana completa';

  @override
  String get ftReportLockedBody =>
      'Ogni giorno valutato sul tuo piano, i tuoi obiettivi, la tua altezza e un obiettivo per la prossima settimana.';

  @override
  String get ftPhotosLockedTitle => 'Confronta queste due';

  @override
  String get ftPhotosLockedBody =>
      'Hai usato il confronto gratis. Con Pro scorri tra due foto qualsiasi.';

  @override
  String get ftArticleFreeLine =>
      'Il tuo primo articolo è gratis. Scegli quello che vuoi.';

  @override
  String get plFinishWorkout => 'Termina';

  @override
  String get obTriedMostApps => 'Quasi tutte le app';

  @override
  String get obTriedThatsIt => 'Un numero, e basta.';

  @override
  String get obTriedPlanLabel => 'La tua giornata con BeTaller';

  @override
  String get obTriedProteinSub => 'Diviso tra i tuoi pasti';

  @override
  String get obTriedSleepSub => 'Un promemoria prima di dormire';

  @override
  String get obTriedFeatVideo => 'Esercizi con video';

  @override
  String get obTriedFeatReminders => 'Promemoria ai tuoi orari';

  @override
  String get obTriedFeatStreaks => 'Serie e livelli';

  @override
  String get obBedtimeUnknown => 'Non lo so, varia';

  @override
  String obBedtimeUnknownHint(String time) {
    return 'Ti suggeriamo le $time, in base al sonno che ti serve alla tua età. Puoi cambiarlo quando vuoi.';
  }

  @override
  String get obWorkoutTimeUnknown => 'Non lo so, non ho un orario fisso';

  @override
  String obWorkoutTimeUnknownHint(String time) {
    return 'Per ora usiamo le $time. Puoi cambiarlo quando vuoi.';
  }

  @override
  String obNotifSleepDetailSuggested(String time) {
    return 'Suggerimento: a letto verso le $time. Cambialo quando vuoi.';
  }

  @override
  String obNotifWorkoutDetailSuggested(String time) {
    return 'Suggerimento: allenamento verso le $time. Cambialo quando vuoi.';
  }

  @override
  String get obNotifSubtitleSuggested =>
      'In base ai tuoi orari, con un suggerimento dove non lo sapevi. Puoi cambiarli quando vuoi.';

  @override
  String get plFoodBrownRice => 'Riso integrale';

  @override
  String get unitHeightTitle => 'Unità di altezza';

  @override
  String get unitWeightTitle => 'Unità di peso';

  @override
  String get unitWaterTitle => 'Unità per l\'acqua';

  @override
  String get unitOptCm => 'Centimetri';

  @override
  String get unitOptFtIn => 'Piedi e pollici';

  @override
  String get unitOptKg => 'Chilogrammi';

  @override
  String get unitOptLb => 'Libbre';

  @override
  String get unitOptStLb => 'Stone e libbre';

  @override
  String get unitOptLiters => 'Litri';

  @override
  String get unitOptFlOz => 'Once liquide';

  @override
  String achieveGrowthImp(String amount) {
    return '$amount di crescita';
  }

  @override
  String achieveGrowthImpDesc(String amount) {
    return 'Registra $amount di crescita totale';
  }

  @override
  String get postureBenefitIn =>
      'Testa, spalle e zona lombare. Stare dritto mostra fino a circa 1 pollice in più della tua altezza reale.';

  @override
  String get notifPostureBodyIn =>
      'Schiena dritta, spalle indietro. Una buona postura = circa 1 pollice!';

  @override
  String get painPostureDescIn =>
      'Una postura corretta può aggiungere istantaneamente fino a circa 1 pollice. La routine posturale quotidiana di BeTaller la stabilizza in poche settimane.';

  @override
  String get routinePostureDescIn =>
      'Tieni la schiena dritta, spalle indietro. Controlla ogni ora. Buona postura = circa 1 pollice di differenza.';

  @override
  String get sciPostureCheckIn =>
      'Una postura corretta può farti sembrare subito circa 1 pollice più alto e protegge la colonna dalla compressione';

  @override
  String get routineProteinDescLb =>
      'Uova, pollo, pesce, latticini. Almeno 0,7 g di proteine per lb di peso corporeo al giorno.';

  @override
  String pwPersonalTitle(String height) {
    return 'Il tuo piano per arrivare a $height è pronto';
  }

  @override
  String get pwPersonalEstimate =>
      'Potenziale stimato dalle tue risposte, non una garanzia';

  @override
  String pwPersonalReason(String reason) {
    return 'Il tuo motivo: $reason';
  }

  @override
  String pwPersonalBedtime(String time) {
    return 'Un promemoria prima di andare a letto alle $time';
  }

  @override
  String get obParentUnknown => 'Non lo so';

  @override
  String get obParentUnknownHint =>
      'Useremo l\'altezza media di un adulto. È meno preciso, e puoi aggiungerla nel profilo quando vuoi.';

  @override
  String get obEthnicityWhy =>
      'Serve solo a stimare l\'altezza del genitore che non conosci.';

  @override
  String get resultNoParentNote =>
      'Stimato senza l\'altezza di un genitore, quindi meno preciso. Aggiungila nel profilo quando vuoi.';

  @override
  String get resultNoParentsNote =>
      'Stimato senza l\'altezza dei tuoi genitori, quindi meno preciso. Aggiungile nel profilo quando vuoi.';

  @override
  String get resultFootnoteEstimated =>
      'Stima basata sulle curve di crescita e sulle altezze medie degli adulti. Non è un parere medico.';

  @override
  String get obBudgetChip => 'PREZZO GIUSTO';

  @override
  String get obBudgetTitle =>
      'BeTaller ha un prezzo pensato per ogni ragazzo che vuole crescere';

  @override
  String get obBudgetDesc =>
      'La tua altezza non dovrebbe dipendere da quanti soldi hai. Per questo il prezzo è fissato paese per paese.';

  @override
  String obBudgetWeek(String price) {
    return 'Una settimana di Pro qui: $price';
  }

  @override
  String get obBudgetLocalTitle => 'Prezzo per il tuo paese';

  @override
  String get obBudgetLocalDesc =>
      'Non convertito dal dollaro: pensato per i budget di dove vivi.';

  @override
  String get obBudgetWeekTitle => 'Inizia con una sola settimana';

  @override
  String get obBudgetWeekDesc =>
      'Nessun grosso pagamento iniziale. Annulla quando vuoi nelle impostazioni dell\'ID Apple.';

  @override
  String get obBudgetAllTitle => 'Tutto in un unico piano';

  @override
  String get obBudgetAllDesc =>
      'Allenamenti, sonno, alimentazione, postura e report dei progressi.';

  @override
  String get obRateTitle => 'BeTaller è nato per aiutarti davvero';

  @override
  String get obRateDesc =>
      'Se ti sono piaciute la nostra attenzione personale e la nostra onestà, saremmo felicissimi se ci valutassi.';

  @override
  String get obRateCta => 'Valuta BeTaller';

  @override
  String get obRateLater => 'Magari dopo';

  @override
  String paywallStartTrial(String days) {
    return 'Inizia $days giorni gratis';
  }

  @override
  String obBudgetTrial(String days) {
    return 'Oppure provalo gratis per $days giorni.';
  }

  @override
  String get obNameTitle => 'Come ti chiamiamo?';

  @override
  String get obNameSubtitle =>
      'Facoltativo. Lo useremo nel tuo piano e nei promemoria.';

  @override
  String get obNameHint => 'Il tuo nome';

  @override
  String get nWb1Title => 'Ieri hai saltato';

  @override
  String nWb1Body(String height) {
    return 'Il tuo piano da $height è ancora lì. Bastano 10 minuti per rimediare.';
  }

  @override
  String get nWb2Title => 'Hai mollato con la tua altezza?';

  @override
  String get nWb2Body => 'Il tuo piano dice che non hai ancora finito.';

  @override
  String nWb3Title(String gain) {
    return 'E i tuoi $gain?';
  }

  @override
  String get nWb3Body =>
      'È la parte della stima che dipende dalle tue abitudini.';

  @override
  String nWb5Title(String name) {
    return '$name, il tuo grafico è piatto';
  }

  @override
  String get nWb5TitleNoName => 'Il tuo grafico è piatto';

  @override
  String get nWb5Body => 'Nessuna misurazione da 5 giorni. A che punto sei?';

  @override
  String get nWb7Title => 'Una settimana andata';

  @override
  String get nWb7Body =>
      'I tuoi amici questa settimana non hanno smesso di crescere. E tu?';

  @override
  String get nWb10Title => 'La tua stima potrebbe essere cambiata';

  @override
  String get nWb10Body => 'Misurati una volta e guarda il nuovo numero.';

  @override
  String nWb14Title(String height) {
    return 'Ancora $height?';
  }

  @override
  String get nWb14Body =>
      'Due settimane dall\'ultima misurazione. Misurati e scoprilo.';

  @override
  String get nWb21Title => 'Vuoi ancora il tuo piano?';

  @override
  String get nWb21Body => 'È salvato. Un tocco e riparti.';

  @override
  String nWb30Title(String name) {
    return 'Ultimo messaggio, $name';
  }

  @override
  String get nWb30TitleNoName => 'Ultimo messaggio';

  @override
  String get nWb30Body => 'I tuoi dati sono ancora salvati. Torna quando vuoi.';

  @override
  String nTrainHookTitle(int minutes) {
    return '$minutes minuti ti separano dal piano di oggi';
  }

  @override
  String get nWaterHookTitle => 'Hai bevuto acqua oggi?';

  @override
  String nWaterHookBody(String liters) {
    return '$liters oggi. Ora un bicchiere.';
  }

  @override
  String nProteinHookTitle(int grams) {
    return '$grams g di proteine oggi. Hai iniziato?';
  }

  @override
  String nSleepHookTitle(String name) {
    return 'Molla il telefono, $name';
  }

  @override
  String get nSleepHookTitleNoName => 'Molla il telefono';

  @override
  String get nMeasureHookTitle => 'Hai guadagnato centimetri questa settimana?';

  @override
  String get nMeasureHookBody => 'Misurati al mattino e scoprilo.';

  @override
  String nStreakHookTitle(int streak) {
    return 'La tua serie di $streak giorni muore stanotte';
  }

  @override
  String get nStreakHookBody => 'Basta una routine per salvarla.';

  @override
  String get nPostureHookTitle => 'Controlla subito la schiena';

  @override
  String get nPostureHookBody => 'Spalle indietro, mento dritto.';

  @override
  String hkReturn(int days) {
    return 'Mancavi da $days giorni. Vediamo cosa è cambiato.';
  }

  @override
  String hkHabits(String gain) {
    return '$gain della tua stima dipende dalle tue abitudini';
  }

  @override
  String hkStreakDay(int day) {
    return 'Giorno $day. Ora la tua serie è più difficile da spezzare.';
  }

  @override
  String get hkPredictionUpdated =>
      'La tua stima è appena cambiata. Tocca per vederla.';

  @override
  String get hkMeasureDue =>
      'Il tuo grafico aspetta la misurazione di questa settimana';

  @override
  String get hkLeaveTitle => 'Il tuo piano è pronto. Esci senza aprirlo?';

  @override
  String get hkLeaveOpen => 'Vedi il mio piano';

  @override
  String get rsLockedSubtitle =>
      'Abbiamo calcolato quanto potresti diventare alto. Il tuo numero è bloccato qui sotto.';

  @override
  String get rsUnlock => 'Sblocca il mio risultato';

  @override
  String get rsPaywallHeadline => 'Il tuo numero è pronto. Lo apriamo?';

  @override
  String get rsLockedChart => 'Scopri dove stai andando';

  @override
  String get rsLineHeight => 'La tua altezza da adulto';

  @override
  String get rsLineGrowth => 'Quanto ti resta da crescere';

  @override
  String get rsLineRank => 'La tua posizione tra i coetanei';

  @override
  String get rsProgressTitle => 'Le tue serie e i progressi';

  @override
  String get rsStageStart => 'Inizio';

  @override
  String get rsStageNow => 'Più forte';

  @override
  String get rsStagePeak => 'Massima forza';

  @override
  String get rsLevelLine => 'Serie, progressi e forza';

  @override
  String get pwBuyWeekly => 'Inizia il piano settimanale';

  @override
  String get pwBuyMonthly => 'Inizia il piano mensile';

  @override
  String get pwBuyLifetime => 'Acquista a vita';

  @override
  String get obGenderSub =>
      'La crescita segue una curva diversa nei ragazzi e nelle ragazze.';

  @override
  String get obBirthSub =>
      'Bastano mese e anno. Così capiamo a che punto sei della crescita.';

  @override
  String obAgeLine(int age) {
    return 'Hai $age anni';
  }

  @override
  String get obAgeReplyGrowing =>
      'Sei nell\'età della crescita. È proprio questo il periodo in cui cresceremo insieme!';

  @override
  String get obAgeReplyLate =>
      'A quest\'età la crescita rallenta, ma non si ferma per tutti nello stesso momento. Tra poco calcoliamo la tua.';

  @override
  String get obAgeReplyAdult =>
      'A quest\'età le ossa non si allungano quasi più. Il tuo piano punta sulla postura: lì recuperi i centimetri persi con la schiena curva.';

  @override
  String get obHwSub => 'La stima parte dalla tua altezza di oggi.';

  @override
  String get obFootSub =>
      'I piedi crescono prima del resto del corpo, quindi il tuo numero dice qualcosa su dove sei.';

  @override
  String obFootLength(String length) {
    return 'Circa $length';
  }

  @override
  String get obWorkoutSub =>
      'Da qui impostiamo i tuoi obiettivi di proteine e calorie.';

  @override
  String obNameNotif(String name) {
    return '$name, il piano di oggi è pronto';
  }

  @override
  String get obNameNotifAnon => 'Il piano di oggi è pronto';

  @override
  String get obNameNotifBody => 'Pochi esercizi, circa 15 minuti.';

  @override
  String get obNamePreviewLabel => 'I tuoi promemoria saranno così';

  @override
  String get obReplyTriedStopped =>
      'Allora possiamo prometterti che BeTaller non lo mollerai!';

  @override
  String get obReplyTriedStill =>
      'Allora vedrai presto la differenza. Oltre al numero, BeTaller ti dà un piano da spuntare ogni giorno.';

  @override
  String get obReplyTriedFirst =>
      'Allora un vero benvenuto! Hai fatto una delle scelte migliori nel tuo percorso per crescere in altezza.';

  @override
  String get obReplyWhyConfidence =>
      'Chi sta dritto sembra più alto e più a suo agio. La postura è la prima cosa su cui lavora il tuo piano.';

  @override
  String get obReplyWhyImpression =>
      'Gran parte della prima impressione dipende da come stai in piedi. Ci lavoriamo dalla prima settimana.';

  @override
  String get obReplyWhySports =>
      'Stretching e sospensioni aiutano anche in campo. Nel tuo piano ci sono entrambi.';

  @override
  String get obReplyWhyClothes =>
      'Gli stessi vestiti cadono in modo diverso su una schiena dritta. Partiamo da lì.';

  @override
  String get obReplyWhyPhotos =>
      'In foto è la postura a cambiare di più la tua altezza. Nell\'app puoi anche confrontare le foto del prima e del dopo.';

  @override
  String get obReplyWhyPotential =>
      'Va bene. Ancora qualche domanda e calcoliamo il tuo potenziale.';

  @override
  String get obReplyWorkoutLow =>
      'Nessun problema. Il tuo piano parte con sessioni brevi, quasi tutte di circa 15 minuti.';

  @override
  String get obReplyWorkoutMid =>
      'Buon ritmo. Con questo passo il piano ci starà senza fatica.';

  @override
  String get obReplyWorkoutHigh =>
      'Ti alleni molto. Alziamo di conseguenza il tuo obiettivo di proteine.';

  @override
  String get obReplyFirstWardrobe =>
      'Puoi già iniziare a pensare alla nuova lunghezza dei pantaloni.';

  @override
  String get obReplyFirstMuscle =>
      'Gli esercizi del tuo piano preparano il terreno anche per questo.';

  @override
  String get obReplyFirstPhotos =>
      'Scatta una foto il primo giorno. Più avanti ti piacerà metterle una accanto all\'altra.';

  @override
  String get obReplyFirstTeam =>
      'Imposteremo i promemoria per farti mantenere il ritmo fino alle selezioni.';

  @override
  String get obReplyFirstFeelGood => 'Non c\'è motivo più solido.';

  @override
  String get obDayTitle => 'Ecco una giornata con BeTaller';

  @override
  String get obDayBody =>
      'Costruita con quello che ci hai detto finora. Spunti man mano che procedi.';

  @override
  String obDayProtein(int grams) {
    return '$grams g di proteine';
  }

  @override
  String get obDayProteinSub => 'Il tuo primo pasto è pronto';

  @override
  String obDaySleep(String time) {
    return 'Il tuo promemoria sonno delle $time';
  }

  @override
  String get obDaySleepSub =>
      'Il promemoria che fa andare avanti la tua avventura';

  @override
  String get obParentsSub =>
      'Gran parte della tua altezza viene dai tuoi genitori. Questi due numeri sono la base della stima.';

  @override
  String get obSleepSub =>
      'La maggior parte dell\'ormone della crescita viene rilasciata nel sonno profondo.';

  @override
  String obDreamDelta(String delta) {
    return '$delta in più della tua altezza di oggi';
  }

  @override
  String get obEthnicitySubAll =>
      'L\'altezza media degli adulti cambia di qualche centimetro in base all\'origine.';

  @override
  String obEthReplyHigh(String avg) {
    return 'Gli adulti di questa origine sono alti in media $avg, sopra la media mondiale. Il tuo potenziale è molto alto!';
  }

  @override
  String obEthReplyMid(String avg) {
    return 'Gli adulti di questa origine sono alti in media circa $avg. Il tuo potenziale è alto e con buone abitudini puoi superare la media.';
  }

  @override
  String obEthReplyRising(String avg) {
    return 'Gli adulti di questa origine sono alti in media circa $avg, e il dato sale in fretta nelle ultime generazioni. Il tuo potenziale può essere più alto di quanto pensi.';
  }

  @override
  String get obEthReplyNoAnswer =>
      'Nessun problema. Calcoliamo dai tuoi genitori e dalle tue misurazioni.';

  @override
  String obEthAbove(String avg, String you) {
    return 'Gli adulti di questa origine sono alti in media $avg. Tu sei già $you, sopra la media!';
  }

  @override
  String obEthNear(String avg, String you) {
    return 'Gli adulti di questa origine sono alti in media $avg. Con $you sei proprio nella media, e l\'obiettivo è superarla.';
  }

  @override
  String obEthBelowYoung(String avg, String you) {
    return 'Gli adulti di questa origine sono alti in media $avg. Tu sei $you e sei ancora in età di crescita, quindi hai tempo per superarla.';
  }

  @override
  String obEthBelowAdult(String avg, String you) {
    return 'Gli adulti di questa origine sono alti in media $avg. Tu sei $you, e la postura può colmare parte di questa differenza.';
  }

  @override
  String get obMealsUnknown => 'Non so bene gli orari';

  @override
  String get obMealsUnknownReply =>
      'Nessun problema, abbiamo creato un piano orario solo per te.';

  @override
  String get obUnknownPlanned =>
      'Nessun problema, lo pianifichiamo noi per te. Puoi cambiarlo quando vuoi.';

  @override
  String get obReplyWeCalc =>
      'Non preoccuparti, questo lo calcoliamo già noi per te.';

  @override
  String get obGoalDaysTitle =>
      'Entro quando vorresti davvero vedere la tua crescita?';

  @override
  String get obGoalDaysSub => 'Diamo una scadenza al tuo obiettivo.';

  @override
  String obGoalDaysN(int n) {
    return '$n giorni';
  }

  @override
  String get obGoalYear => 'Entro 1 anno';

  @override
  String get obGoalOpen => 'Tutto quello che posso crescere';

  @override
  String get obReplyGoal90 =>
      '90 giorni sono un buon periodo perché postura e abitudini si consolidino. Il primo cambiamento lo vedrai nel tuo modo di stare in piedi.';

  @override
  String get obReplyGoal120 =>
      'In 120 giorni le abitudini sono consolidate. Seguiremo insieme le tue misurazioni per tutto il percorso.';

  @override
  String get obReplyGoal180 =>
      'Sei mesi sono un periodo realistico per vedere la crescita sul metro.';

  @override
  String get obReplyGoal365 =>
      'Un anno è il piano più solido. Crescere richiede pazienza, e noi siamo con te ogni giorno.';

  @override
  String get obReplyGoalOpen =>
      'È il modo giusto di vederla. Fin dove il tuo corpo lo permette, e noi siamo con te ogni giorno.';

  @override
  String get tv4TrackTitle => 'Acqua e sonno con un tocco';

  @override
  String get tv4TrackDesc =>
      'I tuoi obiettivi del giorno dipendono da età e peso. Spuntali man mano.';

  @override
  String get tv4PhotosTitle => 'Foto prima e dopo';

  @override
  String get tv4PhotosDesc =>
      'Mettiti nella stessa posa, poi affianca le settimane.';

  @override
  String get tv4PostureTitle => 'Controllo della postura con la fotocamera';

  @override
  String get tv4PostureDesc =>
      'Dà un punteggio a come stai in piedi e ti dice cosa correggere.';

  @override
  String get tv4ReportTitle => 'Il tuo report settimanale';

  @override
  String get tv4ReportDesc =>
      'Allenamento, sonno e alimentazione in una pagina, ogni settimana.';

  @override
  String get tv4BreakdownTitle => 'Cosa alza il tuo punteggio';

  @override
  String get tv4BreakdownDesc =>
      'Mostra quanto pesa ogni fattore e il tuo prossimo passo.';

  @override
  String get reminderProTitle => 'I promemoria sono inclusi in Pro';

  @override
  String get reminderProDesc =>
      'Ti avvisiamo all\'ora di allenamento, pasti e sonno.';

  @override
  String get nFw1Title => 'Giorno due, nuovi esercizi';

  @override
  String get nFw1Body =>
      'L\'allenamento di oggi è diverso da quello di ieri. Bastano pochi minuti.';

  @override
  String get nFw2Title => 'Il tuo primo badge di serie è vicino';

  @override
  String get nFw2Body =>
      'Completa tre giorni di fila e si sblocca il badge Serie di 3 giorni.';

  @override
  String get nFw3Title => 'Giorno di misurazione';

  @override
  String get nFw3Body =>
      'Misura la tua altezza e salvala. Oggi il tuo grafico guadagna un nuovo punto.';

  @override
  String get nFw4Title => 'Diamo un\'occhiata alla tua postura';

  @override
  String get nFw4Body =>
      'Il controllo della postura con la fotocamera richiede un minuto. Guarda il tuo punteggio.';

  @override
  String get nFw5Title => 'Scatta la tua prima foto';

  @override
  String get nFw5Body =>
      'Scatta una foto oggi. Tra qualche settimana le metterai una accanto all\'altra.';

  @override
  String get nFw6Title => 'Domani finisce la tua prima settimana';

  @override
  String get nFw6Body =>
      'Completa oggi e domani il tuo report settimanale sarà pronto.';

  @override
  String get nFw7Title => 'La tua prima settimana è fatta';

  @override
  String get nFw7Body =>
      'Il tuo report settimanale è pronto. Misura anche la tua altezza ancora una volta.';

  @override
  String nPmFirstTitle(String name) {
    return '$name, è ora del tuo primo pasto.';
  }

  @override
  String get nPmFirstTitleNoName => 'È ora del tuo primo pasto.';

  @override
  String get nPmFirstBody =>
      'Il tuo pasto personalizzato è pronto. Se non ti va, sono pronti anche i tuoi macro e i nutrienti che ti servono. Non saltare assolutamente il primo pasto.';

  @override
  String nPmMealTitle(String name, int n) {
    return '$name, è ora del pasto $n.';
  }

  @override
  String nPmMealTitleNoName(int n) {
    return 'È ora del pasto $n.';
  }

  @override
  String nPmMealBody(int protein, int calcium) {
    return '$protein g di proteine e $calcium mg di calcio. Non saltare assolutamente questo pasto.';
  }

  @override
  String get nPmWaterTitle => 'Stai bevendo abbastanza acqua?';

  @override
  String nPmWaterBody(String name, String liters) {
    return '$name, ricordati di bere acqua durante la giornata. Il tuo obiettivo giornaliero è $liters.';
  }

  @override
  String nPmWaterBodyNoName(String liters) {
    return 'Ricordati di bere acqua durante la giornata. Il tuo obiettivo giornaliero è $liters.';
  }

  @override
  String get nPmTrainTitle => 'Mancano 30 minuti al tuo allenamento!';

  @override
  String nPmTrainBody(int count, int minutes) {
    return 'Il tuo programma personalizzato ti aspetta. Oggi: $count esercizi, circa $minutes minuti.';
  }

  @override
  String get nPmHabitTitle =>
      'Durante la giornata puoi saltare un po\' la corda e fare stretching';

  @override
  String nPmHabitBody(String name) {
    return '$name, non dimenticare queste piccole abitudini.';
  }

  @override
  String get nPmHabitBodyNoName => 'Non dimenticare queste piccole abitudini.';

  @override
  String nPmSleepTitle(String name) {
    return '$name, si avvicina l\'ora di andare a letto.';
  }

  @override
  String get nPmSleepTitleNoName => 'Si avvicina l\'ora di andare a letto.';

  @override
  String get pwMoreFeatures => 'E molte altre funzioni.';

  @override
  String get libTitle => 'Biblioteca degli esercizi';

  @override
  String libCount(int count) {
    return '$count esercizi';
  }

  @override
  String get libJump => 'Salti';

  @override
  String get libHang => 'Sospensione';

  @override
  String get libStretch => 'Allungamento';

  @override
  String get libStrength => 'Forza';

  @override
  String get libPosture => 'Postura';

  @override
  String get libWeights => 'Pesi';

  @override
  String get libWeightsNote =>
      'Servono manubri o un elastico. Scegli un peso con cui finisci ogni ripetizione con buona tecnica.';

  @override
  String get plFoodTurkey => 'Petto di tacchino';

  @override
  String get plFoodCod => 'Merluzzo';

  @override
  String get plFoodBeans => 'Fagioli rossi';

  @override
  String get plFoodQuinoa => 'Quinoa';

  @override
  String get plFoodSweetPotato => 'Patata dolce';

  @override
  String get plFoodApple => 'Mela';

  @override
  String get plFoodBerries => 'Fragole';

  @override
  String get plFoodMozzarella => 'Mozzarella';

  @override
  String get plFoodHummus => 'Hummus';

  @override
  String get plFoodGreenBeans => 'Fagiolini';

  @override
  String get mgTitle => 'È ora di misurarti';

  @override
  String mgBody(int days) {
    return 'Sono passati $days giorni dall\'ultima misurazione. Misura la tua altezza prima di continuare.';
  }

  @override
  String get mgTip1 => 'Senza scarpe, talloni contro il muro.';

  @override
  String get mgTip2 =>
      'Guarda dritto davanti a te e appoggia un libro piatto sulla testa.';

  @override
  String get mgTip3 =>
      'Misurati al mattino. Durante il giorno l\'altezza cala un po\'.';

  @override
  String get mgLater => 'Oggi non posso misurarmi';

  @override
  String get paTitle => 'Le risposte del tuo piano';

  @override
  String get paSubtitle =>
      'Il tuo piano e i promemoria dipendono da queste. Cambiane una e si aggiornano.';

  @override
  String get paRowSubtitle => 'Giorni di allenamento, obiettivo e orari';

  @override
  String get paWorkout => 'Allenamento settimanale';

  @override
  String get paGoal => 'Durata del programma';

  @override
  String get paBedtime => 'Ora di andare a letto';

  @override
  String get paWorkoutTime => 'Ora di allenamento';

  @override
  String get restoreDone => 'Il tuo acquisto è stato ripristinato.';

  @override
  String get planPlaceTitle => 'Dove ti alleni';

  @override
  String get planPlaceHome => 'A casa, solo corpo libero';

  @override
  String get planPlaceGym => 'In palestra o con manubri';
}
