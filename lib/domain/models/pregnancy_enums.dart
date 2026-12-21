enum PregnancyStage {
  prePregnancy('prePregnancy', 'قبل الحمل', 'Pre-Pregnancy'),
  trimester1('trimester1', 'الثلث الأول', 'First Trimester'),
  trimester2('trimester2', 'الثلث الثاني', 'Second Trimester'),
  trimester3('trimester3', 'الثلث الثالث', 'Third Trimester'),
  lateTerm('lateTerm', 'الأسبوع 41 فأكثر', 'Week 41+');

  const PregnancyStage(this.key, this.labelAr, this.labelEn);
  final String key;
  final String labelAr;
  final String labelEn;

  String label(bool isEn) => isEn ? labelEn : labelAr;
  bool get isPregnant => this != PregnancyStage.prePregnancy;

  static PregnancyStage fromKey(String key) {
    return PregnancyStage.values.firstWhere(
      (s) => s.key == key,
      orElse: () => PregnancyStage.prePregnancy,
    );
  }
}

enum FitnessLevel {
  beginner(
    'beginner',
    'مبتدئة',
    'Beginner',
    'أبدأ بخطوات هادئة وبسيطة',
    'Starting with calm, gentle steps',
  ),
  light(
    'light',
    'نشاط خفيف',
    'Lightly Active',
    'أتحرك أحياناً مثل المشي الخفيف',
    'I move occasionally, like easy walks',
  ),
  active(
    'active',
    'نشيطة بانتظام',
    'Regularly Active',
    'أتمرّن بانتظام قبل الحمل أو حالياً',
    'I exercise regularly before or during pregnancy',
  );

  const FitnessLevel(
    this.key,
    this.labelAr,
    this.labelEn,
    this.descriptionAr,
    this.descriptionEn,
  );
  final String key;
  final String labelAr;
  final String labelEn;
  final String descriptionAr;
  final String descriptionEn;

  String label(bool isEn) => isEn ? labelEn : labelAr;
  String description(bool isEn) => isEn ? descriptionEn : descriptionAr;

  static FitnessLevel fromKey(String key) => FitnessLevel.values.firstWhere(
    (v) => v.key == key,
    orElse: () => FitnessLevel.beginner,
  );
}

enum EnergyLevel {
  low('low', 'منخفضة', 'Low', 0.72),
  moderate('moderate', 'متوسطة', 'Moderate', 1.0),
  high('high', 'مرتفعة', 'High', 1.15);

  const EnergyLevel(
    this.key,
    this.labelAr,
    this.labelEn,
    this.durationMultiplier,
  );
  final String key;
  final String labelAr;
  final String labelEn;
  final double durationMultiplier;

  String label(bool isEn) => isEn ? labelEn : labelAr;

  static EnergyLevel fromKey(String key) => EnergyLevel.values.firstWhere(
    (v) => v.key == key,
    orElse: () => EnergyLevel.moderate,
  );
}

enum WorkoutGoal {
  stayActive('stayActive', 'الحفاظ على النشاط', 'Stay Gently Active'),
  backPainRelief('backPainRelief', 'تخفيف آلام الظهر والحوض', 'Ease Back & Pelvic Pain'),
  laborPrep('laborPrep', 'الاستعداد للولادة', 'Prepare for Labor'),
  gentleStrength('gentleStrength', 'قوة عضلية لطيفة', 'Gentle Strength'),
  flexibility('flexibility', 'المرونة والاسترخاء', 'Mobility & Relaxation'),
  pelvicFloor('pelvicFloor', 'تقوية قاع الحوض', 'Pelvic Floor Care');

  const WorkoutGoal(this.key, this.labelAr, this.labelEn);
  final String key;
  final String labelAr;
  final String labelEn;

  String label(bool isEn) => isEn ? labelEn : labelAr;

  static WorkoutGoal fromKey(String key) => WorkoutGoal.values.firstWhere(
    (v) => v.key == key,
    orElse: () => WorkoutGoal.stayActive,
  );
}

enum PainArea {
  lowerBack('lowerBack', 'أسفل الظهر', 'Lower Back'),
  hips('hips', 'الوركين', 'Hips'),
  pelvicFloor('pelvicFloor', 'قاع الحوض أو العانة', 'Pelvic Floor / Pubic'),
  neckShoulders('neckShoulders', 'الرقبة والكتفين', 'Neck & Shoulders');

  const PainArea(this.key, this.labelAr, this.labelEn);
  final String key;
  final String labelAr;
  final String labelEn;

  String label(bool isEn) => isEn ? labelEn : labelAr;

  static PainArea fromKey(String key) => PainArea.values.firstWhere(
    (v) => v.key == key,
    orElse: () => PainArea.lowerBack,
  );
}

enum EquipmentItem {
  mat('mat', 'سجادة يوغا', 'Yoga Mat'),
  resistanceBand('resistanceBand', 'أربطة مقاومة', 'Resistance Band'),
  dumbbells('dumbbells', 'دمبل خفيف (1–3 كجم)', 'Light Dumbbells (1–3 kg)'),
  stabilityBall('stabilityBall', 'كرة ولادة / ثبات', 'Birth / Stability Ball'),
  chair('chair', 'كرسي ثابت', 'Sturdy Chair');

  const EquipmentItem(this.key, this.labelAr, this.labelEn);
  final String key;
  final String labelAr;
  final String labelEn;

  String label(bool isEn) => isEn ? labelEn : labelAr;

  static EquipmentItem fromKey(String key) => EquipmentItem.values.firstWhere(
    (v) => v.key == key,
    orElse: () => EquipmentItem.mat,
  );
}

enum ExerciseCategory {
  warmup('warmup', 'الإحماء', 'Warm-Up'),
  strength('strength', 'القوة اللطيفة', 'Gentle Strength'),
  pelvicFloor('pelvicFloor', 'قاع الحوض والتنفس', 'Pelvic Floor & Breath'),
  mobilityPosture('mobilityPosture', 'المرونة والقوام', 'Mobility & Posture'),
  laborPrep('laborPrep', 'الاستعداد للولادة', 'Labor Prep'),
  cooldownStretch('cooldownStretch', 'التهدئة والإطالات', 'Cool-Down & Stretch');

  const ExerciseCategory(this.key, this.labelAr, this.labelEn);
  final String key;
  final String labelAr;
  final String labelEn;

  String label(bool isEn) => isEn ? labelEn : labelAr;

  static ExerciseCategory fromKey(String key) =>
      ExerciseCategory.values.firstWhere(
        (v) => v.key == key,
        orElse: () => ExerciseCategory.mobilityPosture,
      );
}

enum ExerciseMode {
  timed,
  reps,
  kegelInterval;

  static ExerciseMode fromKey(String key) => ExerciseMode.values.firstWhere(
    (v) => v.name == key,
    orElse: () => ExerciseMode.timed,
  );
}

enum SafetyFlag {
  supineFlat('supineFlat'),
  prone('prone'),
  highImpactJump('highImpactJump'),
  deepTwist('deepTwist'),
  valsalva('valsalva'),
  coreFlexion('coreFlexion'),
  asymmetricalShear('asymmetricalShear'),
  balanceRisk('balanceRisk'),
  overheadLongHold('overheadLongHold');

  const SafetyFlag(this.key);
  final String key;

  static SafetyFlag? tryFromKey(String key) {
    for (final flag in SafetyFlag.values) {
      if (flag.key == key) return flag;
    }
    return null;
  }
}
