import '../models/exercise.dart';
import '../models/pregnancy_enums.dart';
import '../models/user_profile.dart';
import '../models/workout_plan.dart';
import 'safety_rule_engine.dart';
import 'week_calculator.dart';

class PlanBlueprint {
  const PlanBlueprint({
    required this.id,
    required this.stage,
    required this.titleAr,
    required this.subtitleAr,
    this.titleEn = '',
    this.subtitleEn = '',
    required this.sessionType,
    required this.warmupCount,
    required this.mainCount,
    required this.cooldownCount,
    required this.preferredCategories,
    required this.goalTags,
  });

  final String id;
  final String stage;
  final String titleAr;
  final String subtitleAr;
  final String titleEn;
  final String subtitleEn;
  final String sessionType;
  final int warmupCount;
  final int mainCount;
  final int cooldownCount;
  final List<ExerciseCategory> preferredCategories;
  final Set<WorkoutGoal> goalTags;

  String title(bool isEn) =>
      isEn && titleEn.isNotEmpty ? titleEn : titleAr;
  String subtitle(bool isEn) =>
      isEn && subtitleEn.isNotEmpty ? subtitleEn : subtitleAr;

  factory PlanBlueprint.fromJson(Map<String, dynamic> json) => PlanBlueprint(
    id: json['id'] as String,
    stage: json['stage'] as String,
    titleAr: json['titleAr'] as String,
    subtitleAr: json['subtitleAr'] as String,
    titleEn: json['titleEn'] as String? ?? '',
    subtitleEn: json['subtitleEn'] as String? ?? '',
    sessionType: json['sessionType'] as String,
    warmupCount: (json['warmupCount'] as num).toInt(),
    mainCount: (json['mainCount'] as num).toInt(),
    cooldownCount: (json['cooldownCount'] as num).toInt(),
    preferredCategories: (json['preferredCategories'] as List)
        .map((c) => ExerciseCategory.fromKey(c as String))
        .toList(),
    goalTags: (json['goalTags'] as List)
        .map((g) => WorkoutGoal.fromKey(g as String))
        .toSet(),
  );
}

class PlanGenerator {
  const PlanGenerator({this.safetyEngine = const SafetyRuleEngine()});

  final SafetyRuleEngine safetyEngine;

  static const List<String> _arabicWeekDays = [
    'اليوم 1',
    'اليوم 2',
    'اليوم 3',
    'اليوم 4',
    'اليوم 5',
    'اليوم 6',
    'اليوم 7',
  ];

  static const List<String> _englishWeekDays = [
    'Day 1',
    'Day 2',
    'Day 3',
    'Day 4',
    'Day 5',
    'Day 6',
    'Day 7',
  ];

  String computePlanHash({
    required UserProfileData profile,
    required GestationalAge age,
    required EnergyLevel effectiveEnergy,
    required Set<PainArea> activePainAreas,
  }) {
    final goals = (profile.goals.map((g) => g.key).toList()..sort()).join(',');
    final eq = (profile.equipment.map((e) => e.key).toList()..sort()).join(',');
    final pain = (activePainAreas.map((p) => p.key).toList()..sort()).join(',');
    return [
      age.stage.key,
      age.week,
      profile.fitnessLevel.key,
      effectiveEnergy.key,
      profile.weeklyTargetDays,
      profile.restrictedToGentleOnly ? 'g' : 'f',
      goals,
      eq,
      pain,
      profile.languageCode ?? 'ar',
    ].join('|');
  }

  List<WorkoutSessionPlan> generateWeeklyPlan({
    required List<Exercise> allExercises,
    required List<PlanBlueprint> blueprints,
    required UserProfileData profile,
    required GestationalAge age,
    EnergyLevel? energyOverride,
    Set<PainArea>? dailyDiscomfortAreas,
    bool isEn = false,
  }) {
    final effectiveEnergy = energyOverride ?? profile.initialEnergy;
    final activePain = <PainArea>{
      ...profile.painAreas,
      ...?dailyDiscomfortAreas,
    };

    final safePool = allExercises.where((e) {
      return safetyEngine
          .evaluate(
            exercise: e,
            isPregnant: profile.isPregnant,
            pregnancyWeek: age.week,
            activePainAreas: activePain,
            availableEquipment: profile.equipment,
            restrictedToGentleOnly: profile.restrictedToGentleOnly,
          )
          .isAllowed;
    }).toList();

    final safetyNotes = safetyEngine.activeSafetyNotes(
      profile: profile,
      age: age,
      activePainAreas: activePain,
      isEn: isEn,
    );

    List<PlanBlueprint> stageBlueprints;
    if (profile.restrictedToGentleOnly) {
      stageBlueprints = blueprints
          .where((b) => b.id == 'gentle_gaqp_only')
          .toList();
    } else {
      stageBlueprints = blueprints
          .where((b) => b.stage == age.stage.key)
          .toList();
      if (stageBlueprints.isEmpty) {
        stageBlueprints = blueprints
            .where((b) => b.stage == 'trimester2')
            .toList();
      }
    }

    final targetDays = profile.restrictedToGentleOnly
        ? 3
        : profile.weeklyTargetDays.clamp(3, 5);
    final sessions = <WorkoutSessionPlan>[];
    final weekDays = isEn ? _englishWeekDays : _arabicWeekDays;

    for (int i = 0; i < targetDays; i++) {
      final bp = stageBlueprints[i % stageBlueprints.length];
      final items = _buildSessionItems(
        safePool: safePool,
        fallbackAll: allExercises,
        blueprint: bp,
        profile: profile,
        age: age,
        activePain: activePain,
        effectiveEnergy: effectiveEnergy,
        daySeed: i,
      );

      sessions.add(
        WorkoutSessionPlan(
          id: 'wk_${age.week}_d${i}_${bp.id}',
          dayIndex: i,
          dayLabelAr: weekDays[i % weekDays.length],
          titleAr: bp.title(isEn),
          subtitleAr: bp.subtitle(isEn),
          sessionType: bp.sessionType,
          pregnancyWeek: age.week,
          stage: age.stage,
          items: items,
          activeSafetyNotesAr: safetyNotes,
        ),
      );
    }

    return sessions;
  }

