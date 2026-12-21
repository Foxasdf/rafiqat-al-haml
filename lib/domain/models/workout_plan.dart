import 'exercise.dart';
import 'pregnancy_enums.dart';

enum WorkoutPhase {
  warmup('الإحماء', 'Warm-Up'),
  main('التمارين الأساسية', 'Main Session'),
  cooldown('التهدئة والإطالات', 'Cool-Down & Stretch');

  const WorkoutPhase(this.labelAr, this.labelEn);
  final String labelAr;
  final String labelEn;

  String label(bool isEn) => isEn ? labelEn : labelAr;
}

class PlannedExerciseItem {
  const PlannedExerciseItem({
    required this.exercise,
    required this.phase,
    required this.targetDurationSeconds,
    required this.targetReps,
    required this.kegelCycles,
    required this.restSecondsAfter,
    this.isReducedIntensity = false,
  });

  final Exercise exercise;
  final WorkoutPhase phase;
  final int targetDurationSeconds;
  final int targetReps;
  final int kegelCycles;
  final int restSecondsAfter;
  final bool isReducedIntensity;

  int get estimatedSeconds {
    if (exercise.mode == ExerciseMode.timed) return targetDurationSeconds;
    if (exercise.mode == ExerciseMode.kegelInterval) {
      return (exercise.kegelContractSeconds + exercise.kegelRelaxSeconds) *
          kegelCycles;
    }
    return (targetReps * 4).clamp(20, 85);
  }

  PlannedExerciseItem withReducedIntensity() {
    if (exercise.mode == ExerciseMode.timed) {
      return PlannedExerciseItem(
        exercise: exercise,
        phase: phase,
        targetDurationSeconds: (targetDurationSeconds * 0.7).round().clamp(
          15,
          120,
        ),
        targetReps: targetReps,
        kegelCycles: kegelCycles,
        restSecondsAfter: restSecondsAfter + 10,
        isReducedIntensity: true,
      );
    }
    if (exercise.mode == ExerciseMode.kegelInterval) {
      return PlannedExerciseItem(
        exercise: exercise,
        phase: phase,
        targetDurationSeconds: targetDurationSeconds,
        targetReps: targetReps,
        kegelCycles: (kegelCycles - 2).clamp(3, 12),
        restSecondsAfter: restSecondsAfter + 5,
        isReducedIntensity: true,
      );
    }
    return PlannedExerciseItem(
      exercise: exercise,
      phase: phase,
      targetDurationSeconds: targetDurationSeconds,
      targetReps: (targetReps * 0.7).round().clamp(5, 16),
      kegelCycles: kegelCycles,
      restSecondsAfter: restSecondsAfter + 10,
      isReducedIntensity: true,
    );
  }

  PlannedExerciseItem swappedWith(Exercise replacement) {
    return PlannedExerciseItem(
      exercise: replacement,
      phase: phase,
      targetDurationSeconds: replacement.defaultDurationSeconds,
      targetReps: replacement.defaultReps,
      kegelCycles: replacement.kegelCycles,
      restSecondsAfter: replacement.restSecondsAfter,
      isReducedIntensity: true,
    );
  }
}

class WorkoutSessionPlan {
  const WorkoutSessionPlan({
    required this.id,
    required this.dayIndex,
    required this.dayLabelAr,
    required this.titleAr,
    required this.subtitleAr,
    required this.sessionType,
    required this.pregnancyWeek,
    required this.stage,
    required this.items,
    required this.activeSafetyNotesAr,
  });

  final String id;
  final int dayIndex; // 0..6 (or scheduled slot)
  final String dayLabelAr;
  final String titleAr;
  final String subtitleAr;
  final String sessionType; // 'full' | 'mobility' | 'breathing' | 'kegel'
  final int pregnancyWeek;
  final PregnancyStage stage;
  final List<PlannedExerciseItem> items;
  final List<String> activeSafetyNotesAr;

  List<PlannedExerciseItem> itemsForPhase(WorkoutPhase phase) =>
      items.where((i) => i.phase == phase).toList();

  int get estimatedTotalSeconds {
    if (items.isEmpty) return 0;
    int total = 0;
    for (int i = 0; i < items.length; i++) {
      total += items[i].estimatedSeconds;
      if (i < items.length - 1) total += items[i].restSecondsAfter;
    }
    return total;
  }

  int get estimatedMinutes => (estimatedTotalSeconds / 60).ceil().clamp(1, 60);

  Set<EquipmentItem> get requiredEquipment {
    final eq = <EquipmentItem>{};
    for (final item in items) {
      eq.addAll(item.exercise.requiredEquipment);
    }
    return eq;
  }
}

class WorkoutSessionLogEntry {
  const WorkoutSessionLogEntry({
    required this.id,
    required this.sessionId,
    required this.sessionTitleAr,
    required this.sessionType,
    required this.pregnancyWeek,
    required this.durationSeconds,
    required this.exercisesCompleted,
    required this.exercisesSkipped,
    this.rpeScore,
    required this.reducedIntensityUsed,
    this.feelingAfter,
    required this.completedAt,
  });

  final int id;
  final String sessionId;
  final String sessionTitleAr;
  final String sessionType;
  final int pregnancyWeek;
  final int durationSeconds;
  final int exercisesCompleted;
  final int exercisesSkipped;
  final int? rpeScore;
  final bool reducedIntensityUsed;
  final String? feelingAfter;
  final DateTime completedAt;
}
