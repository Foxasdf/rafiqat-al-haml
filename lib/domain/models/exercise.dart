import 'pregnancy_enums.dart';

class Exercise {
  const Exercise({
    required this.id,
    required this.nameAr,
    required this.category,
    required this.shortBenefitAr,
    required this.stepsAr,
    required this.breathingInhaleAr,
    required this.breathingExhaleAr,
    required this.safetyTipsAr,
    required this.mode,
    required this.defaultDurationSeconds,
    required this.defaultReps,
    this.kegelContractSeconds = 4,
    this.kegelRelaxSeconds = 5,
    this.kegelCycles = 6,
    required this.minWeek,
    required this.maxWeek,
    required this.allowPrePregnancy,
    required this.gentleGaqpSafe,
    required this.requiredEquipment,
    required this.safetyFlags,
    required this.painCautionAreas,
    required this.goalTags,
    required this.watchOutDoming,
    this.easierAlternativeId,
    required this.poseId,
    this.restSecondsAfter = 15,
    this.lottieAssetPath,
  });

  final String id;
  final String nameAr;
  final ExerciseCategory category;
  final String shortBenefitAr;
  final List<String> stepsAr;
  final String breathingInhaleAr;
  final String breathingExhaleAr;
  final List<String> safetyTipsAr;
  final ExerciseMode mode;
  final int defaultDurationSeconds;
  final int defaultReps;
  final int kegelContractSeconds;
  final int kegelRelaxSeconds;
  final int kegelCycles;
  final int minWeek;
  final int maxWeek;
  final bool allowPrePregnancy;
  final bool gentleGaqpSafe;
  final List<EquipmentItem> requiredEquipment;
  final Set<SafetyFlag> safetyFlags;
  final Set<PainArea> painCautionAreas;
  final Set<WorkoutGoal> goalTags;
  final bool watchOutDoming;
  final String? easierAlternativeId;
  final String poseId;
  final int restSecondsAfter;
  final String? lottieAssetPath;

  int get estimatedSeconds {
    if (mode == ExerciseMode.timed) return defaultDurationSeconds;
    if (mode == ExerciseMode.kegelInterval) {
      return (kegelContractSeconds + kegelRelaxSeconds) * kegelCycles;
    }
    // Average safe slow maternal tempo: ~4 seconds per rep
    return (defaultReps * 4).clamp(24, 90);
  }

  factory Exercise.fromJson(Map<String, dynamic> json) {
    return Exercise(
      id: json['id'] as String,
      nameAr: json['nameAr'] as String,
      category: ExerciseCategory.fromKey(json['category'] as String),
      shortBenefitAr: json['shortBenefitAr'] as String,
      stepsAr: List<String>.from(json['stepsAr'] as List),
      breathingInhaleAr: json['breathingInhaleAr'] as String,
      breathingExhaleAr: json['breathingExhaleAr'] as String,
      safetyTipsAr: List<String>.from(json['safetyTipsAr'] as List),
      mode: ExerciseMode.fromKey(json['mode'] as String),
      defaultDurationSeconds: (json['defaultDurationSeconds'] as num).toInt(),
      defaultReps: (json['defaultReps'] as num).toInt(),
      kegelContractSeconds: (json['kegelContractSeconds'] as num?)?.toInt() ?? 4,
      kegelRelaxSeconds: (json['kegelRelaxSeconds'] as num?)?.toInt() ?? 5,
      kegelCycles: (json['kegelCycles'] as num?)?.toInt() ?? 6,
      minWeek: (json['minWeek'] as num).toInt(),
      maxWeek: (json['maxWeek'] as num).toInt(),
      allowPrePregnancy: json['allowPrePregnancy'] as bool? ?? true,
      gentleGaqpSafe: json['gentleGaqpSafe'] as bool? ?? false,
      requiredEquipment: (json['requiredEquipment'] as List)
          .map((e) => EquipmentItem.fromKey(e as String))
          .toList(),
      safetyFlags: (json['safetyFlags'] as List)
          .map((f) => SafetyFlag.tryFromKey(f as String))
          .whereType<SafetyFlag>()
          .toSet(),
      painCautionAreas: (json['painCautionAreas'] as List)
          .map((p) => PainArea.fromKey(p as String))
          .toSet(),
      goalTags: (json['goalTags'] as List)
          .map((g) => WorkoutGoal.fromKey(g as String))
          .toSet(),
      watchOutDoming: json['watchOutDoming'] as bool? ?? false,
      easierAlternativeId: json['easierAlternativeId'] as String?,
      poseId: json['poseId'] as String,
      restSecondsAfter: (json['restSecondsAfter'] as num?)?.toInt() ?? 15,
      lottieAssetPath: json['lottieAssetPath'] as String?,
    );
  }
}