  WorkoutSessionPlan buildQuickKegelSession({
    required List<Exercise> allExercises,
    required UserProfileData profile,
    required GestationalAge age,
    required String mode, // 'beginner' | 'strength' | 'release'
    bool isEn = false,
  }) {
    final activePain = profile.painAreas;
    final safeKegels = allExercises.where((e) {
      if (e.category != ExerciseCategory.pelvicFloor) return false;
      return safetyEngine
          .evaluate(
            exercise: e,
            isPregnant: profile.isPregnant,
            pregnancyWeek: age.week,
            activePainAreas: activePain,
            availableEquipment: profile.equipment,
            restrictedToGentleOnly: profile.restrictedToGentleOnly,
          )
          .isAllowed;
    }).toList();

    final picked = <Exercise>[];
    if (mode == 'release') {
      _addIfExists(picked, safeKegels, 'w_diaphragmatic_breath');
      _addIfExists(picked, safeKegels, 'pf_kegel_release_focus');
      _addIfExists(picked, safeKegels, 'pf_box_calm_breath');
    } else if (mode == 'strength') {
      _addIfExists(picked, safeKegels, 'pf_tva_connection_breath');
      _addIfExists(picked, safeKegels, 'pf_kegel_slow_holds');
      _addIfExists(picked, safeKegels, 'pf_kegel_quick_flicks');
      _addIfExists(picked, safeKegels, 'pf_kegel_release_focus');
    } else {
      _addIfExists(picked, safeKegels, 'pf_kegel_slow_holds');
      _addIfExists(picked, safeKegels, 'pf_kegel_release_focus');
    }

    if (picked.isEmpty && safeKegels.isNotEmpty) {
      picked.add(safeKegels.first);
    }

    final items = <PlannedExerciseItem>[];
    for (int i = 0; i < picked.length; i++) {
      final ex = picked[i];
      items.add(
        PlannedExerciseItem(
          exercise: ex,
          phase: i == 0 && picked.length > 2
              ? WorkoutPhase.warmup
              : (i == picked.length - 1 && picked.length > 2
                    ? WorkoutPhase.cooldown
                    : WorkoutPhase.main),
          targetDurationSeconds: ex.defaultDurationSeconds,
          targetReps: ex.defaultReps,
          kegelCycles: ex.kegelCycles,
          restSecondsAfter: 8,
        ),
      );
    }

    final title = isEn
        ? switch (mode) {
            'release' => 'Pelvic Floor Release for Birth',
            'strength' => 'Daily Pelvic Floor Strength',
            _ => 'Gentle Kegel Practice',
          }
        : switch (mode) {
            'release' => 'إرخاء قاع الحوض للولادة',
            'strength' => 'تقوية يومية لقاع الحوض',
            _ => 'تمارين كيجل اللطيفة',
          };

    return WorkoutSessionPlan(
      id: 'kegel_${mode}_wk${age.week}',
      dayIndex: 0,
      dayLabelAr: isEn ? 'Today' : 'اليوم',
      titleAr: title,
      subtitleAr: isEn
          ? 'A quick balanced session of gentle lift and full release'
          : 'جلسة سريعة للتقوية والإرخاء المتوازن',
      sessionType: 'kegel',
      pregnancyWeek: age.week,
      stage: age.stage,
      items: items,
      activeSafetyNotesAr: [
        isEn
            ? 'Keep breathing naturally and never hold your breath.'
            : 'حافظي على التنفس الطبيعي ولا تحبسي أنفاسكِ.',
      ],
    );
  }

  void _addIfExists(List<Exercise> target, List<Exercise> pool, String id) {
    for (final ex in pool) {
      if (ex.id == id && !target.any((t) => t.id == id)) {
        target.add(ex);
        return;
      }
    }
  }

