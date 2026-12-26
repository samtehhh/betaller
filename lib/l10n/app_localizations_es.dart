// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get navHome => 'Inicio';

  @override
  String get navAnalysis => 'Análisis';

  @override
  String get navRoutines => 'Rutinas';

  @override
  String get disciplineTitle => 'Disciplina';

  @override
  String get disciplineProgramTitle => 'Programa de disciplina';

  @override
  String disciplineJourneyDay(int done, int total) {
    return '$done/$total días';
  }

  @override
  String get disciplineCompleteDay => 'Completar el día';

  @override
  String disciplineDayN(int n) {
    return 'Día $n';
  }

  @override
  String get disciplineLevels => 'Niveles';

  @override
  String get disciplineLevelDone => 'Hecho';

  @override
  String get disciplineLocked => 'Bloqueado';

  @override
  String get disciplineTodayIs => 'Hoy';

  @override
  String get disciplineToday => 'Hoy';

  @override
  String get disciplineTodayPlan => 'Plan de hoy';

  @override
  String get disciplineWeek => 'Esta semana';

  @override
  String get disciplineMonth => 'Este mes';

  @override
  String get disciplineLevel => 'Nivel de disciplina';

  @override
  String disciplineStreakDays(int days) {
    return '$days días seguidos';
  }

  @override
  String disciplineToNext(int days) {
    return '$days días para el siguiente nivel';
  }

  @override
  String get disciplineMaxTier => 'Nivel máximo alcanzado';

  @override
  String get disciplineTierSpark => 'Chispa';

  @override
  String get disciplineTierSteady => 'Constante';

  @override
  String get disciplineTierSharp => 'Afilado';

  @override
  String get disciplineTierSolid => 'Sólido';

  @override
  String get disciplineTierRelentless => 'Implacable';

  @override
  String get disciplineTierUnbroken => 'Inquebrantable';

  @override
  String get disciplineTierLegend => 'Leyenda';

  @override
  String get goalPerfectDays => 'Días que completaste el plan';

  @override
  String get goalWorkouts => 'Entrenamientos';

  @override
  String get goalMeasurement => 'Medición de altura';

  @override
  String get goalPhoto => 'Foto de progreso';

  @override
  String get goalPostureCheck => 'Revisión de postura';

  @override
  String get disciplineAllDone => 'Hoy completado';

  @override
  String disciplineDayProgress(int done, int total) {
    return '$done/$total completado';
  }

  @override
  String get navProgress => 'Progreso';

  @override
  String get trackingSection => 'Tus herramientas de seguimiento';

  @override
  String get photosBenefit =>
      'Antes y después, lado a lado. Ve el cambio en lugar de leerlo.';

  @override
  String get postureBenefit =>
      'Cabeza, hombros y zona lumbar. Estar erguido muestra hasta 2-3 cm más de tu altura real.';

  @override
  String get reportBenefit =>
      'Puntúa tu semana día a día y ve dónde flaqueaste.';

  @override
  String get photosCta => 'Añadir foto';

  @override
  String get postureCta => 'Analizar';

  @override
  String get reportCta => 'Abrir informe';

  @override
  String get toolStateReady => 'Listo';

  @override
  String get photosSummaryEmpty => 'Añade tu primera foto';

  @override
  String photosSummaryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fotos',
      one: '$count foto',
    );
    return '$_temp0';
  }

  @override
  String get postureSummaryEmpty => 'Aún sin análisis';

  @override
  String postureSummaryScore(int score) {
    return '$score/100 postura';
  }

  @override
  String get navProfile => 'Perfil';

  @override
  String greeting(String name) {
    return 'Hola, $name';
  }

  @override
  String get currentHeight => 'Altura actual';

  @override
  String get target => 'Objetivo';

  @override
  String completed(String pct) {
    return '$pct% completado';
  }

  @override
  String remaining(String cm, String unit) {
    return '+$cm $unit restantes';
  }

  @override
  String get updateAnalysis => 'Actualizar análisis';

  @override
  String get analysisSubtitle =>
      'Obtén estimaciones a partir de alturas pasadas + hábitos';

  @override
  String get dailyRoutines => 'Rutinas diarias';

  @override
  String get allRoutinesDone => '¡Todas las rutinas completadas!';

  @override
  String get water => 'Agua';

  @override
  String get sleep => 'Sueño';

  @override
  String get growthSummary => 'Resumen de crecimiento';

  @override
  String get total => 'TOTAL';

  @override
  String get last => 'ÚLTIMO';

  @override
  String get measurement => 'MED.';

  @override
  String get dailyTip => 'Consejo del día';

  @override
  String get waterTracking => 'Seguimiento de agua';

  @override
  String get waterGoalReached => 'Objetivo diario alcanzado';

  @override
  String waterRemaining(String amount) {
    return 'Faltan $amount';
  }

  @override
  String get undo => 'Deshacer';

  @override
  String waterToday(String amount) {
    return 'Hoy: $amount L';
  }

  @override
  String get sleepTracking => 'Seguimiento de sueño';

  @override
  String sleepTarget(String hours) {
    return 'Objetivo: $hours horas';
  }

  @override
  String get hours => 'horas';

  @override
  String get save => 'Guardar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get analysis => 'Análisis';

  @override
  String get betallerScore => 'Puntuación BeTaller';

  @override
  String get genetic => 'Genético';

  @override
  String get growth => 'Crecimiento';

  @override
  String get nutrition => 'Nutrición';

  @override
  String get sleepLabel => 'Sueño';

  @override
  String get discipline => 'Disciplina';

  @override
  String get improveScore => 'Mejora tu puntuación';

  @override
  String gradeProgress(String current, String next) {
    return '$current → $next';
  }

  @override
  String get nutritionCritical => '¡Nutrición crítica!';

  @override
  String get nutritionStrengthen => 'Reforzar nutrición';

  @override
  String get sleepRecordAdd => 'Añadir registro de sueño';

  @override
  String get sleepPoor => 'Horario de sueño deficiente';

  @override
  String get sleepImprove => 'Mejorar sueño';

  @override
  String get startToday => '¡Empieza hoy!';

  @override
  String routinesRemaining(int count) {
    return '$count rutinas pendientes';
  }

  @override
  String get keepStreak => 'Mantén la racha';

  @override
  String get addFirstMeasurement => 'Añadir primera medición';

  @override
  String get addMeasurement => 'Añadir medición';

  @override
  String waterHalfNotReached(String amount) {
    return 'No has alcanzado la mitad de tu objetivo de agua hoy. Bebe $amount L más.';
  }

  @override
  String waterAlmostDone(String amount) {
    return 'Faltan $amount L para alcanzar tu objetivo de agua. ¡Ya casi!';
  }

  @override
  String bmiLow(String bmi) {
    return 'Tu IMC es $bmi, un poco bajo. Aumenta las proteínas y las calorías.';
  }

  @override
  String get bodyFactsTitle => 'Tu cuerpo';

  @override
  String get dailyNeedsTitle => 'Tus objetivos diarios';

  @override
  String bmiHigh(String bmi) {
    return 'Tu IMC es $bmi, un poco alto. Apuesta por una alimentación sana.';
  }

  @override
  String get nutritionDefault =>
      'Completa tu objetivo de agua y mantén una nutrición equilibrada.';

  @override
  String sleepNoRecord(String hours) {
    return 'Sin registro de sueño hoy. Apunta a $hours horas y regístralo.';
  }

  @override
  String sleepInsufficient(String current, String missing) {
    return 'Hoy dormiste $current horas, te faltan $missing horas. ¡Acuéstate más temprano!';
  }

  @override
  String sleepAlmost(String hours) {
    return 'Casi lo logras. Alcanzar $hours horas maximizará la hormona del crecimiento.';
  }

  @override
  String get sleepGood => '¡Excelente horario de sueño! Sigue así.';

  @override
  String noRoutinesDone(int total) {
    return 'No completaste rutinas hoy. ¡Empieza con una de $total!';
  }

  @override
  String routinesPartial(int done, int total, int left) {
    return '$done/$total rutinas hechas hoy. ¡Faltan $left más!';
  }

  @override
  String streakBuilding(int needed) {
    return '¡Buen trabajo hoy! $needed días más para iniciar una racha.';
  }

  @override
  String streakContinue(int days) {
    return '¡Racha de $days días! Tu puntuación sube mientras continúes.';
  }

  @override
  String get noMeasurements =>
      'Aún no hay mediciones de altura. Añade la primera para estimaciones precisas.';

  @override
  String fewMeasurements(int count) {
    return 'Añade $count mediciones más para calcular el ritmo de crecimiento.';
  }

  @override
  String goodMeasurements(int count) {
    return 'Tienes $count mediciones. Llegar a 5 mejorará mucho la precisión.';
  }

  @override
  String get keepMeasuring =>
      'Sigue añadiendo mediciones. Cada nuevo dato mejora las estimaciones.';

  @override
  String get heightPrediction => 'Estimación de altura';

  @override
  String get predictedHeightAt21 => 'Altura estimada a los 21';

  @override
  String get predictionMethod =>
      'Calculado combinando datos genéticos (padres), ritmo de crecimiento, IMC y edad.';

  @override
  String get growthStatus => 'Estado de crecimiento';

  @override
  String get growthRemaining => 'Todavía por delante';

  @override
  String get growthBreakdown => 'De dónde vienen esos centímetros';

  @override
  String get geneticGainLabel => 'Ganancia genética';

  @override
  String get lifestyleLabel => 'Estilo de vida';

  @override
  String get geneticCeilingLabel => 'Techo';

  @override
  String get reachableTargetHeight => 'Tu altura objetivo alcanzable';

  @override
  String get geneticCeilingProgress => 'Progreso hacia el techo genético';

  @override
  String get completionLabel => 'COMPLETADO';

  @override
  String get growthVelocity => 'RITMO DE CRECIMIENTO';

  @override
  String get noData => 'SIN DATOS';

  @override
  String growthRate(String rating) {
    return 'Tasa de crecimiento: $rating';
  }

  @override
  String get bmi => 'IMC';

  @override
  String get calories => 'Calorías';

  @override
  String get kcalDay => 'kcal/día';

  @override
  String get daily => 'diario';

  @override
  String get protein => 'Proteína';

  @override
  String get minimum => 'mínimo';

  @override
  String get age => 'Edad';

  @override
  String get male => 'Masculino';

  @override
  String get female => 'Femenino';

  @override
  String get yearlyPrediction => 'ESTIMACIÓN ANUAL';

  @override
  String ageYear(int age) {
    return '$age años';
  }

  @override
  String get progressTitle => 'Seguimiento de progreso';

  @override
  String get totalGrowth => 'Total';

  @override
  String get lastDiff => 'Última dif.';

  @override
  String get measurementCount => 'Med.';

  @override
  String get heightChart => 'Gráfico de altura';

  @override
  String get chartMinData =>
      'Se necesitan al menos 2 mediciones para el gráfico';

  @override
  String get chartInstruction =>
      '¡Añade mediciones para ver tu gráfico de progreso!';

  @override
  String get addMeasurementButton => 'AÑADIR NUEVA MEDICIÓN';

  @override
  String get measurementHistory => 'HISTORIAL DE MEDICIONES';

  @override
  String get deleteTitle => 'Eliminar medición';

  @override
  String get deleteMessage => '¿Seguro que quieres eliminar esta medición?';

  @override
  String get dismiss => 'Cancelar';

  @override
  String get delete => 'Eliminar';

  @override
  String get newMeasurement => 'Nueva medición de altura';

  @override
  String get routines => 'Rutinas';

  @override
  String streakDays(int days) {
    return '$days días';
  }

  @override
  String get progressStatus => 'Estado de progreso';

  @override
  String get completedLabel => '¡Completado!';

  @override
  String get all => 'Todo';

  @override
  String get exercise => 'Ejercicio';

  @override
  String get posture => 'Postura';

  @override
  String bestStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días',
      one: '$days día',
    );
    return 'Mejor: $_temp0';
  }

  @override
  String get editProfile => 'Editar perfil';

  @override
  String get editProfileSubtitle =>
      'Actualiza información de altura, peso y edad';

  @override
  String get name => 'Nombre';

  @override
  String birthDate(String date) {
    return 'Nacimiento: $date';
  }

  @override
  String get heightCm => 'Altura (cm)';

  @override
  String get weightKg => 'Peso (kg)';

  @override
  String get fatherHeight => 'Altura del padre (cm)';

  @override
  String get motherHeight => 'Altura de la madre (cm)';

  @override
  String get notifications => 'Notificaciones';

  @override
  String get reminderNextLabel => 'Próximo recordatorio';

  @override
  String get reminderManageHint => 'Gestiona tus recordatorios';

  @override
  String get reminderOffCta => 'Activar notificaciones';

  @override
  String get stateOn => 'Activado';

  @override
  String get stateOff => 'Desactivado';

  @override
  String get reminderMasterTitle => 'Notificaciones';

  @override
  String reminderActiveCount(int count) {
    return '$count recordatorios activos';
  }

  @override
  String get reminderBuiltIn => 'Recordatorios integrados';

  @override
  String get reminderYourOwn => 'Tus propios recordatorios';

  @override
  String get reminderAdd => 'Añadir recordatorio';

  @override
  String get reminderDays => 'Días';

  @override
  String get reminderEveryDay => 'Todos los días';

  @override
  String get reminderLabelHint => '¿Qué quieres que te recordemos?';

  @override
  String get reminderEmptyHint =>
      'Añade el tuyo: entrenamiento, vitaminas, estiramientos, lo que necesites.';

  @override
  String get reminderCustom => 'Recordatorio';

  @override
  String get reminderCustomBody => 'Ha llegado la hora que fijaste.';

  @override
  String get reminderExercise => 'Ejercicio';

  @override
  String get reminderNutrition => 'Nutrición';

  @override
  String get reminderWater => 'Agua';

  @override
  String get reminderPosture => 'Postura';

  @override
  String get reminderRoutine => 'Rutina diaria';

  @override
  String get reminderSleep => 'Sueño';

  @override
  String get reminderMeasurement => 'Medición de altura';

  @override
  String get notificationsOn => 'Recordatorios activos';

  @override
  String get notificationsOff => 'Recordatorios desactivados';

  @override
  String get premium => 'Pasar a Premium';

  @override
  String get premiumSubtitle => 'Desbloquea todas las funciones';

  @override
  String get rateUs => 'Califícanos';

  @override
  String get rateSubtitle => '¿Te gusta la app? ¡Danos 5 estrellas!';

  @override
  String get share => 'Compartir la app';

  @override
  String get shareSubtitle => 'Cuéntales a tus amigos sobre BeTaller';

  @override
  String get shareText =>
      '¡Descubrí mi potencial de crecimiento con BeTaller! Pruébalo tú también: https://apps.apple.com/app/id6761445065';

  @override
  String get feedback => 'Enviar comentarios';

  @override
  String get feedbackSubtitle => 'Contáctanos';

  @override
  String get resetData => 'Borrar todos los datos';

  @override
  String get resetSubtitle => 'Se eliminarán todos los datos';

  @override
  String get resetTitle => 'Borrar datos';

  @override
  String get resetMessage =>
      'Se eliminarán todos los datos y volverás a la pantalla de introducción. ¡Esto no se puede deshacer!';

  @override
  String get reset => 'Borrar';

  @override
  String get premiumSoon => '¡Premium disponible pronto!';

  @override
  String get brandingSubtitle => 'Descubre tu potencial de crecimiento';

  @override
  String get statistics => 'Estadísticas';

  @override
  String get profileGroupSupport => 'Soporte';

  @override
  String get profileGroupAccount => 'Cuenta';

  @override
  String get profileGroupApp => 'App';

  @override
  String get profileGroupDanger => 'Zona de peligro';

  @override
  String profileMemberSince(String date) {
    return 'Desde $date';
  }

  @override
  String get profileYourJourney => 'Tu recorrido';

  @override
  String get profileTotalGrowth => 'Total';

  @override
  String get currentStreak => 'Racha actual';

  @override
  String get bestStreakLabel => 'Mejor racha';

  @override
  String get achievementLabel => 'Logro';

  @override
  String get achievements => 'Logros';

  @override
  String get achievementUnlockedTitle => '🏆 ¡Logro desbloqueado!';

  @override
  String get reminderTapHint => 'Toca uno para cambiar su hora y días';

  @override
  String get earned => '¡Obtenido!';

  @override
  String get notEarned => 'Aún no obtenido';

  @override
  String get ok => 'OK';

  @override
  String get language => 'Idioma';

  @override
  String get languageSubtitle => 'Cambiar idioma de la app';

  @override
  String get onboardingTitle => 'BeTaller';

  @override
  String get onboardingSubtitle => 'Descubre tu potencial de crecimiento';

  @override
  String get onboardingMeetYou => 'Vamos a conocerte';

  @override
  String get onboardingInfoNeeded =>
      'Información básica necesaria para el análisis.';

  @override
  String get gender => 'GÉNERO';

  @override
  String get birthDateLabel => 'FECHA DE NACIMIENTO';

  @override
  String get bodyMeasurements => 'Medidas corporales';

  @override
  String get bodyInfo =>
      'Tu altura y peso actuales son necesarios para el análisis.';

  @override
  String get geneticData => 'Datos genéticos';

  @override
  String get geneticInfo =>
      'La altura de los padres determina tu potencial genético.';

  @override
  String get pastHeights => 'Alturas pasadas';

  @override
  String get pastHeightsInfo =>
      'Escribe las alturas que recuerdes a distintas edades. Puedes dejar espacios en blanco.';

  @override
  String get heightHint => 'Escribe altura...';

  @override
  String get ageLabel => 'edad';

  @override
  String get habits => 'Tus hábitos';

  @override
  String get habitsInfo =>
      'Tu estilo de vida afecta directamente las estimaciones.';

  @override
  String get weeklyExercise => 'Ejercicio semanal';

  @override
  String get dailySleep => 'Sueño diario';

  @override
  String get nutritionQuality => 'CALIDAD NUTRICIONAL';

  @override
  String get nutritionDesc =>
      'Ingesta de proteínas, lácteos, verduras y frutas';

  @override
  String get nutritionBad => 'Mala';

  @override
  String get nutritionPoor => 'Deficiente';

  @override
  String get nutritionMedium => 'Regular';

  @override
  String get nutritionGood => 'Buena';

  @override
  String get nutritionGreat => 'Excelente';

  @override
  String get startAnalysis => 'Iniciar análisis';

  @override
  String get continueBtn => 'Continuar';

  @override
  String get analyzeBtn => 'Analizar';

  @override
  String get analyzing => 'Analizando';

  @override
  String get analysisComplete => '¡Completado!';

  @override
  String get analysisDataReceivedTitle => 'Datos recibidos';

  @override
  String get analysisDataReceivedSubtitle => 'Iniciando tu análisis...';

  @override
  String get yourScore => 'Tu puntuación BeTaller';

  @override
  String get letsStart => 'Comencemos';

  @override
  String get splashJourneySubtitle => 'Tu viaje comienza. 🚀';

  @override
  String get splashPlanSubtitle =>
      'Tu plan personalizado está listo.\n¿Descubrimos tu potencial de altura?';

  @override
  String get doneBtn => 'Hecho';

  @override
  String get analysisStep1 => 'Analizando datos genéticos...';

  @override
  String get analysisStep2 => 'Calculando ritmo de crecimiento...';

  @override
  String get analysisStep3 => 'Procesando datos de nutrición y sueño...';

  @override
  String get analysisStep4 => 'Generando estimación de altura...';

  @override
  String get analysisStep5 => 'Calculando puntuación BeTaller...';

  @override
  String growthPotential(String cm, String unit) {
    return '+$cm $unit de potencial de crecimiento';
  }

  @override
  String get heightAt21 => 'a los 21 años';

  @override
  String confidenceLevel(String pct) {
    return '$pct% nivel de confianza';
  }

  @override
  String heightRange(String min, String max, String unit) {
    return 'Rango de $min - $max $unit';
  }

  @override
  String get currentLabel => 'ACTUAL';

  @override
  String get predictedLabel => 'PREDICHO';

  @override
  String get yearlyPredictions => 'Estimaciones anuales';

  @override
  String get tipMorningMeasure =>
      'Mídete por la mañana. La presión sobre los discos te hace perder algo de altura durante el día, así que la medición más precisa es la de la mañana.';

  @override
  String get tipProteinSpread =>
      'Distribuye la ingesta de proteínas entre comidas. No comas todo de una vez, incluye proteínas en cada comida.';

  @override
  String get tipGrowthHormone =>
      'La hormona del crecimiento alcanza su pico durante el sueño. ¡Duerme entre las 22:00 y las 2:00!';

  @override
  String get tipVitaminD =>
      '15 minutos de exposición solar diaria aumentan la producción de vitamina D. La vitamina D es esencial para la absorción de calcio.';

  @override
  String get tipBarHanging =>
      'Colgarse de la barra estira los hombros y la espalda. Prueba 3x30 segundos al día.';

  @override
  String get tipSwimming =>
      'La natación es el mejor deporte para un entrenamiento completo y apoyo al crecimiento de altura.';

  @override
  String get tipStress =>
      'El estrés suprime la hormona del crecimiento. Reduce el estrés con meditación y yoga.';

  @override
  String get routineMorningStretch => 'Estiramientos matutinos';

  @override
  String get routineMorningStretchDesc =>
      'Haz 10 minutos de estiramientos al despertar. Estira la columna y los músculos de las piernas.';

  @override
  String get routineBarHanging => 'Colgarse de la barra';

  @override
  String get routineBarHangingDesc =>
      'Cuélgate de una barra para estirar los hombros y la espalda. 3 series de 30 segundos.';

  @override
  String get routineCobraStretch => 'Estiramiento de cobra';

  @override
  String get routineCobraStretchDesc =>
      'Acuéstate boca abajo y levanta el torso. Estira la columna. 3 series de 15 segundos.';

  @override
  String get routineJumping => 'Ejercicios de salto';

  @override
  String get routineJumpingDesc =>
      'Salta la cuerda o haz sentadillas con salto. Ayuda a fortalecer los huesos. 3 series de 20 repeticiones.';

  @override
  String get routineSwimming => 'Natación o baloncesto';

  @override
  String get routineSwimmingDesc =>
      'Practica un deporte que te guste para ganar forma física y fuerza. Al menos 30 minutos.';

  @override
  String get routineYoga => 'Yoga y estiramientos nocturnos';

  @override
  String get routineYogaDesc =>
      'Rutina de yoga y estiramientos antes de dormir. Libera estrés, relaja músculos.';

  @override
  String get routineProtein => 'Ingesta de proteínas';

  @override
  String get routineProteinDesc =>
      'Huevos, pollo, pescado, lácteos. Al menos 1.5 g/kg de proteína diaria.';

  @override
  String get routineCalcium => 'Calcio y vitamina D';

  @override
  String get routineCalciumDesc =>
      'Consume leche, queso, yogur. Toma el sol 15 min. Esencial para el desarrollo óseo.';

  @override
  String get routineWater => 'Objetivo de agua';

  @override
  String get routineWaterDesc =>
      'Bebe al menos 2-3 litros de agua al día. Esencial para el metabolismo y el crecimiento.';

  @override
  String get routineAvoidJunk => 'Evitar comida chatarra';

  @override
  String get routineAvoidJunkDesc =>
      'Aléjate de la comida rápida, bebidas azucaradas y alimentos procesados.';

  @override
  String get routineSleep => 'Sueño de calidad (8-10 h)';

  @override
  String get routineSleepDesc =>
      'La hormona del crecimiento se libera durante el sueño. La mejor franja es de 22:00 a 6:00.';

  @override
  String get routineNoScreen => 'Descanso de pantallas antes de dormir';

  @override
  String get routineNoScreenDesc =>
      'Deja el teléfono y la computadora 1 hora antes de dormir. No bloquees la producción de melatonina.';

  @override
  String get routinePosture => 'Revisión de postura';

  @override
  String get routinePostureDesc =>
      'Mantén la espalda recta, hombros hacia atrás. Revisa cada hora. Buena postura = 2-3 cm de diferencia.';

  @override
  String get routineWallStand => 'Ejercicio de pared';

  @override
  String get routineWallStandDesc =>
      'Apóyate contra la pared: talones, caderas, hombros y cabeza tocando la pared. Mantén 5 min.';

  @override
  String get routineSprintIntervals => 'Intervalos de sprint';

  @override
  String get routineSprintIntervalsDesc =>
      'Los sprints cortos con pausas caminando mejoran la forma física y la fuerza de piernas.';

  @override
  String get routineHiitWorkout => 'Entrenamiento HIIT';

  @override
  String get routineHiitWorkoutDesc =>
      'El entrenamiento por intervalos de alta intensidad mejora la forma física y la fuerza.';

  @override
  String get routineSquats => 'Sentadillas con peso corporal';

  @override
  String get routineSquatsDesc =>
      'Las sentadillas con peso corporal fortalecen las piernas y los músculos de la postura.';

  @override
  String get routineDeadliftStretch => 'Estiramiento de peso muerto';

  @override
  String get routineDeadliftStretchDesc =>
      'Estiramiento de peso muerto para isquiotibiales flexibles y una espalda más fuerte.';

  @override
  String get routineOverheadPress => 'Press de hombros';

  @override
  String get routineOverheadPressDesc =>
      'El press sobre la cabeza fortalece los hombros y los músculos de la postura.';

  @override
  String get routineSkippingRope => 'Saltar la cuerda';

  @override
  String get routineSkippingRopeDesc =>
      'Saltar la cuerda de forma repetida carga los huesos de las piernas y ayuda a fortalecerlos.';

  @override
  String get routinePilatesCore => 'Pilates de core';

  @override
  String get routinePilatesCoreDesc =>
      'El Pilates de core ayuda a alinear la columna y mejorar la postura.';

  @override
  String get routineInversionHang => 'Suspensión invertida';

  @override
  String get routineInversionHangDesc =>
      'La inversión puede relajar los músculos de la espalda. Cualquier cambio de altura es temporal.';

  @override
  String get routineZincIntake => 'Alimentos ricos en zinc';

  @override
  String get routineZincIntakeDesc =>
      'Consume alimentos ricos en zinc durante el día para la producción de hormona del crecimiento.';

  @override
  String get routineVitaminDSunlight => 'Vitamina D y luz solar';

  @override
  String get routineVitaminDSunlightDesc =>
      'Recibe al menos 15 minutos de luz solar directa para la síntesis de vitamina D y el crecimiento óseo.';

  @override
  String get routineArginineFoods => 'Alimentos ricos en arginina';

  @override
  String get routineArginineFoodsDesc =>
      'Come alimentos ricos en arginina para estimular la secreción de hormona del crecimiento.';

  @override
  String get routineDailyCalories => 'Objetivo calórico diario';

  @override
  String get routineDailyCaloriesDesc =>
      'Alcanza tu objetivo calórico diario. Comer de menos frena el crecimiento.';

  @override
  String get routineSleepEnvironment => 'Optimizar el entorno de sueño';

  @override
  String get routineSleepEnvironmentDesc =>
      'Crea un entorno de sueño oscuro y fresco para maximizar la liberación de melatonina y hormona del crecimiento.';

  @override
  String get routinePreSleepRoutine => 'Rutina antes de dormir';

  @override
  String get routinePreSleepRoutineDesc =>
      'Una rutina constante antes de dormir mejora la calidad del sueño profundo un 23%.';

  @override
  String get routineNeckStretches => 'Estiramientos de cuello';

  @override
  String get routineNeckStretchesDesc =>
      'Los estiramientos de cuello alivian la compresión y mejoran la alineación cervical.';

  @override
  String get routineShoulderRolls => 'Rotaciones y aperturas de hombros';

  @override
  String get routineShoulderRollsDesc =>
      'Abrir los hombros corrige la postura hacia adelante y puede añadir 1-2 cm en apariencia.';

  @override
  String get achieveCommitment => 'Compromiso';

  @override
  String get achieveCommitmentDesc =>
      'Escribe todos tus datos, explora la app por completo y empieza a usarla';

  @override
  String get achieveFirstDay => 'Primer paso';

  @override
  String get achieveFirstDayDesc => 'Completa tu primer día';

  @override
  String get achieveThreeStreak => 'Racha de 3 días';

  @override
  String get achieveThreeStreakDesc => 'Completa rutinas 3 días seguidos';

  @override
  String get achieveWeekStreak => 'Racha de 7 días';

  @override
  String get achieveWeekStreakDesc => 'Completa rutinas 7 días seguidos';

  @override
  String get achieveTwoWeekStreak => 'Racha de 14 días';

  @override
  String get achieveTwoWeekStreakDesc => 'Continúa durante 14 días seguidos';

  @override
  String get achieveMonthStreak => 'Racha de 30 días';

  @override
  String get achieveMonthStreakDesc => 'Completa 30 días seguidos';

  @override
  String get achieveTwoMonthStreak => 'Racha de 60 días';

  @override
  String get achieveTwoMonthStreakDesc => 'Completa 60 días seguidos';

  @override
  String get achieveHundredStreak => 'Racha de 100 días';

  @override
  String get achieveHundredStreakDesc => 'Completa 100 días seguidos';

  @override
  String get achieveFirstMeasure => 'Primera medición';

  @override
  String get achieveFirstMeasureDesc =>
      'Registra tu primera medición de altura';

  @override
  String get achieveThreeMeasures => 'Buen ritmo';

  @override
  String get achieveThreeMeasuresDesc => 'Registra 3 mediciones de altura';

  @override
  String get achieveFiveMeasures => 'Medición regular';

  @override
  String get achieveFiveMeasuresDesc => 'Registra 5 mediciones de altura';

  @override
  String get achieveTenMeasures => 'Cazador de datos';

  @override
  String get achieveTenMeasuresDesc => 'Registra 10 mediciones de altura';

  @override
  String get achieveFirstCm => 'Primer centímetro';

  @override
  String get achieveFirstCmDesc => 'Registra 1 cm de crecimiento total';

  @override
  String get achieveThreeCm => '3 cm de crecimiento';

  @override
  String get achieveThreeCmDesc => 'Registra 3 cm de crecimiento total';

  @override
  String get achieveFiveCm => '5 cm de crecimiento';

  @override
  String get achieveFiveCmDesc => 'Registra 5 cm de crecimiento total';

  @override
  String get achieveTenCm => '10 cm de crecimiento';

  @override
  String get achieveTenCmDesc => 'Registra 10 cm de crecimiento total';

  @override
  String get quote1 => 'Sé mejor que ayer, cada día.';

  @override
  String get quote2 =>
      'El crecimiento no ocurre de la noche a la mañana, pero cada noche te acerca más.';

  @override
  String get quote3 => '¡El crecimiento requiere paciencia, sigue adelante!';

  @override
  String get quote4 =>
      'El paso que das hoy construye los cimientos del mañana.';

  @override
  String get quote5 => 'La disciplina empieza donde termina la motivación.';

  @override
  String get quote6 => '¡Tu cuerpo te lo agradecerá, sigue adelante!';

  @override
  String get quote7 => 'Tú estableces los límites de tu potencial.';

  @override
  String get quote8 => 'Pequeños pasos crean grandes cambios.';

  @override
  String get quote9 => 'La mejor inversión es en ti mismo.';

  @override
  String get quote10 => 'Cada día estás más cerca de tu objetivo.';

  @override
  String get quote11 =>
      'El cambio es difícil, pero el arrepentimiento es peor.';

  @override
  String get quote12 => 'Tu cuerpo es un templo, cuídalo.';

  @override
  String get quote13 => 'Tu rival eres tú ayer. ¡Supérate hoy!';

  @override
  String get quote14 => 'BeTaller = paciencia + disciplina + confianza';

  @override
  String get quote15 => 'Cree en ti, el proceso te formará.';

  @override
  String get quote16 => 'No digas hoy «no puedo» y no te arrepentirás mañana.';

  @override
  String get quote17 => 'Muestra progreso cada día, aunque sea solo un 1%.';

  @override
  String get quote18 => 'El espejo mostrará tu progreso, ten paciencia.';

  @override
  String get bmiNormal => 'Normal';

  @override
  String get bmiUnderweight => 'Bajo peso';

  @override
  String get bmiOverweight => 'Sobrepeso';

  @override
  String get bmiObese => 'Obeso';

  @override
  String get velocityExcellent => 'Excelente';

  @override
  String get velocityNormal => 'Normal';

  @override
  String get velocitySlow => 'Lento';

  @override
  String get velocityVeryLow => 'Muy bajo';

  @override
  String durationMinutes(String min) {
    return '$min min';
  }

  @override
  String get durationAllDay => 'Todo el día';

  @override
  String get durationNight => 'Noche';

  @override
  String durationHours(String hours) {
    return '$hours horas';
  }

  @override
  String get onboardingStep1 => 'Escribe tu información personal';

  @override
  String get onboardingStep2 => 'Comparte tus alturas anteriores';

  @override
  String get onboardingStep3 => 'Evalúa tus hábitos';

  @override
  String get onboardingStep4 => 'Ve tu estimación y puntuación';

  @override
  String get hoursShort => 'h';

  @override
  String get selectLanguage => 'Seleccionar idioma';

  @override
  String get systemLanguage => 'Idioma del sistema';

  @override
  String get emailSubject => 'Comentarios sobre BeTaller';

  @override
  String get pastHeightsTip =>
      'Puedes dejar en blanco las edades que no recuerdes. Escribir 1-2 alturas pasadas es suficiente.';

  @override
  String get obPastHeightsTitle => 'Alturas pasadas';

  @override
  String get obPastHeightsSubPart1 =>
      'Tus alturas pasadas hacen tu estimación más precisa.';

  @override
  String get obPastHeightsSubPart2 => ' ';

  @override
  String obHowTallAtAge(String age) {
    return '¿Cuánto medías a los $age años?';
  }

  @override
  String get obSkip => 'Omitir';

  @override
  String get obNext => 'Siguiente';

  @override
  String get obSkipAll => 'Omitir todo';

  @override
  String get currentSuffix => '(actual)';

  @override
  String personalizedProtein(String amount) {
    return 'Huevos, pollo, pescado, lácteos. Come al menos $amount g de proteína al día.';
  }

  @override
  String personalizedWater(String amount) {
    return 'Bebe al menos $amount L de agua al día. Esencial para el metabolismo y crecimiento.';
  }

  @override
  String personalizedSleep(String hours) {
    return 'La hormona del crecimiento se libera durante el sueño. Duerme al menos $hours horas. La mejor franja es de 22:00 a 6:00.';
  }

  @override
  String personalizedCalcium(String calories) {
    return 'Consume leche, queso, yogur. 15 min de sol. Objetivo calórico diario: $calories kcal.';
  }

  @override
  String get scoreS => '¡Excelente! Estás alcanzando la cima de tu potencial.';

  @override
  String get scoreA => '¡Vas genial! Pequeñas mejoras te llevarán a la cima.';

  @override
  String get scoreB =>
      'Vas por buen camino. Enfócate un poco más en rutinas y nutrición.';

  @override
  String get scoreC =>
      'Hay margen de mejora. Las rutinas regulares harán la diferencia.';

  @override
  String get scoreD => 'Alto potencial pero necesitas pasar a la acción.';

  @override
  String get scoreF =>
      '¡Empieza ahora! Un pequeño paso cada día hace una gran diferencia.';

  @override
  String get cmPerYear => 'cm/año';

  @override
  String get howToDoIt => 'Cómo se hace';

  @override
  String get musclesTargeted => 'Músculos y huesos trabajados';

  @override
  String get scientificBasis => 'Base científica';

  @override
  String setXofY(String current, String total) {
    return 'Serie $current de $total';
  }

  @override
  String restBeforeSet(String set) {
    return 'Descanso antes de la serie $set';
  }

  @override
  String get allSetsComplete => '¡Todas las series completadas!';

  @override
  String get setTimer => 'Temporizador de serie';

  @override
  String get setTracker => 'Seguimiento de series';

  @override
  String get builtInTimer => 'Temporizador integrado';

  @override
  String get markComplete => 'Marcar completado';

  @override
  String get markIncomplete => 'Marcar incompleto';

  @override
  String get done => 'Hecho';

  @override
  String get doneExclamation => '¡Hecho!';

  @override
  String get start => 'Empezar';

  @override
  String get pause => 'Pausa';

  @override
  String get resetTimer => 'Reiniciar';

  @override
  String get skipRest => 'Saltar descanso';

  @override
  String get restart => 'Reiniciar';

  @override
  String get perSet => 'por serie';

  @override
  String get rest => 'DESCANSO';

  @override
  String get reps => 'reps';

  @override
  String get difficultyBeginner => 'Principiante';

  @override
  String get difficultyIntermediate => 'Intermedio';

  @override
  String get difficultyAdvanced => 'Avanzado';

  @override
  String get learnTitle => 'Aprender';

  @override
  String get learnSubtitle => 'Conocimiento científico para el crecimiento';

  @override
  String get categoryAll => 'Todos';

  @override
  String get categoryScience => 'Ciencia';

  @override
  String get categoryNutrition => 'Nutrición';

  @override
  String get categoryExercise => 'Ejercicio';

  @override
  String get categorySleep => 'Sueño';

  @override
  String get categoryMyths => 'Mitos';

  @override
  String get scientificReferences => 'Referencias científicas';

  @override
  String get relatedRoutines => 'Rutinas relacionadas';

  @override
  String get nutritionTitle => 'Nutrición';

  @override
  String get sectionMealPlan => 'Plan de comidas';

  @override
  String get sectionNutrients => 'Nutrientes';

  @override
  String get sectionFoods => 'Alimentos';

  @override
  String get sectionSupplements => 'Suplementos';

  @override
  String todaysPlan(String day) {
    return 'Plan de hoy, $day';
  }

  @override
  String get breakfast => 'Desayuno';

  @override
  String get lunch => 'Almuerzo';

  @override
  String get dinner => 'Cena';

  @override
  String get snacks => 'Meriendas';

  @override
  String get searchFoods => 'Buscar alimentos...';

  @override
  String nFoods(String count) {
    return '$count alimentos';
  }

  @override
  String dailyLabel(String amount) {
    return 'Diario: $amount';
  }

  @override
  String get dailyNeedByAge => 'NECESIDAD DIARIA POR EDAD';

  @override
  String agePrefix(String range) {
    return 'Edad $range';
  }

  @override
  String get topFoodSources => 'PRINCIPALES FUENTES ALIMENTARIAS';

  @override
  String get categoryDairy => 'Lácteos';

  @override
  String get categoryMeatFish => 'Carne y pescado';

  @override
  String get categoryVegetables => 'Verduras';

  @override
  String get categoryFruits => 'Frutas';

  @override
  String get categoryGrains => 'Cereales y legumbres';

  @override
  String get categoryNutsSeeds => 'Frutos secos y semillas';

  @override
  String get weeklyReportTitle => 'Informe semanal';

  @override
  String get weeklyScoreLabel => 'Puntuación semanal';

  @override
  String get weeklyDailyCompletion => 'Día a día';

  @override
  String get weeklyHabits => 'Hábitos';

  @override
  String get overview => 'Resumen';

  @override
  String get routinesLabel => 'Rutinas';

  @override
  String get streakLabel => 'Racha';

  @override
  String get heightLabel => 'Altura';

  @override
  String get weightLabel => 'Peso';

  @override
  String get dadLabel => 'Papá';

  @override
  String get motherLabel => 'Mamá';

  @override
  String get metricShort => 'Métrico';

  @override
  String get imperialShort => 'Imperial';

  @override
  String get dailyScores => 'Puntuaciones diarias';

  @override
  String get waterToday2 => 'Agua hoy';

  @override
  String get sleepToday => 'Sueño hoy';

  @override
  String get routineCompletion => 'Completado de rutinas';

  @override
  String get xpAndLevel => 'XP y nivel';

  @override
  String xpToNextLevel(String xp) {
    return '$xp XP para el siguiente nivel';
  }

  @override
  String get activeChallenges => 'Desafíos activos';

  @override
  String nOfMCompleted(String n, String m) {
    return '$n/$m completados';
  }

  @override
  String get shareYourProgress => 'Comparte tu progreso';

  @override
  String get shareComingSoon => '¡Función de compartir próximamente!';

  @override
  String get premiumTest => 'Premium (test)';

  @override
  String get premiumActive => 'Activo';

  @override
  String get premiumFree => 'Gratis';

  @override
  String get weeklyReportMenu => 'Informe semanal';

  @override
  String get weeklyReportMenuSubtitle => 'Tu resumen de progreso';

  @override
  String get unlockGrowthPotential =>
      'Desbloquea todo tu potencial de crecimiento';

  @override
  String get featureGrowthAnalysis => 'Análisis de crecimiento y puntuación';

  @override
  String get featureHeightPrediction => 'Estimación de altura';

  @override
  String get featureAllRoutines => 'Las 14 rutinas diarias';

  @override
  String get featureWaterSleep => 'Seguimiento de agua y sueño';

  @override
  String get featureProgress => 'Progreso y mediciones';

  @override
  String get featureAchievements => 'Logros y rachas';

  @override
  String get planMonthly => 'Mensual';

  @override
  String get planYearly => 'Anual';

  @override
  String get bestValue => 'MEJOR OFERTA';

  @override
  String get premiumLabel => 'Premium';

  @override
  String lvl(String level) {
    return 'NIV $level';
  }

  @override
  String get levelBeginner => 'Principiante';

  @override
  String get levelStarter => 'Iniciado';

  @override
  String get levelCommitted => 'Comprometido';

  @override
  String get levelDedicated => 'Dedicado';

  @override
  String get levelConsistent => 'Constante';

  @override
  String get levelFocused => 'Enfocado';

  @override
  String get levelDetermined => 'Determinado';

  @override
  String get levelDisciplined => 'Disciplinado';

  @override
  String get levelStrong => 'Fuerte';

  @override
  String get levelAdvanced => 'Avanzado';

  @override
  String get levelExpert => 'Experto';

  @override
  String get levelMaster => 'Maestro';

  @override
  String get levelElite => 'Élite';

  @override
  String get levelChampion => 'Campeón';

  @override
  String get levelLegend => 'Leyenda';

  @override
  String get levelTitan => 'Titán';

  @override
  String get levelMythic => 'Mítico';

  @override
  String get levelImmortal => 'Inmortal';

  @override
  String get levelTranscendent => 'Trascendente';

  @override
  String get levelUltimate => 'Supremo';

  @override
  String get challengeCompleteAllRoutines => 'Completar todas las rutinas';

  @override
  String get challengeCompleteAllRoutinesDesc => 'Terminar cada rutina hoy';

  @override
  String get challengeHydrationHero => 'Héroe de hidratación';

  @override
  String get challengeHydrationHeroDesc =>
      'Alcanzar tu objetivo diario de agua';

  @override
  String get challengeEarlySleeper => 'A dormir temprano';

  @override
  String get challengeEarlySleeperDesc => 'Registrar 8+ horas de sueño';

  @override
  String get challengeExerciseTrio => 'Trío de ejercicios';

  @override
  String get challengeExerciseTrioDesc => 'Completar 3 rutinas de ejercicio';

  @override
  String get challengeMorningStretch => 'Estiramiento matutino';

  @override
  String get challengeMorningStretchDesc => 'Estirar antes de las 9:00';

  @override
  String get challenge7DayWarrior => 'Guerrero de 7 días';

  @override
  String get challenge7DayWarriorDesc =>
      'Completar todas las rutinas durante 7 días consecutivos';

  @override
  String get challengeGrowthTracker => 'Seguimiento del crecimiento';

  @override
  String get challengeGrowthTrackerDesc =>
      'Registrar una medición de altura esta semana';

  @override
  String get challengeHydrationWeek => 'Semana de hidratación';

  @override
  String get challengeHydrationWeekDesc =>
      'Alcanzar el objetivo de agua 5 días esta semana';

  @override
  String get challengeFitnessChampion => 'Campeón de fitness';

  @override
  String get challengeFitnessChampionDesc =>
      'Completar 15 rutinas de ejercicio esta semana';

  @override
  String get challengeSleepMaster => 'Maestro del sueño';

  @override
  String get challengeSleepMasterDesc =>
      'Registrar 8+ horas de sueño durante 5 días';

  @override
  String get performanceDashboard => 'PANEL DE RENDIMIENTO';

  @override
  String get tierA => 'NIVEL A';

  @override
  String get tierB => 'NIVEL B';

  @override
  String get tierC => 'NIVEL C';

  @override
  String get tierD => 'NIVEL D';

  @override
  String get tierE => 'NIVEL E';

  @override
  String get maxTierReached => 'NIVEL MÁXIMO ALCANZADO';

  @override
  String nextTierHint(String tier, String pts) {
    return 'Siguiente: $tier · +$pts pts necesarios';
  }

  @override
  String get premiumBadge => 'Premium';

  @override
  String get manageRoutines => 'Gestionar rutinas';

  @override
  String get manageRoutinesSubtitle =>
      'Mostrar u ocultar rutinas de tu lista diaria';

  @override
  String nVisibleOfTotal(String visible, String total) {
    return '$visible de $total activas';
  }

  @override
  String get showAll => 'Mostrar todo';

  @override
  String get hideAll => 'Ocultar todo';

  @override
  String get heightAnalysis => 'Análisis de altura';

  @override
  String get heightVsPopulation => 'Tu posición en la curva de crecimiento CDC';

  @override
  String get globalAveragesTable => 'Altura media por edad (CDC)';

  @override
  String get standingTall => 'Altura destacada';

  @override
  String get standingAboveAverage => 'Por encima de la media';

  @override
  String get standingBelowAverage => 'Por debajo de la media';

  @override
  String get standingShort => 'Por debajo de tu edad';

  @override
  String get yourHeightStanding => 'TU POSICIÓN DE ALTURA';

  @override
  String get bellCurveCaption => 'Cómo se distribuye la altura a tu edad';

  @override
  String get bellShorterThanYou => 'más bajos que tú';

  @override
  String get yourHeight => 'Tú';

  @override
  String peerAvg(int age) {
    return 'Prom. edad $age';
  }

  @override
  String get aboveAvg => 'Sobre prom.';

  @override
  String get belowAvg => 'Bajo prom.';

  @override
  String get whoDataSource => 'Curvas de crecimiento CDC de EE. UU.';

  @override
  String get percentileShort5 => 'P5';

  @override
  String get percentileShort50 => 'P50';

  @override
  String get percentileShort95 => 'P95';

  @override
  String get youLabel => 'Tú';

  @override
  String get avgHeightLabel => 'PROM';

  @override
  String get percentileLabel => 'PCT';

  @override
  String get diffLabel => 'DIFE';

  @override
  String get whoSourceNote =>
      'Fuente: curvas de crecimiento CDC 2000 de EE. UU. (altura para la edad, de 2 a 20 años). Los percentiles te comparan con la población de EE. UU. y pueden variar según el país.';

  @override
  String get quickPhotos => 'Fotos';

  @override
  String get quickPosture => 'Postura';

  @override
  String get quickWellness => 'Bienestar';

  @override
  String get quickRecipes => 'Recetas';

  @override
  String get wellnessTitle => 'Seguimiento de bienestar';

  @override
  String get wellnessHeader => 'BIENESTAR';

  @override
  String get wellnessSubtitle =>
      'Sigue los factores que afectan tu crecimiento';

  @override
  String get caffeineToday => 'Cafeína hoy';

  @override
  String get withinLimits => 'Dentro de límites saludables';

  @override
  String get approachingLimit => 'Acercándose al límite';

  @override
  String get overLimit => 'Sobre el límite, afecta a la HGH';

  @override
  String get resetToday => 'Reiniciar hoy';

  @override
  String get stressToday => 'Estrés hoy';

  @override
  String get stressVeryCalmLabel => 'Muy tranquilo, óptimo para crecer';

  @override
  String get stressCalmLabel => 'Tranquilo';

  @override
  String get stressNeutralLabel => 'Neutral';

  @override
  String get stressStressedLabel => 'Estresado';

  @override
  String get stressVeryStressedLabel =>
      'Muy estresado, el cortisol bloquea la HGH';

  @override
  String get stressTapToLog => 'Toca para registrar cómo te sientes';

  @override
  String get todaysJournal => 'Diario de hoy';

  @override
  String get journalNoNote => '(sin nota)';

  @override
  String get journalEdit => 'Editar';

  @override
  String get journalHowWasToday => '¿Cómo te fue hoy?';

  @override
  String get journalSaved => 'Diario guardado · +5 XP';

  @override
  String get journalSaveEntry => 'Guardar';

  @override
  String get weeklyInsight => 'Análisis semanal';

  @override
  String get weeklyInsightCaffeine => 'CAFEÍNA';

  @override
  String get weeklyInsightStress => 'ESTRÉS';

  @override
  String get weeklyInsightMood => 'ÁNIMO';

  @override
  String get wellnessInfoTitle => 'Por qué importa el bienestar';

  @override
  String get wellnessInfoBody =>
      'La cafeína interfiere con el sueño profundo, cuando se libera la mayor parte de la hormona del crecimiento (HGH). El estrés crónico eleva el cortisol, que suprime directamente la HGH. Llevar un diario te ayuda a mantener hábitos que apoyan el crecimiento.';

  @override
  String get wellnessInfoGotIt => 'Entendido';

  @override
  String get insightCaffeineHigh =>
      'Tu cafeína está alta esta semana. Redúcela para dormir mejor y ayudar a la HGH.';

  @override
  String get insightStressHigh =>
      'Tu estrés está alto esta semana. Prueba ejercicios de respiración: el cortisol bloquea el crecimiento.';

  @override
  String get insightMoodLow =>
      'El ánimo ha estado bajo últimamente. La luz solar, el sueño y el ejercicio suave ayudan.';

  @override
  String get insightGreat =>
      'Gran equilibrio esta semana. Tu bienestar apoya un crecimiento óptimo.';

  @override
  String get insightDefault =>
      'Tu bienestar va por buen camino. Sigue registrando para análisis más profundos.';

  @override
  String get insightNeedMoreData => 'Registra unos días más para ver análisis.';

  @override
  String get progressPhotosTitle => 'Fotos de progreso';

  @override
  String get progressPhotosHeader => 'FOTOS DE PROGRESO';

  @override
  String get progressPhotosSubtitle => 'Sigue tu recorrido visual';

  @override
  String get addProgressPhoto => 'Añadir foto';

  @override
  String get captureJourney => 'Captura tu recorrido visual';

  @override
  String get takePhoto => 'Tomar foto';

  @override
  String get chooseFromLibrary => 'Elegir de la galería';

  @override
  String get deletePhotoTitle => '¿Eliminar foto?';

  @override
  String get deletePhotoBody =>
      'Esta foto se eliminará de tu línea de progreso.';

  @override
  String get timelineTab => 'Línea temporal';

  @override
  String photoLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'fotos',
      one: 'foto',
    );
    return '$_temp0';
  }

  @override
  String photoGainInDays(String cm, int days, String unit) {
    return '$cm $unit en $days días';
  }

  @override
  String dayLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'días',
      one: 'día',
    );
    return '$_temp0';
  }

  @override
  String cmGained(String unit) {
    return '$unit ganados';
  }

  @override
  String get firstPhotoMessage =>
      'Toma tu primera foto para empezar a seguir tu progreso visual.';

  @override
  String get takeFirstPhoto => 'Primera foto';

  @override
  String get beforeAfter => 'ANTES / DESPUÉS';

  @override
  String get beforeLabel => 'ANTES';

  @override
  String get afterLabel => 'DESPUÉS';

  @override
  String get yourHeightDialog => 'Tu altura';

  @override
  String get heightDialogMessage => 'Escribe tu altura actual para esta foto';

  @override
  String get postureAnalysisTitle => 'Análisis de postura';

  @override
  String get postureCoachHeader => 'COACH DE POSTURA';

  @override
  String get postureCoachSubtitle => 'Revisión con tu foto de perfil';

  @override
  String get latestScore => 'ÚLTIMA PUNTUACIÓN';

  @override
  String get latestAnalysis => 'ÚLTIMO ANÁLISIS';

  @override
  String get headPosition => 'Posición de la cabeza';

  @override
  String get progressLabel => 'PROGRESO';

  @override
  String get choosePhotoSource => 'Elegir fuente de foto';

  @override
  String get sideProfileHint => 'Perfil lateral, cuerpo completo en el cuadro';

  @override
  String get howToTakePhoto => 'CÓMO TOMAR LA FOTO';

  @override
  String get takePosturePhoto => 'Foto de postura';

  @override
  String get postureExcellent => 'Excelente';

  @override
  String get postureGood => 'Bueno';

  @override
  String get postureNeedsWork => 'Necesita mejorar';

  @override
  String get posturePoor => 'Floja';

  @override
  String get recommendedExercises => 'EJERCICIOS RECOMENDADOS';

  @override
  String get postureWallStand => 'Postura en la pared';

  @override
  String get postureWallStandDesc =>
      'Ponte de espaldas contra la pared 2 minutos al día.';

  @override
  String get postureChestOpener => 'Apertura de pecho';

  @override
  String get postureChestOpenerDesc =>
      'Abre los pectorales tensos que tiran los hombros hacia adelante.';

  @override
  String get postureChinTucks => 'Retracción de mentón';

  @override
  String get postureChinTucksDesc =>
      'Corrige la cabeza adelantada, 3×10 repeticiones.';

  @override
  String get postureDeadbug => 'Deadbug';

  @override
  String get postureDeadbugDesc =>
      'Fortalece el core profundo para control de la lordosis.';

  @override
  String get recipesTitle => 'Recetas';

  @override
  String get recipesHeader => 'RECETAS';

  @override
  String get recipesSubtitle => 'Alimenta tu crecimiento';

  @override
  String get recipesCategoryAll => 'Todas';

  @override
  String get recipesCategoryBreakfast => 'Desayuno';

  @override
  String get recipesCategoryLunch => 'Almuerzo';

  @override
  String get recipesCategoryDinner => 'Cena';

  @override
  String get recipesCategorySnack => 'Merienda';

  @override
  String get recipesGoalAll => 'Todos';

  @override
  String get recipeDiffEasy => 'Fácil';

  @override
  String get recipeDiffMedium => 'Media';

  @override
  String get recipeDiffHard => 'Difícil';

  @override
  String get recipesFilterType => 'TIPO';

  @override
  String get recipesFilterNutrient => 'RICO EN';

  @override
  String get recipesGoalVitaminD => 'Vitamina D';

  @override
  String get recipesGoalZinc => 'Zinc';

  @override
  String get recipesGoalMagnesium => 'Magnesio';

  @override
  String recipesCountLabel(int count) {
    return '$count recetas';
  }

  @override
  String get recipeIngredients => 'Ingredientes';

  @override
  String get recipeSteps => 'Preparación';

  @override
  String get recipesGoalProtein => 'Alto en proteína';

  @override
  String get recipesGoalCalcium => 'Calcio';

  @override
  String get recipesGoalOmega3 => 'Omega-3';

  @override
  String get recipesGoalIron => 'Hierro';

  @override
  String get recipesNoMatch => 'Ninguna receta coincide con estos filtros';

  @override
  String get recipesIngredients => 'Ingredientes';

  @override
  String get recipesInstructions => 'Instrucciones';

  @override
  String get recipesClose => 'CERRAR';

  @override
  String get recipesAboutTitle => 'Acerca de las recetas';

  @override
  String get recipesAboutBody =>
      'Recetas seleccionadas para alimentar tu crecimiento. Filtra por tipo de comida u objetivo nutricional para encontrar la mejor opción.';

  @override
  String get animHintSpinalDecomp => 'Estiramiento de hombros y espalda';

  @override
  String get animHintGravityReversal => 'Relajación de la espalda';

  @override
  String get animHintImpactBones => 'Impacto que fortalece los huesos';

  @override
  String get animHintHighImpact => 'Alto impacto para los huesos';

  @override
  String get animHintMetabolicBurst => 'Entrenamiento metabólico intenso';

  @override
  String get animHintFullBodyStretch => 'Estiramiento completo al despertar';

  @override
  String get animHintSpinalExtension => 'Extensión de la columna';

  @override
  String get animHintCervicalDecomp => 'Relajación del cuello';

  @override
  String get animHintShoulderMobility => 'Movilidad de hombros';

  @override
  String get animHintFullBodyMotion => 'Movimiento corporal completo';

  @override
  String get animHintPosteriorChain => 'Estiramiento de la cadena posterior';

  @override
  String get animHintMuscleGrowth => 'Combustible de crecimiento muscular';

  @override
  String get animHintBoneDensity => 'Apoyo a la densidad ósea';

  @override
  String get animHintSpinalDisc => 'Hidratación de los discos';

  @override
  String get animHintCleanNutrition => 'Alimentación sana';

  @override
  String get animHintIgf1 => 'Optimización del IGF-1';

  @override
  String get animHintHghAmino => 'Aminoácido precursor de la HGH';

  @override
  String get animHintCalciumAbsorption => 'Absorción de calcio';

  @override
  String get animHintSpinalAlignment => 'Alineación de la columna';

  @override
  String get animHintPostureCorrection => 'Corrección de la postura';

  @override
  String get animHintMindBody => 'Equilibrio mente-cuerpo';

  @override
  String get animHintCoreStability => 'Estabilidad del core';

  @override
  String get animHintLegPower => 'Fuerza de piernas';

  @override
  String get animHintVerticalPower => 'Potencia vertical';

  @override
  String get animHintHghSurge => 'Entrenamiento de alta intensidad';

  @override
  String get animHintPeakHgh => 'Pico de liberación de HGH';

  @override
  String get animHintMelatonin => 'Optimización de melatonina';

  @override
  String get animHintDeepSleep => 'Preparar un sueño profundo';

  @override
  String get animHintSleepOpt => 'Optimización del sueño';

  @override
  String get animHintExercise => 'Ejercicio';

  @override
  String get formMorningStretch =>
      'Empieza girando el cuello y sigue con estiramientos de todo el cuerpo. Mantén cada uno de 20 a 30 segundos, sin rebotes.';

  @override
  String get formBarHanging =>
      'Agarra la barra a la anchura de los hombros, relaja el cuerpo y siente el estiramiento en hombros y espalda. Evita balancearte.';

  @override
  String get formCobraStretch =>
      'Túmbate boca abajo con las manos bajo los hombros. Sube el torso despacio sin despegar la cadera del suelo. Mira hacia arriba.';

  @override
  String get formJumping =>
      'Haz sentadillas con salto o salta la cuerda. Cae suave sobre la parte delantera de los pies. Descansa 30 segundos entre series.';

  @override
  String get formSwimmingBasketball =>
      'Elige natación (crol o espalda) o baloncesto. Céntrate en saltar, estirar los brazos y mover todo el cuerpo.';

  @override
  String get formEveningYoga =>
      'Haz posturas suaves: gato-vaca, niño, perro boca abajo y flexión hacia delante. Respira hondo y mantén cada una de 30 a 60 segundos.';

  @override
  String get formSprintIntervals =>
      'Calienta 5 minutos y luego esprinta a tope 30 segundos. Camina o trota 90 segundos para recuperarte. Repite.';

  @override
  String get formHiitWorkout =>
      'Haz burpees, escaladores y sentadillas con salto a máxima intensidad durante 45 segundos y descansa 15.';

  @override
  String get formSquats =>
      'Pies a la anchura de los hombros. Baja hasta que los muslos queden paralelos al suelo. Espalda recta y rodillas detrás de los dedos.';

  @override
  String get formDeadliftStretch =>
      'Pies a la anchura de la cadera, inclínate desde la cadera con la espalda plana. Busca los dedos de los pies y siente el estiramiento en isquiotibiales y espalda.';

  @override
  String get formOverheadPress =>
      'De pie y con la espalda recta, sube los brazos por encima de la cabeza hasta estirarlos. Usa poco peso o ninguno. Aprieta el abdomen y no arquees la espalda.';

  @override
  String get formSkippingRope =>
      'Salta con los dos pies y cae suave sobre la parte delantera. Haz saltos bajos y constantes. Descansa entre series.';

  @override
  String get formPilatesCore =>
      'Haz plancha, dead bug, bird dog, puente y elevaciones de piernas. Céntrate en moverte con control y en respirar.';

  @override
  String get formInversionHang =>
      'Usa una mesa de inversión o botas antigravedad. Empieza con poca inclinación y auméntala poco a poco. Que cada vez dure poco.';

  @override
  String get formProtein =>
      'Reparte la proteína en 3-4 comidas. Incluye huevos, pollo, pescado, lácteos y legumbres.';

  @override
  String get formCalciumVitaminD =>
      'Toma 3 raciones de lácteos al día y recibe 15 minutos de sol para que tu cuerpo produzca vitamina D.';

  @override
  String get formWater =>
      'Bebe agua de forma constante durante el día. Lleva una botella contigo y pon recordatorios cada hora.';

  @override
  String get formAvoidJunk =>
      'Cambia la comida rápida por alimentos naturales. Sustituye las bebidas azucaradas por agua. Lee las etiquetas y evita los ingredientes procesados.';

  @override
  String get formZincIntake =>
      'Incluye carne roja, semillas de calabaza, garbanzos, anacardos y ostras en tu dieta. Apunta a 8-11 mg al día.';

  @override
  String get formVitaminDSunlight =>
      'Expón los brazos y la cara al sol directo durante 15 minutos, mejor antes del mediodía. Para tan poco tiempo no necesitas protector solar.';

  @override
  String get formArginineFoods =>
      'Incluye frutos secos, semillas, pavo, pollo, soja y lácteos en tus comidas. Mejor antes de dormir.';

  @override
  String get formDailyCalories =>
      'Reparte tus calorías en 3-5 comidas y no te saltes el desayuno. Prioriza alimentos integrales frente a calorías vacías.';

  @override
  String get formQualitySleep =>
      'Acuéstate antes de las 22:00. Mantén la habitación oscura y fresca. Nada de cafeína después de las 14:00.';

  @override
  String get formNoScreen =>
      'Pon una alarma 1 hora antes de dormir. Aparta todas las pantallas. Lee un libro o haz estiramientos suaves en su lugar.';

  @override
  String get formSleepEnvironment =>
      'Usa cortinas opacas, mantén la habitación a 18-20 °C y apaga todas las luces. Duerme en un colchón y una almohada cómodos.';

  @override
  String get formPreSleepRoutine =>
      'Empieza 30 minutos antes de dormir: baja las luces, lee un libro, haz ejercicios de respiración y evita lo que te active.';

  @override
  String get formPostureCheck =>
      'Ponte de pie con los hombros atrás y abajo. Activa un poco el abdomen. Imagina un hilo que tira de tu coronilla hacia arriba.';

  @override
  String get formWallStand =>
      'Talones, glúteos, omóplatos y cabeza tocando la pared. Aguanta 5 minutos. Respira con normalidad.';

  @override
  String get formNeckStretches =>
      'Inclina la cabeza despacio a cada lado, hacia delante y hacia atrás. Mantén cada dirección 30 segundos. No fuerces.';

  @override
  String get formShoulderRolls =>
      'Gira los hombros 15 veces hacia delante y 15 hacia atrás. Sigue con aperturas de pecho de 20 segundos.';

  @override
  String get sciMorningStretch =>
      'El estiramiento matutino alivia la rigidez de la noche y pone los músculos en marcha';

  @override
  String get sciBarHanging =>
      'Colgarse estira los hombros y la espalda y trabaja la fuerza de agarre. Cualquier cambio de altura es temporal';

  @override
  String get sciCobraStretch =>
      'La postura de la cobra abre el pecho y alivia la rigidez de pasar mucho tiempo sentado';

  @override
  String get sciJumping =>
      'Los saltos de alto impacto cargan los huesos y ayudan a fortalecerlos en la adolescencia';

  @override
  String get sciSwimmingBasketball =>
      'La natación y el baloncesto mejoran la forma física, la coordinación y la fuerza, y los saltos del baloncesto ayudan a fortalecer los huesos';

  @override
  String get sciEveningYoga =>
      'El yoga por la noche ayuda a desconectar y relaja los músculos antes de dormir';

  @override
  String get sciSprintIntervals =>
      'Los sprints cortos con pausas caminando mejoran la forma física y la fuerza de piernas';

  @override
  String get sciHiitWorkout =>
      'El entrenamiento por intervalos de alta intensidad mejora la forma física y la fuerza';

  @override
  String get sciSquats =>
      'Las sentadillas con peso corporal fortalecen las piernas y los músculos de la postura';

  @override
  String get sciDeadliftStretch =>
      'Estiramiento de peso muerto para isquiotibiales flexibles y una espalda más fuerte';

  @override
  String get sciOverheadPress =>
      'El press sobre la cabeza fortalece los hombros y los músculos de la postura';

  @override
  String get sciSkippingRope =>
      'Saltar la cuerda de forma repetida carga los huesos de las piernas y ayuda a fortalecerlos';

  @override
  String get sciPilatesCore =>
      'Un core fuerte sostiene la alineación de la columna y tu postura';

  @override
  String get sciInversionHang =>
      'La inversión puede relajar los músculos de la espalda. Cualquier cambio de altura es temporal';

  @override
  String get sciProtein =>
      'La proteína aporta los aminoácidos que tus huesos y músculos necesitan para crecer, sobre todo en los estirones';

  @override
  String get sciCalciumVitaminD =>
      'El calcio y la vitamina D son la base de la densidad ósea y del crecimiento de los huesos en longitud';

  @override
  String get sciWater =>
      'Hidratarte bien lleva nutrientes a los cartílagos de crecimiento y mantiene sano el cartílago de las articulaciones';

  @override
  String get sciAvoidJunk =>
      'Los ultraprocesados y el azúcar causan inflamación y picos de insulina que frenan la secreción de hormona del crecimiento';

  @override
  String get sciZincIntake =>
      'El zinc es esencial para producir hormona del crecimiento';

  @override
  String get sciVitaminDSunlight =>
      'La vitamina D es clave para absorber el calcio y para el crecimiento de los huesos';

  @override
  String get sciArginineFoods =>
      'La L-arginina estimula la secreción de hormona del crecimiento';

  @override
  String get sciDailyCalories =>
      'Un déficit calórico sostenido reduce el IGF-1 y debilita los pulsos de hormona del crecimiento, ralentizando directamente el crecimiento lineal en la adolescencia';

  @override
  String get sciQualitySleep =>
      'El 70-80% de la hormona del crecimiento del día se libera en el sueño profundo, sobre todo entre las 22:00 y las 2:00';

  @override
  String get sciNoScreen =>
      'La luz azul de las pantallas frena la melatonina, retrasa el momento de dormirte y empeora el sueño profundo';

  @override
  String get sciSleepEnvironment =>
      'Una habitación oscura y fresca favorece la melatonina y la hormona del crecimiento';

  @override
  String get sciPreSleepRoutine =>
      'Una rutina constante antes de dormir mejora la calidad del sueño profundo un 23%';

  @override
  String get sciPostureCheck =>
      'Una buena postura puede hacerte parecer 2-3 cm más alto al instante y evita que la columna se comprima';

  @override
  String get sciWallStand =>
      'Apoyarte en la pared entrena la memoria muscular de tu postura para mantener la columna alineada todo el día';

  @override
  String get sciNeckStretches =>
      'Los estiramientos de cuello alivian la compresión y mejoran la alineación cervical';

  @override
  String get sciShoulderRolls =>
      'Abrir los hombros corrige la postura encorvada y puede hacerte parecer 1-2 cm más alto';

  @override
  String get muscleSpine => 'Columna';

  @override
  String get muscleLegs => 'Piernas';

  @override
  String get muscleBack => 'Espalda';

  @override
  String get muscleShoulders => 'Hombros';

  @override
  String get muscleArms => 'Brazos';

  @override
  String get muscleCore => 'Abdomen';

  @override
  String get muscleChest => 'Pecho';

  @override
  String get muscleCalves => 'Pantorrillas';

  @override
  String get muscleFullBody => 'Cuerpo entero';

  @override
  String get muscleHips => 'Caderas';

  @override
  String get muscleBones => 'Huesos';

  @override
  String get muscleMuscles => 'Músculos';

  @override
  String get muscleNeck => 'Cuello';

  @override
  String get muscleUpperSpine => 'Columna sup.';

  @override
  String get muscleUpperBack => 'Espalda alta';

  @override
  String get createRoutine => 'Crear rutina';

  @override
  String get createRoutineTitle => 'Crear rutina personalizada';

  @override
  String get createRoutineSubtitle => 'Crea tu propia rutina diaria';

  @override
  String get routineIcon => 'Icono';

  @override
  String get routineTitleField => 'Título';

  @override
  String get routineDescField => 'Descripción';

  @override
  String get routineDescHint => 'Resumen corto de la rutina';

  @override
  String get routineCategoryField => 'Categoría';

  @override
  String get routineDifficultyField => 'Dificultad';

  @override
  String get routineDurationField => 'Duración';

  @override
  String get routineSetsRepsField => 'Series x repeticiones';

  @override
  String get routineFormField => 'Instrucciones';

  @override
  String get routineFormHint => 'Opcional: cómo hacer esta rutina';

  @override
  String get diffBeginner => 'Principiante';

  @override
  String get diffIntermediate => 'Intermedio';

  @override
  String get diffAdvanced => 'Avanzado';

  @override
  String get catExercise => 'Ejercicio';

  @override
  String get catNutrition => 'Nutrición';

  @override
  String get catSleep => 'Sueño';

  @override
  String get catPosture => 'Postura';

  @override
  String get postureTip1 => 'Ponte de lado (de perfil) a la cámara.';

  @override
  String get postureTip2 => 'Mantén unos 2 metros de distancia de la cámara.';

  @override
  String get postureTip3 => 'Brazos relajados, mirada al frente.';

  @override
  String get postureTip4 => 'Lleva ropa ajustada para una puntuación precisa.';

  @override
  String get postureTip5 => 'Busca buena luz y un fondo liso.';

  @override
  String get kyphosisLabel => 'Cifosis (espalda alta)';

  @override
  String get lordosisLabel => 'Lordosis (espalda baja)';

  @override
  String get analyzingPosture => 'ANALIZANDO TU POSTURA';

  @override
  String get privacyPolicy => 'Política de privacidad';

  @override
  String get termsOfService => 'Términos del servicio';

  @override
  String version(String ver) {
    return 'Versión $ver';
  }

  @override
  String get rateApp => 'Valora BeTaller';

  @override
  String get rateAppSubtitle => '¡Tu opinión nos ayuda a crecer!';

  @override
  String get unitSystem => 'Sistema de unidades';

  @override
  String get unitMetric => 'Métrico (cm, kg)';

  @override
  String get unitImperial => 'Imperial (ft-in, lbs)';

  @override
  String get healthDisclaimer => 'Aviso de salud';

  @override
  String get healthDisclaimerBody =>
      'BeTaller ofrece orientación general de bienestar y ejercicio. Los resultados varían según la edad, la genética y factores personales. Esta app no da consejo médico. Los ejercicios se centran en mejorar la postura, la salud de la columna y el apoyo a la hormona del crecimiento con hábitos naturales. Consulta a un profesional de la salud antes de empezar un nuevo programa de ejercicio o nutrición. Tras el cierre de los cartílagos de crecimiento (normalmente entre los 18 y los 25), los cambios de altura vienen sobre todo de mejorar la postura.';

  @override
  String routineProteinAmountDesc(int grams) {
    return 'Consume hoy al menos $grams g de proteína, según tu peso.';
  }

  @override
  String routineWaterAmountDesc(String liters) {
    return 'Bebe hoy al menos $liters L de agua, según tu peso.';
  }

  @override
  String routineCalorieAmountDesc(int kcal) {
    return 'Intenta consumir hoy unas $kcal kcal para impulsar el crecimiento.';
  }

  @override
  String routineVitaminDAmountDesc(int iu) {
    return 'Consume hoy $iu UI de vitamina D, con sol, alimentos o un suplemento.';
  }

  @override
  String routineZincAmountDesc(int mg) {
    return 'Consume hoy $mg mg de zinc para apoyar la producción de hormona del crecimiento.';
  }

  @override
  String get nutritionSupplementsTitle => 'SUPLEMENTOS';

  @override
  String get nutritionSupplementsDisclaimer =>
      'Apoyo opcional, no sustituye a la comida. Habla con un médico antes de empezar cualquier suplemento, sobre todo si eres menor de 18 años.';

  @override
  String get supplementVitaminDName => 'Vitamina D3';

  @override
  String get supplementVitaminDDose => '3.000 UI';

  @override
  String get supplementVitaminDBenefit =>
      'Mejora la absorción de calcio para la densidad ósea y la salud de los cartílagos de crecimiento';

  @override
  String get supplementZincName => 'Zinc';

  @override
  String get supplementZincDose => '8-11 mg';

  @override
  String get supplementZincBenefit =>
      'Un mineral clave para la producción de hormona del crecimiento';

  @override
  String get supplementMagnesiumName => 'Magnesio';

  @override
  String get supplementMagnesiumDose => '300-400 mg';

  @override
  String get supplementMagnesiumBenefit =>
      'Favorece la fase de sueño profundo, cuando se libera la mayor parte de la hormona del crecimiento';

  @override
  String get supplementCalciumName => 'Calcio';

  @override
  String get supplementCalciumDose => '1.000-1.300 mg';

  @override
  String get supplementCalciumBenefit =>
      'El componente principal de la densidad ósea y los cartílagos de crecimiento';

  @override
  String get supplementOmega3Name => 'Omega-3';

  @override
  String get supplementOmega3Dose => '1.000 mg';

  @override
  String get supplementOmega3Benefit =>
      'Reduce la inflamación y favorece el buen funcionamiento de los cartílagos de crecimiento';

  @override
  String get supplementCollagenName => 'Colágeno + vitamina C';

  @override
  String get supplementCollagenDose => '10 g + 500 mg';

  @override
  String get supplementCollagenBenefit =>
      'La vitamina C ayuda a tu cuerpo a usar el colágeno para formar cartílago y matriz ósea';

  @override
  String get sciSourcePrefix => 'Fuente: ';

  @override
  String get program => 'Programa';

  @override
  String get todaysExercises => 'EJERCICIOS DE HOY';

  @override
  String get dailyNutritionPlan => 'PLAN DE NUTRICIÓN DIARIO';

  @override
  String get nutritionGoalsComplete =>
      '🎉 ¡Todos los objetivos nutricionales completados!';

  @override
  String get nutritionGoalsIncomplete =>
      'Completa tus objetivos nutricionales para un crecimiento óptimo';

  @override
  String get postureDetectingAlignment =>
      'Detectando la alineación de la columna...';

  @override
  String get testimonial1 =>
      'No tenía esperanza por mi edad, pero crecí con BeTaller. Mi confianza nunca fue tan alta.';

  @override
  String get testimonialDuration1 => '4 meses';

  @override
  String get testimonial2 =>
      'Todos decían que ya no podía crecer. Usé BeTaller y sorprendí a todos.';

  @override
  String get testimonialDuration2 => '3 meses';

  @override
  String get testimonial3 =>
      'Después de las rutinas, crecí y mi postura mejoró. Todos notaron la diferencia.';

  @override
  String get testimonialDuration3 => '6 meses';

  @override
  String get testimonial4 =>
      'Todavía estoy en fase de crecimiento y el efecto de BeTaller es increíble.';

  @override
  String get testimonialDuration4 => '3 meses';

  @override
  String get testimonial5 =>
      'Noté una diferencia real rápidamente. Lo recomiendo totalmente.';

  @override
  String get testimonialDuration5 => '4 meses';

  @override
  String get designedForYou => 'Diseñado para ti';

  @override
  String get designedForYouDesc =>
      'BeTaller está hecho para que alcances tu límite genético y hasta lo superes. Cada función, para ti.';

  @override
  String get greetingAllDone => '¡Gran trabajo! 🎯';

  @override
  String get greetingAllDoneSub => 'Has completado las tareas de hoy.';

  @override
  String greetingStreak30(int streak) {
    return 'Racha de $streak días. Nivel legendario.';
  }

  @override
  String greetingStreak7(int streak) {
    return 'Racha de $streak días. Sigue así.';
  }

  @override
  String greetingStreak3(int streak) {
    return '$streak días seguidos. La mayoría abandona. Tú no.';
  }

  @override
  String get greetingMorning =>
      'Buenos días. Un nuevo día, una nueva oportunidad.';

  @override
  String get greetingAfternoon => 'Hoy es un gran día para empezar tu racha.';

  @override
  String get greetingEvening => 'Completa tus tareas, inicia tu racha.';

  @override
  String get todayCompleted => 'Hoy completado ✓';

  @override
  String get todayGoals => 'Objetivos de hoy';

  @override
  String get challengesLabel => 'Desafíos';

  @override
  String get dailyChallengesLabel => 'DESAFÍOS DIARIOS';

  @override
  String get expiresTonight => 'Expira esta noche';

  @override
  String get allChallengesCompleted => 'Todos completados ✓';

  @override
  String get challengesLoading => 'Nuevos desafíos pronto.';

  @override
  String get challengesLoadingTitle => 'Desafíos diarios';

  @override
  String get behindPace => 'Vas atrasado';

  @override
  String get growthTracking => 'Seguimiento de crecimiento';

  @override
  String get growthEmptyFirst => 'Registra tu primera altura para empezar.';

  @override
  String get growthEmptySecond => 'Añade tu 2.ª medición para ver el gráfico.';

  @override
  String get growthSectionLabel => 'CRECIMIENTO';

  @override
  String get generalPerformance => 'RENDIMIENTO GENERAL';

  @override
  String get analysisBalance => 'Tu equilibrio';

  @override
  String get analysisWeakest => 'Tu punto más débil';

  @override
  String get analysisPrediction => 'Estimación de altura';

  @override
  String get analysisComparison => 'Comparación';

  @override
  String get analysisGrowth => 'Estado del crecimiento';

  @override
  String get analysisWeakestHint =>
      'Aquí es donde más rápido puedes subir tu puntuación.';

  @override
  String get exploreLabel => 'EXPLORAR';

  @override
  String get explorePosture => 'Análisis de postura';

  @override
  String get explorePostureSub => 'Análisis y consejos de postura';

  @override
  String get explorePhotos => 'Fotos de progreso';

  @override
  String get explorePhotosSub => 'Sigue tu transformación con fotos';

  @override
  String get exploreNutrition => 'Nutrición';

  @override
  String get exploreNutritionSub => 'Guía de proteínas, calcio y vitaminas';

  @override
  String get exploreHealth => 'Seguimiento de salud';

  @override
  String get exploreHealthSub => 'Seguimiento de estrés, cafeína y bienestar';

  @override
  String get exploreRecipes => 'Recetas de crecimiento';

  @override
  String get exploreRecipesSub => 'Recetas que apoyan el crecimiento';

  @override
  String get educationLabel => 'EDUCACIÓN';

  @override
  String get educationTitle => 'Ciencia del\ncrecimiento';

  @override
  String get educationSubtitle => 'Contenido experto, investigación y guías';

  @override
  String get aiAnalysisLabel => 'ANÁLISIS DE CRECIMIENTO';

  @override
  String get peerCompareLabel => 'COMPARAR CON TU EDAD';

  @override
  String peerCompareText(int topPct) {
    return 'Estás en el top $topPct% de tu edad';
  }

  @override
  String get notifWaterTitle => '💧 ¡No olvides beber agua!';

  @override
  String get notifWaterBody =>
      '¿Llegaste a tu objetivo de agua? ¡Bebe otro vaso!';

  @override
  String get notifMorningTitle => '🌅 ¡Buenos días! Hora de moverte';

  @override
  String get notifMorningBody =>
      '¡Haz tus estiramientos de la mañana! 10 minutos para columna y piernas.';

  @override
  String get notifRoutineTitle => '🔥 ¡Completa tus rutinas!';

  @override
  String get notifRoutineBody =>
      'Revisa tus rutinas antes de que acabe el día.';

  @override
  String get notifProteinTitle => '🥚 ¡Día de proteínas!';

  @override
  String get notifProteinBody =>
      '¡Empieza la semana con fuerza! Proteína en cada comida.';

  @override
  String get notifNewWeekTitle => '✨ ¡Nueva semana!';

  @override
  String get notifNewWeekBody =>
      'No te saltes tus rutinas esta semana. ¡Pequeños pasos, grandes cambios!';

  @override
  String get notifSleepTitle => '😴 ¡A dormir!';

  @override
  String get notifSleepBody =>
      'La hormona del crecimiento está al máximo entre las 22:00 y las 2:00. ¡Suelta el teléfono!';

  @override
  String get notifPostureTitle => '🧍 ¡Revisa tu postura!';

  @override
  String get notifPostureBody =>
      'Espalda recta, hombros atrás. ¡Una buena postura = 2-3 cm!';

  @override
  String get notifVitaminDTitle => '☀️ ¡Hora de la vitamina D!';

  @override
  String get notifVitaminDBody =>
      '¡15 min de sol! La vitamina D ayuda a absorber el calcio.';

  @override
  String get notifMidweekTitle => '✨ ¡Ya vas por la mitad!';

  @override
  String get notifMidweekBody =>
      'Mitad de semana. Crecer pide paciencia, ¡y la constancia gana!';

  @override
  String get notifScreenTitle => '📵 ¡Pantallas apagadas!';

  @override
  String get notifScreenBody =>
      'Sin pantallas 1 h antes de dormir. ¡La luz azul bloquea la melatonina!';

  @override
  String get notifJumpTitle => '🦘 ¡A saltar!';

  @override
  String get notifJumpBody =>
      'Saltar ayuda a fortalecer los huesos. ¡Prueba 3 x 20 repeticiones!';

  @override
  String get notifCalciumTitle => '🥛 ¡Hora del calcio!';

  @override
  String get notifCalciumBody =>
      'Un vaso de leche o un yogur. ¡El calcio es clave para tus huesos!';

  @override
  String get notifPostureCheckTitle => '🧍 ¡Revisa tu postura!';

  @override
  String get notifPostureCheckBody =>
      '¡No dobles el cuello hacia el teléfono! Siéntate y camina con la espalda recta.';

  @override
  String get notifWeekendTitle => '✨ Motivación de fin de semana';

  @override
  String get notifWeekendBody =>
      '¡No te saltes tus rutinas el fin de semana! La disciplina es de cada día.';

  @override
  String get notifWeeklyProgressTitle => '📊 Progreso semanal';

  @override
  String get notifWeeklyProgressBody => '¿Qué tal tu semana? ¡Mira tu gráfico!';

  @override
  String get notifMeasureTitle => '📏 ¡Medición semanal!';

  @override
  String get notifMeasureBody =>
      '¡Mídete y registra tu altura! Por la mañana es más preciso.';

  @override
  String get notifEarlySleepTitle => '😴 ¡A dormir temprano!';

  @override
  String get notifEarlySleepBody =>
      '¡Mañana es lunes! Empieza bien la semana: duerme al menos 8 horas.';

  @override
  String get notifStreak3Title => '🔥 ¡Racha de 3 días!';

  @override
  String get notifStreak3Body =>
      '¡Gran inicio! 3 días seguidos. ¡Sigue hasta 7!';

  @override
  String get notifStreak7Title => '🏆 ¡1 semana de racha!';

  @override
  String get notifStreak7Body => '¡Increíble! ¡7 días seguidos de rutinas!';

  @override
  String get notifStreak14Title => '⭐ ¡2 semanas de racha!';

  @override
  String get notifStreak14Body =>
      '¡14 días de disciplina! Tu cuerpo empieza a cambiar.';

  @override
  String get notifStreak30Title => '👑 ¡1 mes de racha!';

  @override
  String get notifStreak30Body => '¡30 días! ¡Nivel campeón!';

  @override
  String get notifStreak60Title => '🌟 ¡60 días de racha!';

  @override
  String get notifStreak60Body => '¡60 días! Un logro increíble.';

  @override
  String get notifStreak100Title => '💎 ¡100 DÍAS! ¡LEGENDARIO!';

  @override
  String get notifStreak100Body => '¡100 días seguidos! Ya eres leyenda.';

  @override
  String get notifStreakRiskTitle => '⚠️ ¡No pierdas tu racha!';

  @override
  String notifStreakRiskBody(int streak) {
    return '¡Tu racha de $streak días está en riesgo! Completa tus rutinas.';
  }

  @override
  String get paywallStat1 => 'cm de potencial bloqueado';

  @override
  String get paywallTitle1 => '¿Cuántos cm\npuedes crecer?';

  @override
  String get paywallBullet1a => 'Tu techo genético calculado, ¿verlo?';

  @override
  String get paywallBullet1b => '¿Cómo afecta tu estilo de vida?';

  @override
  String get paywallBullet1c => 'Tu hoja de ruta personalizada espera';

  @override
  String get paywallStat2 => 'tu rutina personalizada lista';

  @override
  String get paywallTitle2 => 'Tu plan\nestá listo';

  @override
  String get paywallBullet2a => '8 min cada mañana para tu columna';

  @override
  String get paywallBullet2b => 'Sueño, nutrición, agua: todo controlado';

  @override
  String get paywallBullet2c => 'Un paso más cada día';

  @override
  String get paywallStat3 => 'gráficos en tiempo real';

  @override
  String get paywallTitle3 => 'Sigue tu\ncrecimiento';

  @override
  String get paywallBullet3a => 'Mediciones mensuales: ve tu crecimiento';

  @override
  String get paywallBullet3b => 'Gana 2 cm ahora con el análisis de postura';

  @override
  String get paywallBullet3c => 'Fotos de progreso: verás la diferencia';

  @override
  String get paywallStat4 => 'programa diario, nivel a nivel';

  @override
  String get paywallTitle4 => 'Más fuerte\ncada día';

  @override
  String get paywallBullet4a => 'XP y niveles: tus hábitos se vuelven un juego';

  @override
  String get paywallBullet4b => 'Los que llegaron pasaron por aquí';

  @override
  String get paywallBullet4c => 'Empieza, primera semana gratis';

  @override
  String get paywallRestore => 'No se encontró compra anterior';

  @override
  String get paywallRestoreNotFound => 'No se encontró compra anterior';

  @override
  String get paywallPromoCode => '¿Tienes un código promocional?';

  @override
  String get paywallHeightUnit => 'altura objetivo';

  @override
  String get paywallHeightTitle => '¿Cuántos cm más puedes crecer?';

  @override
  String get paywallHeightDesc =>
      'Analizamos tu genética, tu estilo de vida y tu postura, y trazamos la estimación año a año. Nada es fijo: cada paso la actualiza.';

  @override
  String get paywallGrowthUnit => 'este año';

  @override
  String get paywallGrowthTitle => 'Seguimos tu crecimiento contigo';

  @override
  String get paywallGrowthDesc =>
      'Cada medición entra al gráfico al instante. Ves tu progreso mes a mes, centímetro a centímetro.';

  @override
  String get paywallPostureUnit => 'puntuación postural';

  @override
  String get paywallPostureTitle => 'Tu postura es la clave de tus rutinas';

  @override
  String get paywallPostureDesc =>
      'Una revisión rápida de 3 preguntas sobre cabeza, hombros y zona lumbar, con los ejercicios exactos para corregir cada parte.';

  @override
  String get paywallReportUnit => 'rutinas completadas';

  @override
  String get paywallReportTitle => 'Te evaluamos cada semana';

  @override
  String get paywallReportDesc =>
      'Agua, sueño, rutinas y racha en una sola pantalla. Cada semana señalamos tus fuerzas y tus huecos.';

  @override
  String get paywallNutritionUnit => 'comidas al día';

  @override
  String get paywallNutritionTitle => 'Tu plan de nutrición está listo';

  @override
  String get paywallNutritionDesc =>
      'Del desayuno a la cena, un plan diario completo con proteína, calcio, zinc y vitamina D ya calculados.';

  @override
  String get paywallScoreUnit => 'Puntuación BeTaller';

  @override
  String get paywallScoreTitle => 'El sistema que te sigue empujando';

  @override
  String get paywallScoreDesc =>
      'Genética, crecimiento, nutrición, sueño y disciplina se unen en una sola puntuación. En cuanto baja, ves dónde mejorar.';

  @override
  String get paywallPhotosUnit => 'diferencia visible';

  @override
  String get paywallPhotosTitle => 'Demuestra tu cambio con fotos';

  @override
  String get paywallPhotosDesc =>
      'Las comparaciones de antes y después se crean solas, y la foto de cada mes queda junta en tu línea de tiempo.';

  @override
  String get paywallReportStat => '82%';

  @override
  String get journeyIntroTitle => 'Empecemos en tres pasos';

  @override
  String get journeyIntroSubtitle =>
      'Configuramos BeTaller juntos. Tu siguiente paso te espera.';

  @override
  String get journeyStep1Title => 'Recogida de tus datos';

  @override
  String get journeyStep1Desc =>
      'Tomamos tu altura, tu edad y tu estilo de vida y calculamos tu potencial.';

  @override
  String get journeyStep2Title => 'Recorrido por la app';

  @override
  String get journeyStep2Desc =>
      'Repasamos cada función: para qué sirve y cómo se usa.';

  @override
  String get journeyStep3Title => 'Uso diario';

  @override
  String get journeyStep3Desc =>
      'Tú llevas tu rutina y nosotros seguimos tu progreso.';

  @override
  String get journeyNow => 'AHORA';

  @override
  String get journeyDone => 'HECHO';

  @override
  String get journeySoon => 'PRONTO';

  @override
  String get tourHomeStreakTitle => 'Tu racha';

  @override
  String get tourHomeStreakDesc =>
      'Crece mientras mantengas tu disciplina. Si te saltas un día, se reinicia.';

  @override
  String get tourHomeXpTitle => 'Tu nivel';

  @override
  String get tourHomeXpDesc =>
      'Sube con la XP que ganas por ser disciplinado. ¡No te descarriles!';

  @override
  String get tourHomeGoalsTitle => 'Objetivos de hoy';

  @override
  String get tourHomeGoalsDesc =>
      'Muestra tus rutinas, tareas y objetivo de agua del día de un vistazo.';

  @override
  String get tourHomeTrackTitle => 'Seguimiento de agua y sueño';

  @override
  String get tourHomeTrackDesc =>
      'Registra tu agua y sueño diarios aquí mismo, en segundos.';

  @override
  String get tourPlanTabsTitle => 'Tres pestañas: hoy, disciplina, nutrición';

  @override
  String get tourPlanTabsDesc =>
      'Tu rutina diaria, tu programa semanal y tu plan de nutrición están todos aquí.';

  @override
  String get tourPlanLevelTitle => 'Tu nivel de disciplina';

  @override
  String get tourPlanLevelDesc =>
      'Muestra con qué constancia completas tus rutinas. Sube de nivel para mejores resultados.';

  @override
  String get tourPlanTodayTitle => 'Plan de hoy';

  @override
  String get tourPlanTodayDesc =>
      'Marca aquí tus rutinas diarias para hacer crecer tu racha.';

  @override
  String get tourPlanTodayListTitle => 'Tus rutinas de hoy';

  @override
  String get tourPlanTodayListDesc =>
      'Marca cada una a medida que la haces. Toca una rutina para ver los detalles.';

  @override
  String get tourPlanWeekGoalsTitle => 'Esta semana';

  @override
  String get tourPlanWeekGoalsDesc =>
      'Días perfectos, entrenamientos y la medición que pide esta semana, incluida la obligatoria.';

  @override
  String get tourPlanMonthGoalsTitle => 'Este mes';

  @override
  String get tourPlanMonthGoalsDesc =>
      'Foto de progreso, revisión de postura y las mediciones de este mes: las que no debes saltarte.';

  @override
  String get tourProgressHeightTitle => 'Tu altura actual';

  @override
  String get tourProgressHeightDesc =>
      'Muestra tu altura actual y tu ganancia total. Añade una nueva medición desde aquí.';

  @override
  String get tourProgressPhotosTitle => 'Fotos de progreso';

  @override
  String get tourProgressPhotosDesc =>
      'Sigue tu transformación visualmente con fotos que tomas regularmente.';

  @override
  String get tourProgressPostureTitle => 'Análisis de postura';

  @override
  String get tourProgressPostureDesc =>
      'Analiza tu postura a partir de una foto y descubre en qué trabajar.';

  @override
  String get tourAnalysisScoreTitle => 'Tu puntuación BeTaller';

  @override
  String get tourAnalysisScoreDesc =>
      'Tu puntuación general, calculada a partir de tu genética, ritmo, nutrición y sueño.';

  @override
  String get tourAnalysisPredictionTitle => 'Tu estimación de altura';

  @override
  String get tourAnalysisPredictionDesc =>
      'Muestra tu altura final estimada y tu trayectoria año a año.';

  @override
  String get tourAnalysisPeerTitle => 'Compárate con tu edad';

  @override
  String get tourAnalysisPeerDesc =>
      'Ve en qué posición estás y compárate con otros de tu edad.';

  @override
  String get tourHomeGoalsRoutinesTitle => 'Tus rutinas';

  @override
  String get tourHomeGoalsRoutinesDesc =>
      'Ve cuántas rutinas de ejercicio te faltan por completar hoy.';

  @override
  String get tourHomeGoalsChallengesTitle => 'Tus tareas';

  @override
  String get tourHomeGoalsChallengesDesc =>
      'Sigue el progreso de tus desafíos activos justo aquí.';

  @override
  String get tourHomeGoalsWaterTitle => 'Tu objetivo de agua';

  @override
  String get tourHomeGoalsWaterDesc =>
      'Ve qué tan cerca estás de tu objetivo diario de agua.';

  @override
  String get tourHomeReminderTitle => 'Tu próximo recordatorio';

  @override
  String get tourHomeReminderDesc =>
      'Ve cuándo llega tu próximo recordatorio y edítalo desde aquí.';

  @override
  String get tourHomeChallengesTitle => 'Tus desafíos';

  @override
  String get tourHomeChallengesDesc =>
      'Completa los desafíos activos para ganar XP extra.';

  @override
  String get tourHomeGrowthTitle => 'Tu crecimiento';

  @override
  String get tourHomeGrowthDesc =>
      'Ve la diferencia entre tu medición total y la más reciente, y cuántas has registrado.';

  @override
  String get tourHomeExploreTitle => 'Explorar';

  @override
  String get tourHomeExploreDesc =>
      'Guías de nutrición, recetas de crecimiento y más te esperan aquí.';

  @override
  String get tourPlanProgramHeaderTitle => 'Tu programa de 70 días';

  @override
  String get tourPlanProgramHeaderDesc =>
      'Ve tu progreso general, tu nivel actual y tu día en este anillo.';

  @override
  String get tourPlanProgramLevelsTitle => 'Niveles';

  @override
  String get tourPlanProgramLevelsDesc =>
      'Ve en cuál de los 10 niveles estás y cuáles siguen bloqueados.';

  @override
  String get tourPlanNutritionHeaderTitle => 'Tu progreso de nutrición';

  @override
  String get tourPlanNutritionHeaderDesc =>
      'Sigue cuántas de tus rutinas de nutrición diarias has completado.';

  @override
  String get tourPlanNutritionFirstTitle => 'Rutinas de nutrición';

  @override
  String get tourPlanNutritionFirstDesc =>
      'Marca los hábitos de nutrición que apoyan tu crecimiento.';

  @override
  String get tourProgressChartTitle => 'Curva de crecimiento';

  @override
  String get tourProgressChartDesc =>
      'Ve tus mediciones anteriores en un gráfico y entiende hacia dónde vas.';

  @override
  String get tourProgressReportTitle => 'Informe semanal';

  @override
  String get tourProgressReportDesc =>
      'Revisa el informe que resume el progreso de tu semana.';

  @override
  String get tourProgressHistoryTitle => 'Tu historial de mediciones';

  @override
  String get tourProgressHistoryDesc =>
      'Ve cada medición de altura que has registrado en una línea de tiempo.';

  @override
  String get tourAnalysisRadarTitle => 'Tu gráfico de equilibrio';

  @override
  String get tourAnalysisRadarDesc =>
      'Ve tu equilibrio de genética, ritmo de crecimiento, nutrición, sueño y disciplina en un gráfico de radar, y descubre tu punto más débil.';

  @override
  String get tourAnalysisDailyNeedsTitle => 'Tus necesidades diarias';

  @override
  String get tourAnalysisDailyNeedsDesc =>
      'Ve tus necesidades diarias de proteína, calorías, sueño y agua, según tu altura y peso.';

  @override
  String get journeyDataDoneTitle => 'Primer paso completado';

  @override
  String get journeyDataDoneSubtitle =>
      'Ya tenemos tus datos y tu potencial. Ahora toca el recorrido por la app.';

  @override
  String get journeyContinue => 'Continuar';

  @override
  String get journeyEnterApp => 'Entrar en la app';

  @override
  String get journeyProgressLabel => 'Inicio';

  @override
  String get journeyTourDoneTitle => '¡Te damos la bienvenida a BeTaller!';

  @override
  String get journeyTourDoneSubtitle =>
      'Has completado los tres pasos. Ahora te toca a ti: empieza tu viaje completando tu primera rutina.';

  @override
  String get journeyViewPlansButton => 'Ver planes para empezar';

  @override
  String get paywallRestoreLabel => 'Restaurar compras';

  @override
  String get paywallYearly => 'Anual';

  @override
  String get paywallBestValue => 'Mejor valor';

  @override
  String paywallSavePercent(String percent) {
    return 'AHORRA $percent%';
  }

  @override
  String paywallPerWeek(String price) {
    return '$price/semana';
  }

  @override
  String paywallPerMonth(String price) {
    return '$price/mes';
  }

  @override
  String paywallPerYear(String price) {
    return '$price/año';
  }

  @override
  String get paywallMonthly => 'Mensual';

  @override
  String get paywallWeekly => 'Semanal';

  @override
  String get paywallFreeTrial => '3 días gratis';

  @override
  String get paywallLoadError =>
      'No se pudieron cargar las opciones, inténtalo de nuevo';

  @override
  String get paywallCtaAlt => 'Continuar';

  @override
  String get paywallTrialDisclaimer =>
      '3 días gratis · renovación auto · cancela cuando quieras';

  @override
  String get paywallYearlyDisclaimer =>
      'Renovación anual auto · cancela cuando quieras';

  @override
  String paywallTrialThenWeekly(String days, String price) {
    return '$days días gratis, luego $price/semana · cancela cuando quieras';
  }

  @override
  String paywallTrialThenMonthly(String days, String price) {
    return '$days días gratis, luego $price/mes · cancela cuando quieras';
  }

  @override
  String paywallTrialThenYearly(String days, String price) {
    return '$days días gratis, luego $price/año · cancela cuando quieras';
  }

  @override
  String get paywallRenewsWeekly =>
      'Renovación semanal auto · cancela cuando quieras';

  @override
  String get paywallRenewsMonthly =>
      'Renovación mensual auto · cancela cuando quieras';

  @override
  String get resultCardTitle => 'Tu altura adulta estimada';

  @override
  String resultRange(String min, String max) {
    return 'Rango probable: de $min a $max';
  }

  @override
  String resultPercentile(String percent) {
    return 'Superas al $percent% de las personas de tu edad';
  }

  @override
  String resultGrowthLeft(String amount) {
    return 'Crecimiento restante estimado: $amount';
  }

  @override
  String get resultFootnote =>
      'Estimación basada en la altura de tus padres y en curvas de crecimiento. No es consejo médico.';

  @override
  String get postureCheckTitle => 'Revisión rápida de postura';

  @override
  String get postureCheckIntro =>
      'Ponte con los talones, la cadera y los omóplatos contra una pared y responde tres preguntas. Tu puntuación sale de tus respuestas; la foto se guarda para comparar el antes y el después.';

  @override
  String get postureQHead =>
      '¿La parte de atrás de tu cabeza toca la pared sin levantar la barbilla?';

  @override
  String get postureQHeadA1 => 'Sí, sin esfuerzo';

  @override
  String get postureQHeadA2 => 'Solo si la empujo hacia atrás';

  @override
  String get postureQHeadA3 => 'No, queda un espacio';

  @override
  String get postureQShoulders =>
      'En tu foto de perfil, ¿dónde están tus hombros respecto a tus orejas?';

  @override
  String get postureQShouldersA1 => 'Alineados con mis orejas';

  @override
  String get postureQShouldersA2 => 'Un poco adelantados';

  @override
  String get postureQShouldersA3 => 'Claramente curvados hacia delante';

  @override
  String get postureQLowerBack =>
      'Pasa una mano por detrás de la zona lumbar. ¿Cuánto espacio queda?';

  @override
  String get postureQLowerBackA1 => 'Cabe justo una mano plana';

  @override
  String get postureQLowerBackA2 => 'Nada de espacio';

  @override
  String get postureQLowerBackA3 => 'Cabe un puño';

  @override
  String get postureCheckSave => 'Ver mi puntuación';

  @override
  String get postureCheckNote =>
      'Una autoevaluación, no una valoración médica.';

  @override
  String get paywallTester => 'Tester';

  @override
  String get introTag1 => 'ESTIMACIÓN';

  @override
  String get introTag2 => 'CRECIMIENTO';

  @override
  String get introTag3 => 'SEGUIMIENTO';

  @override
  String get introTag4 => 'GAMIFICACIÓN';

  @override
  String get introTag5 => 'COMUNIDAD';

  @override
  String get introTitle1 => 'Descubre tu\npotencial de altura';

  @override
  String get introSubtitle1 =>
      'Calculamos tu potencial completo\nsegún tu genética, edad y estilo de vida.';

  @override
  String get introTitle2 => 'Un centímetro más\ncada día';

  @override
  String get introSubtitle2 =>
      'Impulsa tu potencial con planes\npersonalizados de ejercicio y nutrición.';

  @override
  String get introTitle3 => 'Sigue cada\ncentímetro';

  @override
  String get introSubtitle3 =>
      'Ve cómo evoluciona tu progreso real\ncon mediciones mensuales.';

  @override
  String get introTitle4 => 'Sube de nivel,\ngana recompensas';

  @override
  String get introSubtitle4 =>
      'Completa programas de 70 días,\ngana XP y desbloquea nuevos niveles.';

  @override
  String get introTitle5 => 'Miles ya han\ncrecido';

  @override
  String get introSubtitle5 =>
      'Únete a la comunidad de usuarios\nque alcanzaron su objetivo.';

  @override
  String get criticalWindow => 'VENTANA CRÍTICA';

  @override
  String get heightPotentialFading => 'Los datos sobre tu';

  @override
  String get fadingAway => 'potencial de altura';

  @override
  String get painHookDesc =>
      'Cada día que pasa sin los hábitos adecuados se pierden centímetros de forma permanente. Pero esto todavía se puede revertir.';

  @override
  String get painGeneticTitle => 'La genética no lo es todo';

  @override
  String get painGeneticDesc =>
      'La genética determina el 60%, el otro 40% lo determinas tú. BeTaller está aquí precisamente para ese 40%.';

  @override
  String get painGeneticTag => 'Análisis';

  @override
  String get painSleepTitle => 'Optimiza tu rutina de sueño';

  @override
  String get painSleepDesc =>
      'Dormir bien cada noche puede aumentar la producción de hormona del crecimiento un 70%. BeTaller lleva el registro del sueño, tú solo duerme.';

  @override
  String get painSleepTag => 'Registro';

  @override
  String get painPostureTitle => 'Gana centímetros ahora con la postura';

  @override
  String get painPostureDesc =>
      'Una postura correcta puede añadir al instante entre 1,5 y 3 cm. La rutina diaria de postura de BeTaller lo consolida en pocas semanas.';

  @override
  String get painPostureTag => 'Postura';

  @override
  String get painExerciseTitle => 'Tu plan de ejercicios a medida está listo';

  @override
  String get painExerciseDesc =>
      'Estiramientos matutinos, colgarse, rutinas de columna: BeTaller lo preparó y programó por ti. Solo 8-12 minutos al día.';

  @override
  String get painExerciseTag => 'Rutinas';

  @override
  String get painNutritionTitle =>
      'Tu alimentación afecta directamente al crecimiento';

  @override
  String get painNutritionDesc =>
      'Proteína, calcio, vitamina D: BeTaller te recuerda cada día qué nutrientes tomar y cuándo.';

  @override
  String get painNutritionTag => 'Nutrición';

  @override
  String get painTrackingTitle => 'Sigue tu crecimiento con tus propios ojos';

  @override
  String get painTrackingDesc =>
      'Mediciones mensuales, fotos de progreso, gráfico de crecimiento: ve cada centímetro que ganas.';

  @override
  String get painTrackingTag => 'Progreso';

  @override
  String get selectYourGender => 'Selecciona tu género';

  @override
  String get onboardingPredictSubtitle =>
      'Esto se usará para predecir tu potencial de altura y crear tu plan personalizado.';

  @override
  String get other => 'Otro';

  @override
  String get whenWereYouBorn => '¿Cuándo naciste?';

  @override
  String get heightAndWeight => 'Altura y peso';

  @override
  String get parentsHeight => 'Altura de los padres';

  @override
  String get weeklyWorkout => 'Entrenamiento semanal';

  @override
  String get workoutsPerWeek => 'Entrenamientos por semana';

  @override
  String get whatsYourEthnicity => '¿Cuál es tu origen étnico?';

  @override
  String get whiteCaucasian => 'Blanco / caucásico';

  @override
  String get blackAfricanAmerican => 'Negro / afroamericano';

  @override
  String get hispanicLatino => 'Hispano / latino';

  @override
  String get asian => 'Asiático';

  @override
  String get middleEasternIndigenous => 'Oriente Medio / indígena';

  @override
  String get dontWantToAnswer => 'Prefiero no responder';

  @override
  String get footSizeLabel => 'Número de calzado';

  @override
  String get selectYourSize => 'Selecciona tu número';

  @override
  String get whatsYourDreamHeight => '¿Cuál es tu altura ideal?';

  @override
  String get dreamHeightCalcSubtitle =>
      'Según tus datos, calcularemos la probabilidad de alcanzar esa altura.';

  @override
  String get dreamHeightLabel => 'Altura ideal';

  @override
  String get sleepQuestion => '¿Cuántas horas\nduermes cada noche?';

  @override
  String get thousandsSucceeded => 'Miles ya\nlo lograron';

  @override
  String get youCanToo => 'Tú también puedes';

  @override
  String get yearsOld => 'años';

  @override
  String get verifiedLabel => 'Verificado';

  @override
  String get scientificData => 'DATOS CIENTÍFICOS';

  @override
  String get longTermResults => 'BeTaller crea\nresultados a largo plazo';

  @override
  String get longTermResultsSubtitle =>
      'Muchas personas no alcanzan su altura máxima por malos hábitos.';

  @override
  String get yourFinalHeight => 'Tu altura final';

  @override
  String get badHabitsLegend => 'Malos hábitos';

  @override
  String get optimizedLegend => 'Optimizado';

  @override
  String get chartFact1Pct => '30%';

  @override
  String get chartFact1Desc => 'La altura puede cambiar\ncon los hábitos';

  @override
  String get chartFact2Pct => '9-10h';

  @override
  String get chartFact2Desc =>
      'El sueño ideal impulsa la\nhormona del crecimiento';

  @override
  String get chartFact3Pct => '3 cm';

  @override
  String get chartFact3Desc => 'Se pueden ganar mejorando\nla postura';

  @override
  String get didYouKnow => '¿Sabías que...?';

  @override
  String get didYouKnowFact1 =>
      'Los hábitos diarios afectan al 30% de tu altura';

  @override
  String get didYouKnowFact2 =>
      'La compresión de la columna te roba 1,5-3 cm de altura';

  @override
  String get didYouKnowFact3 => 'La falta de sueño reduce la HGH un 70%';

  @override
  String get transformJourneyBegins => 'Tu transformación\ncomienza ahora';

  @override
  String get transformJourneySubtitle =>
      'Un programa integral diseñado para apoyar\ntu crecimiento saludable, paso a paso.';

  @override
  String get week1Label => '1S';

  @override
  String get week1Title => 'Semana 1';

  @override
  String get week1Desc =>
      'Mejora la alineación de la columna, la postura se corrige';

  @override
  String get month1Label => '1M';

  @override
  String get month1Title => 'Mes 1';

  @override
  String get month1Desc =>
      'Primeros centímetros visibles, mejora la calidad del sueño';

  @override
  String get month3Label => '3M';

  @override
  String get month3Title => 'Mes 3';

  @override
  String get month3Desc => 'Ganancia media de +1,5–2,5 cm, desarrollo muscular';

  @override
  String get month6Label => '6M';

  @override
  String get month6Title => 'Mes 6';

  @override
  String get month6Desc =>
      'Alcanza tu máximo potencial, vive con tu nueva altura';

  @override
  String get reachYourGoal => 'Alcanza tu objetivo';

  @override
  String get journeyBullet1 => 'Desbloquea tu máximo potencial';

  @override
  String get journeyBullet2 => 'Empieza a vivir con tu nueva altura';

  @override
  String get journeyBullet3 => 'Escribe tu historia de éxito';

  @override
  String get unlockButton => 'Desbloquear todo';

  @override
  String get dreamHeightOdds => 'Probabilidades de tu\naltura ideal';

  @override
  String get growthCompleteLabel => 'Crecimiento\ncompletado';

  @override
  String get tallerThanPct => 'Mides más que el 76,7% a tu edad';

  @override
  String get levelNovice => 'Novato';

  @override
  String get levelBuilder => 'Constructor';

  @override
  String get levelGrinder => 'Perseverante';

  @override
  String get levelWarrior => 'Guerrero';

  @override
  String get levelGodTier => 'Divino';

  @override
  String get levelDesc0 => 'Construye tu base';

  @override
  String get levelDesc1 => 'Acelera el crecimiento';

  @override
  String get levelDesc2 => 'Intensifica el entrenamiento';

  @override
  String get levelDesc3 => 'Supera tus límites';

  @override
  String get levelDesc4 => 'Sin esfuerzo no hay resultado';

  @override
  String get levelDesc5 => 'Mentalidad de campeón';

  @override
  String get levelDesc6 => 'Rendimiento élite';

  @override
  String get levelDesc7 => 'Domina tu cuerpo';

  @override
  String get levelDesc8 => 'Disciplina legendaria';

  @override
  String get levelDesc9 => 'Potencial máximo';

  @override
  String levelLabel(int level) {
    return 'NIVEL $level';
  }

  @override
  String daysLeftProgram(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Quedan $days días',
      one: 'Queda $days día',
    );
    return '$_temp0 en tu programa';
  }

  @override
  String get tapLabel => 'TOCA';

  @override
  String kcalPer100g(int calories) {
    return '$calories kcal / 100 g';
  }

  @override
  String get dayShort => 'Día';

  @override
  String get legendShort => 'Bajo';

  @override
  String get legendBelowAvg => 'Bajo la media';

  @override
  String get legendAverage => 'Promedio';

  @override
  String get legendTall => 'Alto';

  @override
  String get legendVeryTall => 'Muy alto';

  @override
  String get pctBottom5 => '5% inferior';

  @override
  String get pctBottom25 => '25% inferior';

  @override
  String get pctMedian => 'Mediana';

  @override
  String get pctTop25 => '25% superior';

  @override
  String get pctTop5 => '5% superior';

  @override
  String get fallingBehind => 'Te estás quedando atrás';

  @override
  String readTimeMinutes(int minutes) {
    return '$minutes min de lectura';
  }

  @override
  String get inThisArticle => 'En este artículo';

  @override
  String get nextArticle => 'Siguiente artículo';

  @override
  String get purchaseUnavailable =>
      'No se pudo completar la compra. Inténtalo de nuevo.';

  @override
  String get viewPlan => 'Ver plan';

  @override
  String get viewPlanSubtitle => 'Consulta los detalles de tu suscripción';

  @override
  String predictionConfidenceHint(String percent) {
    return 'Cada medición añadida lleva la estimación al $percent%';
  }

  @override
  String get paywallSlideHomeTitle => 'Tu día, una pantalla';

  @override
  String get paywallSlideHomeCaption =>
      'Rutinas, agua, sueño: tres anillos que cerrar.';

  @override
  String get paywallSlideProgressTitle => 'Ve cada centímetro';

  @override
  String get paywallSlideProgressCaption =>
      'Cada medición entra al instante en la curva.';

  @override
  String get paywallSlideAnalysisTitle => 'Cinco métricas, una forma';

  @override
  String get paywallSlideAnalysisCaption =>
      'El radar señala tu eslabón más débil.';

  @override
  String get paywallSlidePotentialTitle => 'Conoce tu potencial';

  @override
  String get paywallSlidePotentialCaption =>
      'Mira dónde estás frente a los de tu edad.';

  @override
  String get paywallSlideDisciplineTitle => 'Mantén la racha';

  @override
  String get paywallSlideDisciplineCaption => 'Cada día sube tu nivel.';

  @override
  String get paywallSlideRemindersTitle => 'Un aviso en el momento justo';

  @override
  String get paywallSlideRemindersCaption =>
      'Pon tus horas, la app hace el resto.';

  @override
  String get paywallSlidePostureTitle => 'Corrige tu postura';

  @override
  String get paywallSlidePostureCaption =>
      'Una foto de perfil, una revisión rápida, una rutina clara.';

  @override
  String paywallTrialHeadline(String days) {
    return '$days DÍAS GRATIS';
  }

  @override
  String paywallTrialThen(String price) {
    return 'Luego $price · cancela cuando quieras';
  }

  @override
  String paywallYearlyBilled(String price) {
    return '$price / año · cancela cuando quieras';
  }

  @override
  String get obBedtimeTitle => '¿A qué hora sueles dormir?';

  @override
  String get obBedtimeSubtitle =>
      'Tu recordatorio de sueño se ajustará a esta hora.';

  @override
  String get obWorkoutTimeTitle => '¿A qué hora entrenas?';

  @override
  String get obWorkoutTimeSubtitle =>
      'Para que el recordatorio llegue en su momento.';

  @override
  String get obMealsTitle => '¿Cuántas comidas al día?';

  @override
  String get obMealsSubtitle => 'Toca una hora para ajustarla a tu rutina.';

  @override
  String obMealsCount(String count) {
    return '$count comidas';
  }

  @override
  String obMealLabel(String n) {
    return 'Comida $n';
  }

  @override
  String get obProteinTitle => '¿Cuántos gramos de proteína al día?';

  @override
  String get obProteinSubtitle =>
      'Un valor aproximado basta para armar tu plan.';

  @override
  String get obCaloriesTitle => '¿Cuántas calorías al día?';

  @override
  String get obCaloriesSubtitle =>
      'Con una estimación vale; la afinamos después.';

  @override
  String get obNotSure => 'No lo sé';

  @override
  String get silNow => 'AHORA';

  @override
  String get silPotential => 'POTENCIAL';

  @override
  String get chartMeasured => 'Tus mediciones';

  @override
  String chartPotential(String height) {
    return 'Potencial $height';
  }

  @override
  String chartDream(String height) {
    return 'Tu meta $height';
  }

  @override
  String get targetsTitle => 'Hoy, para ti';

  @override
  String get targetsSubtitle =>
      'Calculado según tu edad, peso y entrenamiento.';

  @override
  String get targetProtein => 'Proteína';

  @override
  String get targetCalcium => 'Calcio';

  @override
  String get targetVitaminD => 'Vitamina D';

  @override
  String get targetWater => 'Agua';

  @override
  String get targetSleep => 'Sueño';

  @override
  String get targetMove => 'Entrenamiento';

  @override
  String targetPerMeal(String g) {
    return '$g g por comida';
  }

  @override
  String get unitHours => 'h';

  @override
  String get unitMinutes => 'min';

  @override
  String get planStrength => 'Fuerza';

  @override
  String get planJump => 'Saltos y sprints';

  @override
  String get planMobility => 'Estiramientos';

  @override
  String get planSport => 'Deporte';

  @override
  String get planPosture => 'Postura';

  @override
  String get planRest => 'Descanso';

  @override
  String planWeekTitle(int days) {
    return 'Tu semana: $days días de entrenamiento';
  }

  @override
  String get planPreviewTitle => 'Tu plan está listo';

  @override
  String planPreviewTraining(int days) {
    return '$days días de entrenamiento a la semana, pensados para crecer';
  }

  @override
  String planPreviewProtein(int grams) {
    return '$grams g de proteína al día, repartidos en tus comidas';
  }

  @override
  String planPreviewSleep(String hours) {
    return '$hours horas de sueño, con recordatorio para dormir';
  }

  @override
  String nTrainTitle(String plan, int minutes) {
    return 'Hoy: $plan · $minutes min';
  }

  @override
  String get nRestTitle => 'Hoy toca descanso';

  @override
  String get nRestBody =>
      'Diez minutos de estiramientos bastan. Recuperarse es parte del plan.';

  @override
  String nProteinTitle(int grams) {
    return 'Tu objetivo de proteína hoy: $grams g';
  }

  @override
  String nProteinBody(int grams) {
    return 'Unos $grams g por comida: huevos, yogur, pollo, lentejas.';
  }

  @override
  String nWaterTitle(String liters) {
    return 'Objetivo de agua: $liters';
  }

  @override
  String get nWaterBody => 'Un vaso ahora y sigues en el objetivo de hoy.';

  @override
  String get nSleepTitle => 'Hora de ir a dormir';

  @override
  String nSleepBody(String hours) {
    return 'Tu objetivo: $hours horas. Pantallas fuera, luz baja.';
  }

  @override
  String nMeasureBody(String potential) {
    return 'Tu potencial: $potential. Mídete por la mañana y mira avanzar tu gráfico.';
  }

  @override
  String get nTrialDay1Title => 'Tu plan te espera';

  @override
  String nTrialDay1Body(String plan, int minutes) {
    return 'Hoy: $plan, $minutes min. Registra tu altura y empieza tu gráfico.';
  }

  @override
  String get nTrialEndTitle => 'Tu prueba gratis termina mañana';

  @override
  String nTrialEndBody(String price) {
    return 'Después continúa a $price. Tu plan y tu progreso quedan guardados igualmente.';
  }

  @override
  String get trophyContinue => 'Seguir';

  @override
  String get guideSteps => 'Paso a paso';

  @override
  String get guideMistakes => 'Errores comunes';

  @override
  String get guideTip => 'Consejo';

  @override
  String get homeHeroTitle => 'Tu altura y tu potencial';

  @override
  String homeHeroGap(String cm) {
    return 'Aún tienes $cm por delante';
  }

  @override
  String get anSubtitle => 'Tu puntuación, qué la mueve y hacia dónde vas';

  @override
  String get anScoreLabel => 'Puntuación BeTaller';

  @override
  String get anTierStarting => 'Inicio';

  @override
  String get anTierBuilding => 'En progreso';

  @override
  String get anTierRising => 'Subiendo';

  @override
  String get anTierStrong => 'Fuerte';

  @override
  String get anTierPeak => 'Cima';

  @override
  String anTrendUp(int n) {
    return '+$n desde la semana pasada';
  }

  @override
  String anTrendDown(int n) {
    return '-$n desde la semana pasada';
  }

  @override
  String get anTrendFlat => 'Igual que la semana pasada';

  @override
  String get anTrendFirst => 'Tu tendencia semanal empieza la próxima semana';

  @override
  String anNextTier(int n, String tier) {
    return '$n puntos para $tier';
  }

  @override
  String get anTopTier => 'Nivel máximo. Mantenlo';

  @override
  String anCoverage(int n, int total) {
    return 'Basado en $n de $total señales';
  }

  @override
  String get anNoScoreTitle => 'Aún no hay suficientes datos';

  @override
  String get anNoScoreBody =>
      'Registra hoy tu sueño, algo de agua o un entrenamiento y aparecerá tu primera puntuación.';

  @override
  String get anFastestWin => 'Mejora más rápida';

  @override
  String get anBreakdownTitle => 'Qué forma tu puntuación';

  @override
  String get anBreakdownHint =>
      'Cada señal se puntúa de 0 a 100 con tus propios datos. El porcentaje es cuánto cuenta.';

  @override
  String anWeight(int n) {
    return '$n%';
  }

  @override
  String get anNoData => 'Aún sin datos';

  @override
  String get anNotCounted => 'No cuenta';

  @override
  String get anFTraining => 'Entrenamiento';

  @override
  String get anFConsistency => 'Constancia';

  @override
  String get anFSleep => 'Sueño';

  @override
  String get anFHydration => 'Hidratación';

  @override
  String get anFNutrition => 'Nutrición';

  @override
  String get anFPosture => 'Postura';

  @override
  String get anFMeasuring => 'Medición';

  @override
  String get anFGrowth => 'Ritmo de crecimiento';

  @override
  String get anFHeadroom => 'Margen de crecimiento';

  @override
  String anBTraining(int done, int planned) {
    return '$done de $planned días de entrenamiento previstos en los últimos 7 días';
  }

  @override
  String get anBTrainingNone =>
      'Cuenta los días que entrenas frente a tu plan semanal.';

  @override
  String anBConsistency(int streak, int active, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      streak,
      locale: localeName,
      other: '$streak días',
      one: '$streak día',
    );
    return 'Racha de $_temp0, $active de $days días con medio plan hecho';
  }

  @override
  String get anBConsistencyNone =>
      'Cuenta tu racha y los días en que completas al menos la mitad del plan.';

  @override
  String anBSleep(String hours, String target, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days noches registradas',
      one: '$days noche registrada',
    );
    return '$hours h por noche de media, objetivo $target h, $_temp0';
  }

  @override
  String get anBSleepNone => 'Sin sueño registrado en los últimos 7 días.';

  @override
  String anBHydration(String litres, String target, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días registrados',
      one: '$days día registrado',
    );
    return '$litres al día de media, objetivo $target, $_temp0';
  }

  @override
  String get anBHydrationNone => 'Sin agua registrada en los últimos 7 días.';

  @override
  String anBNutrition(int done, int planned) {
    return '$done de $planned hábitos de nutrición hechos en los últimos 7 días';
  }

  @override
  String get anBNutritionNone =>
      'Cuenta los hábitos de proteína, calcio, zinc y vitamina D de tu plan.';

  @override
  String anBPosture(int raw, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días',
      one: '$days día',
    );
    return 'Revisión en la pared $raw/100, hace $_temp0';
  }

  @override
  String anBPostureToday(int raw) {
    return 'Revisión en la pared $raw/100, hoy';
  }

  @override
  String get anBPostureNone => 'Aún no hay revisión de postura.';

  @override
  String anBMeasuring(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días',
      one: '$days día',
    );
    return 'Última medición hace $_temp0';
  }

  @override
  String get anBMeasuringToday => 'Medido hoy';

  @override
  String get anBMeasuringNone => 'Aún sin mediciones.';

  @override
  String anBGrowth(String v, String e) {
    return '$v al año, lo típico a tu edad $e';
  }

  @override
  String get anBGrowthNone =>
      'Hacen falta dos mediciones con unos seis meses de diferencia.';

  @override
  String get anBGrowthAdult =>
      'Los cartílagos de crecimiento suelen cerrarse a los 21, así que el ritmo de crecimiento no cuenta para ti.';

  @override
  String anBHeadroom(String cm) {
    return '$cm entre hoy y tu potencial';
  }

  @override
  String get anATraining => 'Empieza el entrenamiento de hoy';

  @override
  String get anAConsistency => 'Completa la mitad del plan de hoy';

  @override
  String get anASleepLog => 'Registra el sueño de anoche';

  @override
  String anASleep(String target) {
    return 'Duerme $target h esta noche';
  }

  @override
  String get anAHydrationLog => 'Registra un vaso de agua';

  @override
  String anAHydration(String left) {
    return 'Bebe $left más hoy';
  }

  @override
  String get anAHydrationDone => 'Objetivo cumplido hoy. Mañana igual';

  @override
  String get anANutrition => 'Marca los hábitos de nutrición de hoy';

  @override
  String get anAPostureFirst => 'Haz la revisión de postura de 1 minuto';

  @override
  String get anAPostureRedo => 'Repite tu revisión de postura';

  @override
  String get anAPostureKeep => 'Mantén la rutina diaria de postura';

  @override
  String get anAMeasure => 'Mide tu altura ahora';

  @override
  String get anAMeasureKeep => 'Vuelve a medirte la próxima semana';

  @override
  String anAGrowthWait(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días',
      one: '$days día',
    );
    return 'Vuelve a medirte en $_temp0';
  }

  @override
  String get anAGrowth => 'Mídete cada 2 semanas para seguirlo';

  @override
  String get anAHeadroom => 'Mira tu potencial';

  @override
  String get anPotentialTitle => 'Tu potencial';

  @override
  String get anPotentialLabel => 'Altura adulta estimada';

  @override
  String anPotentialToGo(String cm) {
    return 'faltan +$cm';
  }

  @override
  String get anPotentialReached => 'Ya estás en tu altura estimada';

  @override
  String get anPotentialNote =>
      'El mismo número en toda la app. Solo puede subir.';

  @override
  String anDreamLine(String h) {
    return 'Tu meta: $h';
  }

  @override
  String get anSourcesTitle => 'De dónde salen los centímetros';

  @override
  String get anSourcesGenes => 'Genes y edad';

  @override
  String get anSourcesHabits => 'Sueño, comida, entrenamiento';

  @override
  String get anSourcesPosture => 'Postura';

  @override
  String get anPctTitle => 'Altura para tu edad';

  @override
  String anPctValue(int p) {
    return 'Mides más que el $p% de la gente de tu edad';
  }

  @override
  String get anPctBasis =>
      'Curvas de crecimiento CDC de EE. UU., misma edad y sexo';

  @override
  String get anPctMore => 'Comparación completa';

  @override
  String get anNeedsBasis => 'Calculado con tu edad, peso y entrenamiento';

  @override
  String get anCalcium => 'Calcio';

  @override
  String get anVitaminD => 'Vitamina D';

  @override
  String get anMovement => 'Movimiento';

  @override
  String get anUnitMin => 'min';

  @override
  String get anUnitHours => 'h';

  @override
  String get anPerDay => 'al día';

  @override
  String get anPerNight => 'por noche';

  @override
  String get anUnlockScoreTitle => 'Tu puntuación BeTaller completa';

  @override
  String get anUnlockScoreBody =>
      'La puntuación, las nueve señales detrás y qué hacer después.';

  @override
  String get anUnlockSourcesTitle => 'Mira de dónde salen tus centímetros';

  @override
  String get anUnlockNeedsTitle =>
      'Tus necesidades diarias, calculadas para ti';

  @override
  String get anUnlockCta => 'Desbloquear';

  @override
  String get anFlowResultTitle => 'Guardado en tu gráfico';

  @override
  String get anFlowResultBody =>
      'Tus alturas pasadas ya están en la misma curva que tus mediciones y tu potencial.';

  @override
  String get anFlowOpenAnalysis => 'Abre tu análisis';

  @override
  String anTopPct(int p) {
    return 'TOP $p%';
  }

  @override
  String get anNeedsTitle => 'Tus necesidades diarias';

  @override
  String get pgUnlockPro => 'Desbloquear con Pro';

  @override
  String get pgPhotosLockedTitle => 'Mira tu transformación';

  @override
  String get pgPhotosLockedBody =>
      'Guarda una foto con tu altura cada dos semanas y compara dos cualesquiera con un deslizador.';

  @override
  String get pgTransformationTitle => 'Tu transformación';

  @override
  String get pgHeightChange => 'cambio de altura';

  @override
  String get pgDaysApart => 'días de diferencia';

  @override
  String pgCompareMeaningGrew(String delta, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días',
      one: '$days día',
    );
    return '$delta entre estas dos fotos, tomadas con $_temp0 de diferencia.';
  }

  @override
  String pgCompareMeaningSame(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días',
      one: '$days día',
    );
    return 'Misma altura, con $_temp0 de diferencia. La postura y la forma cambian primero, la altura llega en meses.';
  }

  @override
  String get pgModeSlider => 'Deslizador';

  @override
  String get pgModeSideBySide => 'Lado a lado';

  @override
  String get pgDragToReveal => 'Desliza para comparar';

  @override
  String get pgOnePhotoTitle => 'Tu foto del antes está guardada';

  @override
  String pgOnePhotoBody(String date) {
    return 'Toma la siguiente el $date en la misma pose para ver tu primera comparación.';
  }

  @override
  String get pgEmptyTitle => 'Empieza tu transformación';

  @override
  String get pgEmptyBody =>
      'Una foto cada dos semanas, misma pose, mismo sitio, con tu altura. En unos meses podrás deslizar entre el día 1 y hoy.';

  @override
  String get pgTakeFirstPhoto => 'Toma tu primera foto';

  @override
  String get pgPhotoDueNow => 'Toca foto nueva';

  @override
  String pgNextPhotoOn(String date) {
    return 'Próxima foto $date';
  }

  @override
  String pgDayN(int n) {
    return 'Día $n';
  }

  @override
  String get pgNewPhoto => 'Nueva foto';

  @override
  String get pgGuideTitle => 'La misma pose, siempre';

  @override
  String get pgGuideSubtitle =>
      'Las fotos solo se comparan bien si se toman de la misma forma.';

  @override
  String get pgGuideGhost =>
      'Tu última foto se ve en transparencia. Alinéate con ella.';

  @override
  String get pgGuideStep1 => 'Ponte a 2 m, teléfono a la altura del pecho';

  @override
  String get pgGuideStep2 =>
      'De frente a la cámara, pies juntos, brazos relajados';

  @override
  String get pgGuideStep3 => 'Mismo sitio, misma luz, ropa ajustada';

  @override
  String get pgGuideDistance => '2 m';

  @override
  String get pgChestHeight => 'altura del pecho';

  @override
  String get pgTakePhoto => 'Tomar foto';

  @override
  String get pgFromGallery => 'Elegir de la galería';

  @override
  String get pgChoosePhoto => 'Elige una foto';

  @override
  String get pgPostureTitle => 'Revisión de postura';

  @override
  String get pgPostureLockedTitle => 'Encuentra tus puntos débiles';

  @override
  String get pgPostureLockedBody =>
      'Puntúa tu cabeza, hombros y zona lumbar, recibe dos ejercicios para cada uno y sigue tu puntuación semana a semana.';

  @override
  String get pgAreaHead => 'Cabeza';

  @override
  String get pgAreaShoulders => 'Hombros';

  @override
  String get pgAreaLowerBack => 'Zona lumbar';

  @override
  String get pgHeadMeaning0 =>
      'Tu cabeza está justo sobre tus hombros. Mantenla ahí con un breve ajuste diario.';

  @override
  String get pgHeadMeaning1 =>
      'Tu cabeza se va hacia delante cuando te relajas. Muy común con mucho teléfono, y mejora rápido.';

  @override
  String get pgHeadMeaning2 =>
      'Tu cabeza está por delante de los hombros. Corrige esto primero: te hace ver más bajo en cada foto.';

  @override
  String get pgShouldersMeaning0 =>
      'Hombros alineados con las orejas. Tu espalda alta hace su trabajo.';

  @override
  String get pgShouldersMeaning1 =>
      'Hombros un poco adelantados. Un pecho tenso tira de ellos; abrirlo los devuelve atrás.';

  @override
  String get pgShouldersMeaning2 =>
      'Hombros redondeados. Tu espalda alta se curva hacia delante y te quita altura al estar de pie.';

  @override
  String get pgLowerBackMeaning0 =>
      'Una curva neutra. Tu cadera y tu core sostienen la columna donde debe estar.';

  @override
  String get pgLowerBackMeaning1 =>
      'Zona lumbar plana. Extensión suave y movilidad devuelven la curva natural.';

  @override
  String get pgLowerBackMeaning2 =>
      'Un arco marcado. Los flexores de cadera tensos inclinan la pelvis hacia delante; estirarlos y un core más fuerte lo equilibran.';

  @override
  String get pgLegacyMeaning =>
      'Guardado con una versión antigua sin estas preguntas. Repite la revisión para recibir consejos de esta zona.';

  @override
  String get pgHowItWorks => 'Cómo funciona la revisión';

  @override
  String get pgYourPosture => 'Tu postura';

  @override
  String pgCheckedOn(String date) {
    return 'Hecha el $date';
  }

  @override
  String get pgOutOf100 => 'de 100';

  @override
  String get pgAllAreasGood => 'Las tres zonas se ven bien. Mantenlas así.';

  @override
  String pgStartWith(String area) {
    return 'Empieza por: $area';
  }

  @override
  String pgVsLastCheck(String delta) {
    return '$delta desde la anterior';
  }

  @override
  String get pgStatusGood => 'Bien';

  @override
  String get pgStatusFair => 'Puede mejorar';

  @override
  String get pgStatusFix => 'Corrige primero';

  @override
  String get pgKeepItWith => 'Para mantenerlo';

  @override
  String get pgFixItWith => 'Para corregirlo';

  @override
  String get pgRetakeNow => 'Toca tu revisión semanal';

  @override
  String pgRetakeIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Próxima revisión en $n días',
      one: 'Próxima revisión mañana',
    );
    return '$_temp0';
  }

  @override
  String get pgRetakeBodyDue =>
      'Misma pared, mismas tres preguntas. La revisión semanal muestra si los ejercicios funcionan.';

  @override
  String pgRetakeBodyWait(String date) {
    return 'Haz los ejercicios de arriba hasta el $date y luego repite la revisión para ver si funcionaron.';
  }

  @override
  String get pgRetakeCheck => 'Repetir revisión';

  @override
  String get pgRetakeAnyway => 'Repetir ahora';

  @override
  String get pgHistoryTitle => 'Tus puntuaciones';

  @override
  String pgSinceFirst(String delta) {
    return '$delta desde la primera';
  }

  @override
  String get pgHistoryOne =>
      'Es tu primera revisión. Repítela en 7 días y aquí empieza tu evolución.';

  @override
  String get pgPostureIntroTitle => '¿Qué tal es tu postura?';

  @override
  String get pgPostureIntroBody =>
      'Tres preguntas contra una pared, un minuto más o menos. Recibes una puntuación y dos ejercicios para cada punto débil.';

  @override
  String get pgPostureStep1 =>
      'Ponte con talones, cadera y omóplatos contra una pared.';

  @override
  String get pgPostureStep2 =>
      'Hazte una foto de lado, cuerpo entero en el encuadre, para poder comparar después.';

  @override
  String get pgPostureStep3 =>
      'Responde tres preguntas con sinceridad. Tu puntuación sale de tus respuestas.';

  @override
  String get pgPostureStep4 =>
      'Repítela una vez por semana, a la misma hora del día.';

  @override
  String get pgStartCheck => 'Empezar la revisión';

  @override
  String pgWeekRange(String start, String end) {
    return 'Del $start al $end';
  }

  @override
  String get pgGradeGreat => 'Semana de campeón';

  @override
  String get pgGradeGood => 'Semana sólida';

  @override
  String get pgGradeOk => 'Arrancando';

  @override
  String get pgGradeStart => 'Un nuevo comienzo';

  @override
  String get pgTopWeek => 'Semana top';

  @override
  String pgVsLastWeek(String delta) {
    return '$delta desde la semana pasada';
  }

  @override
  String get pgDaysCompleted => 'días con el plan completo';

  @override
  String get pgDayStreak => 'días seguidos';

  @override
  String pgBestDay(String day) {
    return 'Mejor: $day';
  }

  @override
  String get pgNextWeekFocus => 'Foco de la próxima semana';

  @override
  String pgFocusPlan(int n, int done) {
    return 'Completa todo tu plan $n días. Esta semana lo hiciste $done.';
  }

  @override
  String pgFocusWorkouts(int n, int done) {
    return 'Haz $n sesiones de entrenamiento. Esta semana hiciste $done.';
  }

  @override
  String get pgFocusMeasure =>
      'Mide tu altura una vez, por la mañana, sin zapatos, en el mismo sitio. Así ves el cambio real.';

  @override
  String pgFocusKeepDay(String day) {
    return 'Todos los objetivos cumplidos. Ahora haz que el $day también sea un día completo.';
  }

  @override
  String get pgFocusKeep =>
      'Todos los objetivos cumplidos y cada día completo. Mismo plan, mismo ritmo.';

  @override
  String get pgHeightThisWeek => 'Altura esta semana';

  @override
  String pgHeightNow(String height) {
    return 'Ahora $height';
  }

  @override
  String get pgNoMeasurementWeek => 'Aún sin medición esta semana';

  @override
  String get pgFirstMeasurement => 'Tu primera medición';

  @override
  String pgStartedAt(String height) {
    return 'Inicio $height';
  }

  @override
  String pgPotentialAt(String height) {
    return 'Potencial $height';
  }

  @override
  String pgToPotential(String cm) {
    return 'Te quedan $cm para tu potencial estimado.';
  }

  @override
  String get pgPotentialReached =>
      'Estás en tu potencial estimado. El trabajo de postura aún puede sumar a lo que muestras.';

  @override
  String get pgHabitsToday => 'Registrado hoy';

  @override
  String plWorkoutMeta(int moves, int minutes) {
    return '$moves ejercicios · $minutes min';
  }

  @override
  String plDoneCount(int done, int total) {
    return '$done/$total hechos';
  }

  @override
  String get plStartWorkout => 'Empezar entrenamiento';

  @override
  String get plContinueWorkout => 'Seguir entrenando';

  @override
  String get plWorkoutDoneToday => 'Entrenamiento de hoy hecho';

  @override
  String get plTraining => 'Entrenamiento';

  @override
  String get plHabits => 'Hábitos diarios';

  @override
  String get plRestDayNote =>
      'Día suave: un flow corto de yoga te mantiene suelto para mañana.';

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
    return '$sets x $seconds s por lado';
  }

  @override
  String plDoseMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String plHabitProtein(int grams) {
    return '$grams g repartidos en tus comidas';
  }

  @override
  String plHabitWater(String liters) {
    return '$liters a lo largo del día';
  }

  @override
  String plHabitSleep(String hours) {
    return '$hours h esta noche';
  }

  @override
  String get plYourRoutines => 'Tus rutinas';

  @override
  String get plNewRoutine => 'Nueva rutina';

  @override
  String get plCustomEmpty => 'Crea tu propia rutina y márcala aquí cada día.';

  @override
  String plDeleteRoutineQ(String name) {
    return '¿Eliminar “$name”?';
  }

  @override
  String get plHoldToDelete => 'Mantén pulsada una rutina para eliminarla.';

  @override
  String plSetOf(int current, int total) {
    return 'Serie $current de $total';
  }

  @override
  String get plRest => 'Descanso';

  @override
  String get plStartSet => 'Empezar serie';

  @override
  String get plSetDone => 'Serie hecha';

  @override
  String get plSkipRest => 'Saltar descanso';

  @override
  String get plNextMove => 'Siguiente ejercicio';

  @override
  String get plSkipMove => 'Saltar';

  @override
  String plUpNext(String name) {
    return 'A continuación: $name';
  }

  @override
  String get plLastMove => 'Último ejercicio';

  @override
  String get plWorkoutComplete => 'Entrenamiento completado';

  @override
  String plWorkoutSummary(int moves, int minutes) {
    return '$moves ejercicios en unos $minutes min. Cada sesión cuenta.';
  }

  @override
  String get plEachSide => 'Cada lado';

  @override
  String get plMoveDone => 'Ejercicio hecho';

  @override
  String plRepsBig(int reps) {
    return '$reps reps';
  }

  @override
  String get plSessionHint => 'Ve a tu ritmo y toca hecho cuando termines.';

  @override
  String plProgramDayOf(int day, int total) {
    return 'Día $day de $total';
  }

  @override
  String get plTodayStep => 'El paso de hoy';

  @override
  String get plTickToComplete => 'Marca cada ejercicio para completar el día';

  @override
  String plNextDayTomorrow(int day) {
    return 'El día $day se abre mañana. Descansar también es crecer.';
  }

  @override
  String plNextLevelIn(int days, int level) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días',
      one: '$days día',
    );
    return '$_temp0 para el nivel $level';
  }

  @override
  String get plProgramFinished => 'Los 70 días hechos. Terminaste el programa.';

  @override
  String plDayCompleteToast(int day) {
    return 'Día $day completado';
  }

  @override
  String get plLevelWeek => 'La semana de este nivel';

  @override
  String get plProgressionTitle => 'Cómo sube la dificultad';

  @override
  String get plNow => 'Ahora';

  @override
  String plLevelN(int n) {
    return 'Nv $n';
  }

  @override
  String get plUnlockProgram => 'Desbloquear el programa de 70 días';

  @override
  String get plProgramPitch =>
      '10 niveles, uno por semana. Cada uno suma segundos a tus aguantes, repeticiones a tus saltos y una serie cuando toque.';

  @override
  String plDayLocked(int day) {
    return 'Primero termina el día $day';
  }

  @override
  String plCurrentDay(int day) {
    return 'Día $day';
  }

  @override
  String get plTodaysTargets => 'Tus objetivos de hoy';

  @override
  String get plTargetsBasis => 'Calculados con tu edad, peso y entrenamiento';

  @override
  String plProteinSplit(int meals, int grams) {
    return '$meals comidas x $grams g';
  }

  @override
  String get plZinc => 'Zinc';

  @override
  String get plMagnesium => 'Magnesio';

  @override
  String get plEnergy => 'Energía';

  @override
  String get plChecklist => 'Tu lista de hoy';

  @override
  String plCheckProtein(int grams) {
    return 'Proteína $grams g';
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
    return 'Agua $liters';
  }

  @override
  String plFromMeals(String amount) {
    return '$amount de las comidas marcadas';
  }

  @override
  String get plVitaminDNote =>
      '15 min de sol de mediodía en brazos y cara, o un suplemento que apruebe tu médico';

  @override
  String plWaterLogged(String liters) {
    return '$liters registrados hasta ahora';
  }

  @override
  String get plMealPlan => 'Tu plan de comidas';

  @override
  String get plMealPlanSub =>
      'Comida real, gramos reales, ajustados a tus objetivos';

  @override
  String get plSnack => 'Merienda';

  @override
  String plMealSum(int protein, String calcium, String kcal) {
    return '$protein g proteína · $calcium mg calcio · $kcal kcal';
  }

  @override
  String plMealGoal(int grams) {
    return 'objetivo $grams g';
  }

  @override
  String get plMarkEaten => 'Marcar como comido';

  @override
  String get plEaten => 'Comido';

  @override
  String get plPlanTotal => 'Total del día';

  @override
  String plFillEnergy(String planKcal, String kcal) {
    return 'Estas comidas dan unas $planKcal de tus $kcal kcal. Completa con fruta, verdura, pan o arroz.';
  }

  @override
  String get plWeeklyMenu => 'Menú semanal';

  @override
  String get plWeeklyMenuSub =>
      'Un plato distinto cada día, los mismos objetivos';

  @override
  String get plUnlockMenu => 'Desbloquear el menú semanal completo';

  @override
  String get plRecipes => 'Recetas';

  @override
  String get plRecipesSub => 'Platos rápidos ricos en proteína';

  @override
  String get plNutritionGuide => 'Guía de nutrición';

  @override
  String get plNutritionGuideSub => 'Nutrientes, alimentos, suplementos';

  @override
  String plPieces(int n) {
    return '$n ud.';
  }

  @override
  String get plFoodOats => 'Avena';

  @override
  String get plFoodMilk => 'Leche';

  @override
  String get plFoodBanana => 'Plátano';

  @override
  String get plFoodWalnuts => 'Nueces';

  @override
  String get plFoodGreekYogurt => 'Yogur griego';

  @override
  String get plFoodYogurt => 'Yogur natural';

  @override
  String get plFoodEggs => 'Huevos';

  @override
  String get plFoodBread => 'Pan integral';

  @override
  String get plFoodWhiteCheese => 'Queso feta';

  @override
  String get plFoodHardCheese => 'Queso curado';

  @override
  String get plFoodSalad => 'Ensalada de tomate y pepino';

  @override
  String get plFoodOrange => 'Naranja';

  @override
  String get plFoodPeanutButter => 'Crema de cacahuete';

  @override
  String get plFoodSpinach => 'Espinacas';

  @override
  String get plFoodCottageCheese => 'Requesón';

  @override
  String get plFoodChicken => 'Pechuga de pollo';

  @override
  String get plFoodBulgur => 'Bulgur';

  @override
  String get plFoodAyran => 'Ayran (bebida de yogur)';

  @override
  String get plFoodTuna => 'Atún en lata';

  @override
  String get plFoodPasta => 'Pasta';

  @override
  String get plFoodBeef => 'Ternera magra';

  @override
  String get plFoodRice => 'Arroz';

  @override
  String get plFoodChickpeas => 'Garbanzos';

  @override
  String get plFoodSalmon => 'Salmón';

  @override
  String get plFoodBroccoli => 'Brócoli';

  @override
  String get plFoodPotato => 'Patatas';

  @override
  String get plFoodLentils => 'Lentejas';

  @override
  String get plFoodSardines => 'Sardinas';

  @override
  String get plFoodAlmonds => 'Almendras';

  @override
  String get plFoodKefir => 'Kéfir';

  @override
  String get plFoodPumpkinSeeds => 'Pipas de calabaza';

  @override
  String get wtCoffee => 'Café';

  @override
  String get wtTea => 'Té';

  @override
  String get wtCola => 'Cola';

  @override
  String get wtEnergyDrink => 'Energética';

  @override
  String get crCustomBadge => 'Propia';

  @override
  String get crNameHint => 'p. ej. Estiramiento energético matutino';

  @override
  String get crDoseHint => 'p. ej. 3x10 repeticiones o 3x30 segundos';

  @override
  String get paywallLifetime => 'De por vida';

  @override
  String paywallOnce(String price) {
    return '$price un solo pago';
  }

  @override
  String get paywallLifetimeBadge => 'Sin suscripción';

  @override
  String get paywallLifetimeDisclaimer =>
      'Pago único · sin suscripción, nada se renueva';

  @override
  String get pwSlidePotentialTitle => 'Descubre tu potencial';

  @override
  String get pwSlidePotentialCaption =>
      'Calculado con tu edad, tu altura y la de tus padres.';

  @override
  String get pwSlideTodayTitle => 'Un plan para cada día';

  @override
  String get pwSlideTodayCaption =>
      'Entrenamientos cortos cada día, guiados en video.';

  @override
  String get pwSlideProgramTitle => '70 días, 10 niveles';

  @override
  String get pwSlideProgramCaption =>
      'Cada semana los ejercicios se ponen un poco más difíciles.';

  @override
  String get pwSlideNutritionTitle => 'Come para crecer';

  @override
  String get pwSlideNutritionCaption =>
      'Tus objetivos diarios de proteína, calcio y vitamina D.';

  @override
  String get pwSlideChartTitle => 'Mira cómo sube tu curva';

  @override
  String get pwSlideChartCaption =>
      'Cada medición se suma al camino hacia tu potencial.';

  @override
  String get pwSlideScoreTitle => 'Una puntuación para tus hábitos';

  @override
  String get pwSlideScoreCaption => 'Mira qué hábito mejorar primero.';

  @override
  String get pwSlidePostureTitle => 'Mejora tu postura hoy';

  @override
  String get pwSlidePostureCaption =>
      'Una revisión rápida de postura y los ejercicios para corregirla.';

  @override
  String get pwExample => 'Ejemplo';

  @override
  String pwYouLine(String now, String potential) {
    return 'Tú: $now → potencial $potential';
  }

  @override
  String pwExampleLine(String now, String potential) {
    return 'Ejemplo: $now → potencial $potential';
  }

  @override
  String get tv3NewEyebrow => 'Novedades';

  @override
  String get tv3NewTitle => 'BeTaller tiene una gran actualización';

  @override
  String get tv3NewDesc =>
      'Nuevo plan, nuevo programa, nuevo look. Esto es lo nuevo.';

  @override
  String get tv3PotentialTitle => 'Este es tu potencial';

  @override
  String get tv3PotentialDesc =>
      'Tu altura de hoy junto a la que puedes alcanzar. El plan cierra la diferencia.';

  @override
  String get tv3TodayTitle => 'Tu plan de hoy';

  @override
  String tv3TodayDesc(String button) {
    return 'Un entrenamiento corto hecho para hoy. Toca $button y síguelo paso a paso.';
  }

  @override
  String get tv3ProgramTitle => '70 días de disciplina';

  @override
  String get tv3ProgramDesc =>
      'Un paso al día a lo largo de 10 niveles. Cada día se apoya en el anterior.';

  @override
  String get tv3NutritionTitle => 'Tus objetivos diarios';

  @override
  String get tv3NutritionDesc =>
      'Proteína, calcio, vitamina D y agua, calculados para tu cuerpo.';

  @override
  String get tv3ChartTitle => 'Mira tu curva';

  @override
  String get tv3ChartDesc =>
      'Mídete cada una o dos semanas y mira tu línea subir hacia tu potencial.';

  @override
  String get tv3ScoreTitle => 'Tu puntuación BeTaller';

  @override
  String get tv3ScoreDesc =>
      'Un número para ver cómo vas. Mejora primero tu área más débil.';

  @override
  String get tv3Next => 'Siguiente';

  @override
  String get tv3ShowMe => 'Muéstrame';

  @override
  String get tv3Done => 'Vamos';

  @override
  String get obWhyTitle => '¿Por qué quieres ganar altura?';

  @override
  String get obWhySubtitle =>
      'Elige todo lo que encaje contigo. Tu plan empieza por tu motivo.';

  @override
  String get obWhyConfidence => 'Tener más confianza en mí';

  @override
  String get obWhyImpression => 'Causar una mejor primera impresión';

  @override
  String get obWhySports => 'Rendir mejor en el deporte';

  @override
  String get obWhyClothes => 'Que la ropa me quede mejor';

  @override
  String get obWhyPhotos => 'Salir mejor en las fotos';

  @override
  String get obWhyPotential => 'Solo quiero saber mi potencial';

  @override
  String get obTriedTitle => '¿Has probado otras apps de altura?';

  @override
  String get obTriedSubtitle =>
      'No hay respuesta incorrecta. Nos ayuda a mostrarte qué cambia aquí.';

  @override
  String get obTriedStopped => 'Sí, pero lo dejé';

  @override
  String get obTriedStill => 'Sí, todavía uso una';

  @override
  String get obTriedFirst => 'No, esta es la primera';

  @override
  String get obTriedStoppedTitle => 'Un número solo no te hace avanzar';

  @override
  String get obTriedStoppedBody =>
      'La mayoría de las apps te dan un número. BeTaller lo convierte en un plan diario para ir marcando, con recordatorios a tus horas.';

  @override
  String get obTriedStillTitle => 'Quédate con lo que te funciona';

  @override
  String get obTriedStillBody =>
      'BeTaller añade la parte diaria: un plan hecho con tus propias respuestas para ir marcando paso a paso.';

  @override
  String get obTriedFirstTitle => 'Buen lugar para empezar';

  @override
  String get obTriedFirstBody =>
      'Aquí no vas a recibir solo un número. BeTaller convierte tus respuestas en un plan diario para ir marcando.';

  @override
  String get obTriedCardTitle => 'Lo que marcas cada día';

  @override
  String get obTriedItem1 => 'Un entrenamiento corto, elegido para tu semana';

  @override
  String get obTriedItem2 => 'Tu objetivo de proteína';

  @override
  String get obTriedItem3 => 'A dormir a tu hora';

  @override
  String get obBlockTitle => '¿Qué te frena?';

  @override
  String get obBlockSubtitle =>
      'Elige todo lo que encaje. Tu plan se adapta a ello.';

  @override
  String get obBlockForget => 'Se me olvida';

  @override
  String get obBlockTime => 'No tengo tiempo';

  @override
  String get obBlockExercises => 'No sé qué ejercicios hacer';

  @override
  String get obBlockMotivation => 'Pierdo la motivación';

  @override
  String get obBlockBedtime => 'Me acuesto tarde';

  @override
  String get obBlockMeals => 'Me salto comidas';

  @override
  String get obFirstTitle =>
      '¿Qué es lo primero que harás cuando ganes altura?';

  @override
  String get obFirstSubtitle => 'Imagínalo. Hacia eso vas.';

  @override
  String get obFirstWardrobe => 'Renovar mi armario';

  @override
  String get obFirstMuscle => 'Ganar músculo';

  @override
  String get obFirstPhotos => 'Subir más fotos';

  @override
  String get obFirstTeam => 'Probar suerte en un equipo';

  @override
  String get obFirstFeelGood => 'Nada especial, solo sentirme bien';

  @override
  String get obBuiltChip => 'Hecho para ti';

  @override
  String get obBuiltTitle => 'Tu plan, hecho a tu medida';

  @override
  String get obBuiltReason => 'Tu motivo';

  @override
  String get obBuiltGoal => 'Meta';

  @override
  String get obBuiltWhen => 'Cuando llegues';

  @override
  String get obBuiltBlockers => 'Lo que te frena, resuelto';

  @override
  String get obFixForget => 'Recordatorios a las horas que elegiste';

  @override
  String get obFixTime => 'Sesiones cortas, la mayoría de unos 15 minutos';

  @override
  String get obFixExercises => 'Ejercicios guiados con video, paso a paso';

  @override
  String get obFixMotivation => 'Rachas y niveles que te mantienen en marcha';

  @override
  String get obFixBedtime => 'Un objetivo de sueño y un aviso antes de dormir';

  @override
  String get obFixMeals => 'Un objetivo de proteína y un plan de comidas';

  @override
  String get obNotifTitle => 'BeTaller te avisa cuando importa';

  @override
  String get obNotifSubtitle =>
      'Con las horas que nos diste. Puedes cambiarlas cuando quieras.';

  @override
  String get obNotifWorkout => 'Entrenamiento';

  @override
  String obNotifWorkoutDetail(String time) {
    return '30 min antes de tu entrenamiento de las $time';
  }

  @override
  String get obNotifMeal => 'Comida y proteína';

  @override
  String obNotifMealDetail(String time) {
    return 'En tu comida de las $time';
  }

  @override
  String get obNotifWater => 'Agua';

  @override
  String get obNotifWaterDetail => 'Una pausa para beber por la tarde';

  @override
  String get obNotifSleep => 'Prepárate para dormir';

  @override
  String obNotifSleepDetail(String time) {
    return 'Una hora antes de acostarte a las $time';
  }

  @override
  String get obNotifAllow => 'Activar recordatorios';

  @override
  String get obNotifNotNow => 'Ahora no';

  @override
  String get obNotifNow => 'ahora';

  @override
  String get ftOneFree => '1 gratis';

  @override
  String get ftFreeToday => 'Gratis hoy';

  @override
  String get ftContinuePro => 'Seguir con Pro';

  @override
  String get ftNotNow => 'Ahora no';

  @override
  String get ftOutWorkoutTitle => 'Ya usaste tu entrenamiento gratis';

  @override
  String get ftOutWorkoutBody =>
      'Mantén tu racha con Pro: un entrenamiento guiado cada día, cada ejercicio cronometrado para ti.';

  @override
  String get ftOutDayTitle => 'Tu primer día gratis terminó';

  @override
  String get ftOutDayBody =>
      'Tu plan, tus objetivos y tu progreso siguen aquí para leer. Mantén tu racha con Pro: marca tu plan y registra agua y sueño cada día.';

  @override
  String get ftOutPostureTitle => 'Ya usaste tu revisión de postura gratis';

  @override
  String get ftOutPostureBody =>
      'Tu resultado se queda aquí. Revísalo cada semana con Pro y mira cómo mejora tu postura.';

  @override
  String get ftOutPhotosTitle => 'Ya usaste tu comparación de fotos gratis';

  @override
  String get ftOutPhotosBody =>
      'Ese par sigue siendo tuyo. Añade más fotos y compara las que quieras con Pro.';

  @override
  String get ftOutReportTitle => 'Ya usaste tu informe semanal gratis';

  @override
  String get ftOutReportBody =>
      'Recibe tu informe completo cada semana con Pro: cada día puntuado, tus objetivos y una cosa que mejorar.';

  @override
  String get ftOutScoreTitle => 'Ya viste el desglose gratis de tu puntuación';

  @override
  String get ftOutScoreBody =>
      'Tu puntuación sigue a la vista. Mira cada día con Pro qué la forma y qué hacer después.';

  @override
  String get ftOutArticleTitle => 'Ya leíste tu artículo gratis';

  @override
  String get ftOutArticleBody =>
      'Ese artículo sigue abierto para ti. Lee toda la biblioteca con Pro.';

  @override
  String get ftWhyWorkout => 'Los entrenamientos guiados son parte de Pro';

  @override
  String get ftWhyPlan => 'Marcar tu plan es parte de Pro';

  @override
  String get ftWhyProgram => 'El programa de 70 días es parte de Pro';

  @override
  String get ftWhyWater => 'Registrar agua cada día es parte de Pro';

  @override
  String get ftWhySleep => 'Registrar el sueño cada día es parte de Pro';

  @override
  String get ftWhyNutrition => 'Tu plan de nutrición diario es parte de Pro';

  @override
  String get ftWhyPosture =>
      'Las revisiones de postura semanales son parte de Pro';

  @override
  String get ftWhyPhotos => 'Las comparaciones de fotos son parte de Pro';

  @override
  String get ftWhyReport => 'Tu informe semanal es parte de Pro';

  @override
  String get ftWhyScore => 'El desglose de tu puntuación es parte de Pro';

  @override
  String get ftWhyArticle => 'La biblioteca completa es parte de Pro';

  @override
  String get ftPlanLocked =>
      'Tu plan sigue aquí para leer. Marcarlo es parte de Pro.';

  @override
  String get ftNutritionLocked =>
      'Tus objetivos y comidas siguen aquí para leer. Marcarlos es parte de Pro.';

  @override
  String get ftPreviewTag => 'Adelanto';

  @override
  String get ftPreviewTitle => 'Eso fue tu adelanto';

  @override
  String get ftPreviewBody =>
      'El resto de este entrenamiento es parte de Pro. Esto es lo que sigue:';

  @override
  String get ftFreeWorkoutUsed =>
      'Ese fue tu entrenamiento guiado gratis. Con Pro tienes uno cada día.';

  @override
  String get ftScoreLockedTitle => 'Qué forma tu puntuación';

  @override
  String get ftScoreLockedBody =>
      'Cada parte de tu puntuación, en qué se basa y lo próximo que hacer.';

  @override
  String get ftReportLockedTitle => 'Tu semana completa';

  @override
  String get ftReportLockedBody =>
      'Cada día puntuado según tu plan, tus objetivos, tu altura y un foco para la próxima semana.';

  @override
  String get ftPhotosLockedTitle => 'Compara estas dos';

  @override
  String get ftPhotosLockedBody =>
      'Ya usaste tu comparación gratis. Con Pro puedes deslizar entre dos fotos cualesquiera.';

  @override
  String get ftArticleFreeLine =>
      'Tu primer artículo es gratis. Elige el que quieras.';

  @override
  String get plFinishWorkout => 'Terminar';

  @override
  String get obTriedMostApps => 'La mayoría de apps';

  @override
  String get obTriedThatsIt => 'Un número, y ya está.';

  @override
  String get obTriedPlanLabel => 'Tu día con BeTaller';

  @override
  String get obTriedProteinSub => 'Repartido entre tus comidas';

  @override
  String get obTriedSleepSub => 'Un recordatorio antes de dormir';

  @override
  String get obTriedFeatVideo => 'Ejercicios con video';

  @override
  String get obTriedFeatReminders => 'Recordatorios a tus horas';

  @override
  String get obTriedFeatStreaks => 'Rachas y niveles';

  @override
  String get obBedtimeUnknown => 'No lo sé, varía';

  @override
  String obBedtimeUnknownHint(String time) {
    return 'Te sugerimos las $time, según el sueño que necesitas a tu edad. Puedes cambiarlo cuando quieras.';
  }

  @override
  String get obWorkoutTimeUnknown => 'No lo sé, no tengo una hora fija';

  @override
  String obWorkoutTimeUnknownHint(String time) {
    return 'Por ahora usaremos las $time. Puedes cambiarlo cuando quieras.';
  }

  @override
  String obNotifSleepDetailSuggested(String time) {
    return 'Sugerencia: acostarte hacia las $time. Cámbialo cuando quieras.';
  }

  @override
  String obNotifWorkoutDetailSuggested(String time) {
    return 'Sugerencia: entrenar hacia las $time. Cámbialo cuando quieras.';
  }

  @override
  String get obNotifSubtitleSuggested =>
      'Según las horas que nos diste, con una sugerencia donde no lo sabías. Puedes cambiarlas cuando quieras.';

  @override
  String get plFoodBrownRice => 'Arroz integral';

  @override
  String get unitHeightTitle => 'Unidad de altura';

  @override
  String get unitWeightTitle => 'Unidad de peso';

  @override
  String get unitWaterTitle => 'Unidad de agua';

  @override
  String get unitOptCm => 'Centímetros';

  @override
  String get unitOptFtIn => 'Pies y pulgadas';

  @override
  String get unitOptKg => 'Kilogramos';

  @override
  String get unitOptLb => 'Libras';

  @override
  String get unitOptStLb => 'Stones y libras';

  @override
  String get unitOptLiters => 'Litros';

  @override
  String get unitOptFlOz => 'Onzas líquidas';

  @override
  String achieveGrowthImp(String amount) {
    return '$amount de crecimiento';
  }

  @override
  String achieveGrowthImpDesc(String amount) {
    return 'Registra $amount de crecimiento total';
  }

  @override
  String get postureBenefitIn =>
      'Cabeza, hombros y zona lumbar. Estar erguido muestra hasta cerca de 1 pulgada más de tu altura real.';

  @override
  String get notifPostureBodyIn =>
      'Espalda recta, hombros atrás. ¡Una buena postura = casi 1 pulgada!';

  @override
  String get painPostureDescIn =>
      'Una postura correcta puede añadir al instante hasta cerca de 1 pulgada. La rutina diaria de postura de BeTaller lo consolida en pocas semanas.';

  @override
  String get routinePostureDescIn =>
      'Mantén la espalda recta, hombros hacia atrás. Revisa cada hora. Buena postura = cerca de 1 pulgada de diferencia.';

  @override
  String get sciPostureCheckIn =>
      'Una buena postura puede hacerte parecer cerca de 1 pulgada más alto al instante y evita que la columna se comprima';

  @override
  String get routineProteinDescLb =>
      'Huevos, pollo, pescado, lácteos. Al menos 0,7 g de proteína por lb de peso corporal al día.';

  @override
  String pwPersonalTitle(String height) {
    return 'Tu plan para llegar a $height está listo';
  }

  @override
  String get pwPersonalEstimate =>
      'Potencial estimado según tus respuestas, no una garantía';

  @override
  String pwPersonalReason(String reason) {
    return 'Tu motivo: $reason';
  }

  @override
  String pwPersonalBedtime(String time) {
    return 'Un recordatorio antes de dormir a las $time';
  }

  @override
  String get obParentUnknown => 'No lo sé';

  @override
  String get obParentUnknownHint =>
      'Usaremos la altura adulta media en su lugar. Es menos preciso, y puedes añadirla en tu perfil cuando quieras.';

  @override
  String get obEthnicityWhy =>
      'Solo se usa para estimar la altura del padre o madre que no sabes.';

  @override
  String get resultNoParentNote =>
      'Estimado sin la altura de uno de tus padres, así que es menos preciso. Añádela en tu perfil cuando quieras.';

  @override
  String get resultNoParentsNote =>
      'Estimado sin la altura de tus padres, así que es menos preciso. Añádelas en tu perfil cuando quieras.';

  @override
  String get resultFootnoteEstimated =>
      'Estimación basada en curvas de crecimiento y alturas adultas medias. No es consejo médico.';

  @override
  String get obBudgetChip => 'PRECIO JUSTO';

  @override
  String get obBudgetTitle =>
      'BeTaller tiene un precio pensado para cada joven que quiere crecer';

  @override
  String get obBudgetDesc =>
      'Tu altura no debería depender de cuánto dinero tienes. Por eso el precio se fija por separado en cada país.';

  @override
  String obBudgetWeek(String price) {
    return 'Una semana de Pro aquí: $price';
  }

  @override
  String get obBudgetLocalTitle => 'Precio para tu país';

  @override
  String get obBudgetLocalDesc =>
      'No convertido desde dólares: ajustado a los presupuestos de donde vives.';

  @override
  String get obBudgetWeekTitle => 'Empieza con solo una semana';

  @override
  String get obBudgetWeekDesc =>
      'Sin un gran pago inicial. Cancela cuando quieras en los ajustes de tu ID de Apple.';

  @override
  String get obBudgetAllTitle => 'Todo en un solo plan';

  @override
  String get obBudgetAllDesc =>
      'Ejercicios, sueño, nutrición, postura e informes de progreso.';

  @override
  String get obRateTitle => 'BeTaller se creó para ayudarte de verdad';

  @override
  String get obRateDesc =>
      'Si te gustaron nuestra atención personal y nuestra honestidad, nos encantaría que nos valoraras.';

  @override
  String get obRateCta => 'Valorar BeTaller';

  @override
  String get obRateLater => 'Quizás luego';

  @override
  String paywallStartTrial(String days) {
    return 'Empezar $days días gratis';
  }

  @override
  String obBudgetTrial(String days) {
    return 'O pruébalo gratis $days días primero.';
  }

  @override
  String get obNameTitle => '¿Cómo te llamamos?';

  @override
  String get obNameSubtitle =>
      'Opcional. Lo usaremos en tu plan y tus recordatorios.';

  @override
  String get obNameHint => 'Tu nombre';

  @override
  String get nWb1Title => 'Ayer te lo saltaste';

  @override
  String nWb1Body(String height) {
    return 'Tu plan de $height sigue ahí. Con 10 minutos lo arreglas.';
  }

  @override
  String get nWb2Title => '¿Te rendiste con tu altura?';

  @override
  String get nWb2Body => 'Tu plan dice que aún no has terminado.';

  @override
  String nWb3Title(String gain) {
    return '¿Y tus $gain?';
  }

  @override
  String get nWb3Body =>
      'Esa es la parte de tu estimación que depende de tus hábitos.';

  @override
  String nWb5Title(String name) {
    return '$name, tu gráfico se quedó plano';
  }

  @override
  String get nWb5TitleNoName => 'Tu gráfico se quedó plano';

  @override
  String get nWb5Body => '5 días sin medirte. ¿Cómo vas ahora?';

  @override
  String get nWb7Title => 'Una semana perdida';

  @override
  String get nWb7Body => 'Tus amigos no dejaron de crecer esta semana. ¿Y tú?';

  @override
  String get nWb10Title => 'Puede que tu estimación haya cambiado';

  @override
  String get nWb10Body => 'Mídete una vez y mira el nuevo número.';

  @override
  String nWb14Title(String height) {
    return '¿Sigues en $height?';
  }

  @override
  String get nWb14Body =>
      'Dos semanas desde tu última medición. Mídete y sal de dudas.';

  @override
  String get nWb21Title => '¿Todavía quieres tu plan?';

  @override
  String get nWb21Body => 'Está guardado. Un toque y sigues.';

  @override
  String nWb30Title(String name) {
    return 'Este es el último, $name';
  }

  @override
  String get nWb30TitleNoName => 'Este es el último';

  @override
  String get nWb30Body => 'Tus datos siguen guardados. Vuelve cuando quieras.';

  @override
  String nTrainHookTitle(int minutes) {
    return 'Estás a $minutes minutos del plan de hoy';
  }

  @override
  String get nWaterHookTitle => '¿Ya tomaste agua?';

  @override
  String nWaterHookBody(String liters) {
    return '$liters hoy. Un vaso ahora.';
  }

  @override
  String nProteinHookTitle(int grams) {
    return '$grams g de proteína hoy. ¿Ya empezaste?';
  }

  @override
  String nSleepHookTitle(String name) {
    return 'Suelta el teléfono, $name';
  }

  @override
  String get nSleepHookTitleNoName => 'Suelta el teléfono';

  @override
  String get nMeasureHookTitle => '¿Creciste esta semana?';

  @override
  String get nMeasureHookBody => 'Mídete por la mañana y lo sabrás.';

  @override
  String nStreakHookTitle(int streak) {
    return 'Tu racha de $streak días se acaba esta noche';
  }

  @override
  String get nStreakHookBody => 'Una rutina la salva.';

  @override
  String get nPostureHookTitle => 'Revisa tu espalda ahora mismo';

  @override
  String get nPostureHookBody => 'Hombros atrás, barbilla recta.';

  @override
  String hkReturn(int days) {
    return 'Llevabas $days días fuera. Veamos qué ha cambiado.';
  }

  @override
  String hkHabits(String gain) {
    return '$gain de tu estimación depende de tus hábitos';
  }

  @override
  String hkStreakDay(int day) {
    return 'Día $day. Ahora tu racha es más difícil de romper.';
  }

  @override
  String get hkPredictionUpdated =>
      'Tu estimación se acaba de actualizar. Toca para verla.';

  @override
  String get hkMeasureDue => 'Tu gráfico espera el dato de esta semana';

  @override
  String get hkLeaveTitle => 'Tu plan está listo. ¿Te vas sin abrirlo?';

  @override
  String get hkLeaveOpen => 'Ver mi plan';

  @override
  String get rsLockedSubtitle =>
      'Hemos calculado cuánto podrías medir. Tu número está bloqueado abajo.';

  @override
  String get rsUnlock => 'Desbloquear mi resultado';

  @override
  String get rsPaywallHeadline => 'Ya tenemos tu número. ¿Lo abrimos?';

  @override
  String get rsLockedChart => 'Mira hasta dónde llegas';

  @override
  String get rsLineHeight => 'Tu altura adulta';

  @override
  String get rsLineGrowth => 'Lo que te queda por crecer';

  @override
  String get rsLineRank => 'Tu puesto entre los de tu edad';

  @override
  String get rsProgressTitle => 'Tus series y tu progreso';

  @override
  String get rsStageStart => 'Inicio';

  @override
  String get rsStageNow => 'Más fuerte';

  @override
  String get rsStagePeak => 'A tope';

  @override
  String get rsLevelLine => 'Series, progreso y más fuerza';

  @override
  String get pwBuyWeekly => 'Empezar plan semanal';

  @override
  String get pwBuyMonthly => 'Empezar plan mensual';

  @override
  String get pwBuyLifetime => 'Comprar de por vida';

  @override
  String get obGenderSub =>
      'El crecimiento sigue una curva distinta en chicos y chicas.';

  @override
  String get obBirthSub =>
      'Con el mes y el año basta. Así sabemos en qué punto de tu crecimiento estás.';

  @override
  String obAgeLine(int age) {
    return 'Tienes $age años';
  }

  @override
  String get obAgeReplyGrowing =>
      'Estás en plena edad de crecimiento. ¡Esta es de verdad la etapa en la que vamos a crecer juntos!';

  @override
  String get obAgeReplyLate =>
      'A esta edad el crecimiento se frena, pero no termina a la vez para todos. Enseguida calculamos el tuyo.';

  @override
  String get obAgeReplyAdult =>
      'A esta edad los huesos casi no crecen. Tu plan se apoya en la postura: ahí recuperas los centímetros que pierdes al encorvarte.';

  @override
  String get obHwSub => 'La estimación parte de tu altura de hoy.';

  @override
  String get obFootSub =>
      'Los pies crecen antes que el resto del cuerpo, así que tu número de calzado da una pista de dónde estás.';

  @override
  String obFootLength(String length) {
    return 'Aprox. $length';
  }

  @override
  String get obWorkoutSub =>
      'Con esto fijamos tus objetivos de proteína y calorías.';

  @override
  String obNameNotif(String name) {
    return '$name, tu plan de hoy está listo';
  }

  @override
  String get obNameNotifAnon => 'Tu plan de hoy está listo';

  @override
  String get obNameNotifBody => 'Unos pocos ejercicios, unos 15 minutos.';

  @override
  String get obNamePreviewLabel => 'Así se verán tus recordatorios';

  @override
  String get obReplyTriedStopped =>
      '¡Entonces podemos prometerte que BeTaller no lo vas a dejar!';

  @override
  String get obReplyTriedStill =>
      'Entonces notarás pronto la diferencia. Además del número, BeTaller te da un plan para ir marcando cada día.';

  @override
  String get obReplyTriedFirst =>
      '¡Entonces te damos la bienvenida de verdad! Has tomado una de las mejores decisiones en tu camino para crecer.';

  @override
  String get obReplyWhyConfidence =>
      'Quien se mantiene erguido parece más alto y más tranquilo. Lo primero que trabaja tu plan es la postura.';

  @override
  String get obReplyWhyImpression =>
      'Gran parte de la primera impresión es cómo te plantas. Empezamos con eso en la primera semana.';

  @override
  String get obReplyWhySports =>
      'Estirar y colgarte también te ayudan en la cancha. Tu plan tiene las dos cosas.';

  @override
  String get obReplyWhyClothes =>
      'La misma ropa queda distinta con la espalda recta. Eso lo arreglamos primero.';

  @override
  String get obReplyWhyPhotos =>
      'En las fotos, la postura es lo que más cambia tu altura. En la app también puedes comparar fotos del antes y el después.';

  @override
  String get obReplyWhyPotential =>
      'Entendido. Unas preguntas más y calculamos tu potencial.';

  @override
  String get obReplyWorkoutLow =>
      'No pasa nada. Tu plan empieza con sesiones cortas, la mayoría de unos 15 minutos.';

  @override
  String get obReplyWorkoutMid =>
      'Buen ritmo. A este paso, el plan te encajará sin problema.';

  @override
  String get obReplyWorkoutHigh =>
      'Entrenas mucho. Subimos tu objetivo de proteína en consecuencia.';

  @override
  String get obReplyFirstWardrobe =>
      'Ya puedes ir pensando en tu nuevo largo de pantalón.';

  @override
  String get obReplyFirstMuscle =>
      'Los ejercicios de tu plan también preparan el terreno para eso.';

  @override
  String get obReplyFirstPhotos =>
      'Hazte una foto el primer día. Más adelante te gustará ponerlas una al lado de la otra.';

  @override
  String get obReplyFirstTeam =>
      'Ajustaremos tus recordatorios para que mantengas el ritmo hasta las pruebas.';

  @override
  String get obReplyFirstFeelGood => 'No hay razón más sólida que esa.';

  @override
  String get obDayTitle => 'Así es un día con BeTaller';

  @override
  String get obDayBody =>
      'Hecho con lo que nos has contado hasta ahora. Lo vas marcando a medida que avanzas.';

  @override
  String obDayProtein(int grams) {
    return '$grams g de proteína';
  }

  @override
  String get obDayProteinSub => 'Tu primera comida está lista';

  @override
  String obDaySleep(String time) {
    return 'Tu aviso para dormir de las $time';
  }

  @override
  String get obDaySleepSub => 'El aviso que mantiene tu aventura en marcha';

  @override
  String get obParentsSub =>
      'La mayor parte de tu altura viene de tus padres. Estos dos números son la base del cálculo.';

  @override
  String get obSleepSub =>
      'La mayor parte de la hormona del crecimiento se libera en el sueño profundo.';

  @override
  String obDreamDelta(String delta) {
    return '$delta más que tu altura de hoy';
  }

  @override
  String get obEthnicitySubAll =>
      'La altura adulta media cambia unos centímetros según el origen.';

  @override
  String obEthReplyHigh(String avg) {
    return 'Los adultos de este origen miden de media $avg, por encima de la media mundial. ¡Tu potencial es muy alto!';
  }

  @override
  String obEthReplyMid(String avg) {
    return 'Los adultos de este origen miden de media unos $avg. Tu potencial es alto, y con buenos hábitos puedes superar la media.';
  }

  @override
  String obEthReplyRising(String avg) {
    return 'Los adultos de este origen miden de media unos $avg, y esa cifra sube rápido en las últimas generaciones. Tu potencial puede ser más alto de lo que crees.';
  }

  @override
  String get obEthReplyNoAnswer =>
      'No pasa nada. Calculamos con tus padres y tus propias mediciones.';

  @override
  String obEthAbove(String avg, String you) {
    return 'Los adultos de este origen miden $avg de media. Tú ya mides $you, ¡por encima de la media!';
  }

  @override
  String obEthNear(String avg, String you) {
    return 'Los adultos de este origen miden $avg de media. Con $you estás justo en la media, y el objetivo es superarla.';
  }

  @override
  String obEthBelowYoung(String avg, String you) {
    return 'Los adultos de este origen miden $avg de media. Mides $you y sigues en edad de crecer, así que tienes tiempo para superarla.';
  }

  @override
  String obEthBelowAdult(String avg, String you) {
    return 'Los adultos de este origen miden $avg de media. Mides $you, y la postura puede recortar parte de esa diferencia.';
  }

  @override
  String get obMealsUnknown => 'No tengo claras las horas';

  @override
  String get obMealsUnknownReply =>
      'No pasa nada, hemos creado un plan por horas solo para ti.';

  @override
  String get obUnknownPlanned =>
      'No pasa nada, lo planificamos por ti. Puedes cambiarlo cuando quieras.';

  @override
  String get obReplyWeCalc => 'No te preocupes, eso ya lo calculamos por ti.';

  @override
  String get obGoalDaysTitle =>
      '¿Para cuándo te gustaría de verdad haber crecido?';

  @override
  String get obGoalDaysSub => 'Pongamos un plazo a tu meta.';

  @override
  String obGoalDaysN(int n) {
    return '$n días';
  }

  @override
  String get obGoalYear => 'En 1 año';

  @override
  String get obGoalOpen => 'Todo lo que pueda crecer';

  @override
  String get obReplyGoal90 =>
      '90 días es un buen plazo para que la postura y los hábitos se asienten. El primer cambio lo verás en tu forma de estar de pie.';

  @override
  String get obReplyGoal120 =>
      'En 120 días los hábitos ya están en su sitio. Seguiremos juntos tus mediciones todo el camino.';

  @override
  String get obReplyGoal180 =>
      'Seis meses es un plazo realista para ver el crecimiento en la cinta métrica.';

  @override
  String get obReplyGoal365 =>
      'Un año es el plan más sólido. Crecer requiere paciencia, y estamos contigo cada día.';

  @override
  String get obReplyGoalOpen =>
      'Esa es la forma correcta de verlo. Hasta donde tu cuerpo lo permita, y estamos contigo cada día.';

  @override
  String get tv4TrackTitle => 'Agua y sueño con un toque';

  @override
  String get tv4TrackDesc =>
      'Tus objetivos diarios salen de tu edad y tu peso. Márcalos a medida que los cumples.';

  @override
  String get tv4PhotosTitle => 'Fotos de antes y después';

  @override
  String get tv4PhotosDesc =>
      'Haz la misma pose y luego pon las semanas una al lado de la otra.';

  @override
  String get tv4PostureTitle => 'Revisión de postura con tu cámara';

  @override
  String get tv4PostureDesc =>
      'Puntúa tu forma de estar de pie y te dice qué corregir.';

  @override
  String get tv4ReportTitle => 'Tu informe semanal';

  @override
  String get tv4ReportDesc =>
      'Entrenamiento, sueño y alimentación en una sola página, cada semana.';

  @override
  String get tv4BreakdownTitle => 'Qué sube tu puntuación';

  @override
  String get tv4BreakdownDesc =>
      'Muestra cuánto aporta cada factor y tu siguiente paso.';

  @override
  String get reminderProTitle => 'Los recordatorios vienen con Pro';

  @override
  String get reminderProDesc =>
      'Te avisamos a la hora de entrenar, comer y dormir.';

  @override
  String get nFw1Title => 'Día dos, nuevos ejercicios';

  @override
  String get nFw1Body =>
      'El entrenamiento de hoy es distinto al de ayer. Son solo unos minutos.';

  @override
  String get nFw2Title => 'Tu primera medalla de racha está cerca';

  @override
  String get nFw2Body =>
      'Completa tres días seguidos y se desbloquea la medalla de racha de 3 días.';

  @override
  String get nFw3Title => 'Día de medirte';

  @override
  String get nFw3Body =>
      'Mide tu altura y guárdala. Hoy tu gráfico suma un punto nuevo.';

  @override
  String get nFw4Title => 'Veamos tu postura';

  @override
  String get nFw4Body =>
      'La revisión de postura con la cámara lleva un minuto. Mira tu puntuación.';

  @override
  String get nFw5Title => 'Hazte tu primera foto';

  @override
  String get nFw5Body =>
      'Hazte una foto hoy. En unas semanas las pondrás una al lado de la otra.';

  @override
  String get nFw6Title => 'Tu primera semana termina mañana';

  @override
  String get nFw6Body =>
      'Completa el día de hoy y tu informe semanal estará listo mañana.';

  @override
  String get nFw7Title => 'Tu primera semana está completa';

  @override
  String get nFw7Body =>
      'Tu informe semanal está listo. Mide también tu altura una vez más.';

  @override
  String nPmFirstTitle(String name) {
    return '$name, es hora de tu primera comida.';
  }

  @override
  String get nPmFirstTitleNoName => 'Es hora de tu primera comida.';

  @override
  String get nPmFirstBody =>
      'Tu comida personalizada está lista. Si no la quieres, tus macros y los nutrientes que necesitas también están listos. No te saltes la primera comida por nada.';

  @override
  String nPmMealTitle(String name, int n) {
    return '$name, es hora de la comida $n.';
  }

  @override
  String nPmMealTitleNoName(int n) {
    return 'Es hora de la comida $n.';
  }

  @override
  String nPmMealBody(int protein, int calcium) {
    return '$protein g de proteína y $calcium mg de calcio. No te saltes esta comida por nada.';
  }

  @override
  String get nPmWaterTitle => '¿Estás bebiendo suficiente agua?';

  @override
  String nPmWaterBody(String name, String liters) {
    return '$name, acuérdate de beber agua durante el día. Tu objetivo diario es $liters.';
  }

  @override
  String nPmWaterBodyNoName(String liters) {
    return 'Acuérdate de beber agua durante el día. Tu objetivo diario es $liters.';
  }

  @override
  String get nPmTrainTitle => '¡Faltan 30 minutos para tu entrenamiento!';

  @override
  String nPmTrainBody(int count, int minutes) {
    return 'Tu programa personalizado te espera. Hoy: $count ejercicios, unos $minutes minutos.';
  }

  @override
  String get nPmHabitTitle =>
      'Durante el día puedes saltar un poco la cuerda y estirar';

  @override
  String nPmHabitBody(String name) {
    return '$name, no olvides estos pequeños hábitos.';
  }

  @override
  String get nPmHabitBodyNoName => 'No olvides estos pequeños hábitos.';

  @override
  String nPmSleepTitle(String name) {
    return '$name, se acerca tu hora de dormir.';
  }

  @override
  String get nPmSleepTitleNoName => 'Se acerca tu hora de dormir.';

  @override
  String get pwMoreFeatures => 'Y muchas funciones más.';

  @override
  String get libTitle => 'Biblioteca de ejercicios';

  @override
  String libCount(int count) {
    return '$count ejercicios';
  }

  @override
  String get libJump => 'Saltos';

  @override
  String get libHang => 'Colgarse';

  @override
  String get libStretch => 'Estiramientos';

  @override
  String get libStrength => 'Fuerza';

  @override
  String get libPosture => 'Postura';

  @override
  String get libWeights => 'Pesas';

  @override
  String get libWeightsNote =>
      'Necesitas mancuernas o una banda. Elige un peso con el que termines cada repetición con buena técnica.';

  @override
  String get plFoodTurkey => 'Pechuga de pavo';

  @override
  String get plFoodCod => 'Bacalao';

  @override
  String get plFoodBeans => 'Alubias rojas';

  @override
  String get plFoodQuinoa => 'Quinoa';

  @override
  String get plFoodSweetPotato => 'Boniato';

  @override
  String get plFoodApple => 'Manzana';

  @override
  String get plFoodBerries => 'Fresas';

  @override
  String get plFoodMozzarella => 'Mozzarella';

  @override
  String get plFoodHummus => 'Hummus';

  @override
  String get plFoodGreenBeans => 'Judías verdes';

  @override
  String get mgTitle => 'Hora de medirte';

  @override
  String mgBody(int days) {
    return 'Han pasado $days días desde tu última medición. Mide tu altura antes de seguir.';
  }

  @override
  String get mgTip1 => 'Sin zapatos, talones contra la pared.';

  @override
  String get mgTip2 => 'Mira al frente y apoya un libro plano sobre tu cabeza.';

  @override
  String get mgTip3 =>
      'Mídete por la mañana. La altura baja un poco durante el día.';

  @override
  String get mgLater => 'Hoy no puedo medirme';

  @override
  String get paTitle => 'Respuestas de tu plan';

  @override
  String get paSubtitle =>
      'Tu plan y tus recordatorios dependen de esto. Cambia una y se actualizan.';

  @override
  String get paRowSubtitle => 'Días de entrenamiento, objetivo y horarios';

  @override
  String get paWorkout => 'Entrenamiento semanal';

  @override
  String get paGoal => 'Duración del programa';

  @override
  String get paBedtime => 'Hora de dormir';

  @override
  String get paWorkoutTime => 'Hora de entrenar';

  @override
  String get restoreDone => 'Tu compra se ha restaurado.';

  @override
  String get planPlaceTitle => 'Dónde entrenas';

  @override
  String get planPlaceHome => 'En casa, solo peso corporal';

  @override
  String get planPlaceGym => 'En gimnasio o con mancuernas';
}