  List<PlannedExerciseItem> _buildSessionItems({
    required List<Exercise> safePool,
    required List<Exercise> fallbackAll,
    required PlanBlueprint blueprint,
    required UserProfileData profile,
    required GestationalAge age,
    required Set<PainArea> activePain,
    required EnergyLevel effectiveEnergy,
    required int daySeed,
  }) {
    final usedIds = <String>{};
    final result = <PlannedExerciseItem>[];

    double scale = effectiveEnergy.durationMultiplier;
    switch (profile.fitnessLevel) {
      case FitnessLevel.beginner:
        scale *= 0.85;
      case FitnessLevel.light:
        scale *= 1.0;
      case FitnessLevel.active:
        scale *= 1.1;
    }
    scale = scale.clamp(0.65, 1.25);

    int score(Exercise e, List<ExerciseCategory> preferredCats) {
      int s = 0;
      if (preferredCats.contains(e.category)) s += 20;
      for (final g in profile.goals) {
        if (e.goalTags.contains(g)) s += 12;
      }
      for (final g in blueprint.goalTags) {
        if (e.goalTags.contains(g)) s += 8;
      }
      if (activePain.contains(PainArea.lowerBack) &&
          e.goalTags.contains(WorkoutGoal.backPainRelief)) {
        s += 14;
      }
      if (age.stage == PregnancyStage.trimester3 &&
          e.goalTags.contains(WorkoutGoal.laborPrep)) {
        s += 10;
      }
      if (e.requiredEquipment.isNotEmpty) s += 4;
      return s;
    }

    List<Exercise> pickFromPool(
      List<Exercise> candidates,
      int count,
      List<ExerciseCategory> preferredCats,
    ) {
      final filtered = candidates.where((e) => !usedIds.contains(e.id)).toList();
      filtered.sort((a, b) {
        final diff = score(b, preferredCats).compareTo(score(a, preferredCats));
        if (diff != 0) return diff;
        final aHash = (a.id.hashCode + daySeed * 31) & 0x7fffffff;
        final bHash = (b.id.hashCode + daySeed * 31) & 0x7fffffff;
        return aHash.compareTo(bHash);
      });
      final chosen = filtered.take(count).toList();
      usedIds.addAll(chosen.map((e) => e.id));
      return chosen;
    }

    PlannedExerciseItem toItem(Exercise ex, WorkoutPhase phase) {
      int dur = ex.defaultDurationSeconds;
      int reps = ex.defaultReps;
      int cycles = ex.kegelCycles;
      if (ex.mode == ExerciseMode.timed) {
        dur = ((dur * scale) / 5).round().clamp(4, 18) * 5;
      } else if (ex.mode == ExerciseMode.reps) {
        reps = (reps * scale).round().clamp(6, 14);
      } else {
        cycles = (cycles * scale).round().clamp(4, 8);
      }
      final extraRest = effectiveEnergy == EnergyLevel.low ? 8 : 0;
      return PlannedExerciseItem(
        exercise: ex,
        phase: phase,
        targetDurationSeconds: dur,
        targetReps: reps,
        kegelCycles: cycles,
        restSecondsAfter: (ex.restSecondsAfter + extraRest).clamp(8, 35),
      );
    }

    final warmups = safePool
        .where((e) => e.category == ExerciseCategory.warmup)
        .toList();
    final chosenWarmups = pickFromPool(
      warmups,
      blueprint.warmupCount,
      const [ExerciseCategory.warmup],
    );
    result.addAll(chosenWarmups.map((e) => toItem(e, WorkoutPhase.warmup)));

    final mainCount = effectiveEnergy == EnergyLevel.low
        ? (blueprint.mainCount - 1).clamp(2, 5)
        : blueprint.mainCount;
    final mains = safePool
        .where((e) => blueprint.preferredCategories.contains(e.category))
        .toList();
    final chosenMains = pickFromPool(
      mains,
      mainCount,
      blueprint.preferredCategories,
    );
    result.addAll(chosenMains.map((e) => toItem(e, WorkoutPhase.main)));

    final hasPelvic = result.any(
      (i) => i.exercise.category == ExerciseCategory.pelvicFloor,
    );
    if (!hasPelvic && !profile.restrictedToGentleOnly) {
      final pf = safePool
          .where(
            (e) =>
                e.category == ExerciseCategory.pelvicFloor &&
                !usedIds.contains(e.id),
          )
          .toList();
      if (pf.isNotEmpty) {
        usedIds.add(pf.first.id);
        result.add(toItem(pf.first, WorkoutPhase.main));
      }
    }

    final cooldowns = safePool
        .where((e) => e.category == ExerciseCategory.cooldownStretch)
        .toList();
    final chosenCooldowns = pickFromPool(
      cooldowns,
      blueprint.cooldownCount,
      const [ExerciseCategory.cooldownStretch],
    );
    result.addAll(chosenCooldowns.map((e) => toItem(e, WorkoutPhase.cooldown)));

    if (result.isEmpty) {
      final ultraSafe = fallbackAll
          .where((e) => e.gentleGaqpSafe && e.requiredEquipment.isEmpty)
          .take(2);
      result.addAll(ultraSafe.map((e) => toItem(e, WorkoutPhase.warmup)));
    }

    return result;
  }
}
