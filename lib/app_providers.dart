import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/services/audio_cue_service.dart';
import 'core/services/reminder_service.dart';
import 'data/datasources/bundled_assets_datasource.dart';
import 'data/db/app_database.dart';
import 'data/repositories/profile_repository.dart';
import 'domain/models/exercise.dart';
import 'domain/models/pose_definition.dart';
import 'domain/models/pregnancy_enums.dart';
import 'domain/models/user_profile.dart';
import 'domain/models/workout_plan.dart';
import 'domain/services/plan_generator.dart';
import 'domain/services/safety_rule_engine.dart';
import 'domain/services/week_calculator.dart';

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  return ProfileRepository(ref.watch(appDatabaseProvider));
});

final assetsDatasourceProvider = Provider<BundledAssetsDatasource>((ref) {
  return const BundledAssetsDatasource();
});

final safetyRuleEngineProvider = Provider<SafetyRuleEngine>((ref) {
  return const SafetyRuleEngine();
});

final planGeneratorProvider = Provider<PlanGenerator>((ref) {
  return PlanGenerator(safetyEngine: ref.watch(safetyRuleEngineProvider));
});

final reminderServiceProvider = Provider<ReminderService>((ref) {
  return ReminderService();
});

final audioCueServiceProvider = Provider<AudioCueService>((ref) {
  final service = AudioCueService();
  ref.onDispose(service.dispose);
  return service;
});

final userProfileProvider = StreamProvider<UserProfileData?>((ref) {
  return ref.watch(profileRepositoryProvider).watchProfile();
});

/// Active locale code ('ar' or 'en'), defaulting to 'ar' until selected.
final localeCodeProvider = Provider<String>((ref) {
  final code = ref.watch(userProfileProvider).valueOrNull?.languageCode;
  return code == 'en' ? 'en' : 'ar';
});

final isEnglishProvider = Provider<bool>((ref) {
  return ref.watch(localeCodeProvider) == 'en';
});

final exercisesProvider = FutureProvider<List<Exercise>>((ref) {
  final localeCode = ref.watch(localeCodeProvider);
  return ref
      .watch(assetsDatasourceProvider)
      .loadExercises(localeCode: localeCode);
});

final planBlueprintsProvider = FutureProvider<List<PlanBlueprint>>((ref) {
  return ref.watch(assetsDatasourceProvider).loadPlanBlueprints();
});

final safetyContentProvider = FutureProvider<SafetyContentBundle>((ref) {
  final localeCode = ref.watch(localeCodeProvider);
  return ref
      .watch(assetsDatasourceProvider)
      .loadSafetyContent(localeCode: localeCode);
});

final poseLibraryProvider = FutureProvider<Map<String, PoseDefinition>>((ref) {
  return ref.watch(assetsDatasourceProvider).loadPoseDefinitions();
});

final todayCheckInProvider = StreamProvider<DailyCheckInData?>((ref) {
  return ref.watch(profileRepositoryProvider).watchTodayCheckIn();
});

final workoutHistoryProvider = StreamProvider<List<WorkoutSessionLogEntry>>((
  ref,
) {
  return ref.watch(profileRepositoryProvider).watchWorkoutHistory();
});

final recent7DayLogsProvider = StreamProvider<List<WorkoutSessionLogEntry>>((
  ref,
) {
  return ref.watch(profileRepositoryProvider).watchRecent7DayLogs();
});

final currentGestationalAgeProvider = Provider<GestationalAge>((ref) {
  final profile = ref.watch(userProfileProvider).valueOrNull;
  if (profile == null) {
    return const GestationalAge(
      week: 0,
      dayInWeek: 0,
      stage: PregnancyStage.prePregnancy,
    );
  }
  return WeekCalculator.calculate(
    isPregnant: profile.isPregnant,
    estimatedDueDate: profile.estimatedDueDate,
  );
});

final weeklyPlanProvider = Provider<AsyncValue<List<WorkoutSessionPlan>>>((
  ref,
) {
  final profileAsync = ref.watch(userProfileProvider);
  final exercisesAsync = ref.watch(exercisesProvider);
  final blueprintsAsync = ref.watch(planBlueprintsProvider);
  final checkIn = ref.watch(todayCheckInProvider).valueOrNull;
  final isEn = ref.watch(isEnglishProvider);

  if (profileAsync.isLoading ||
      exercisesAsync.isLoading ||
      blueprintsAsync.isLoading) {
    return const AsyncValue.loading();
  }
  final profile = profileAsync.valueOrNull;
  final exercises = exercisesAsync.valueOrNull;
  final blueprints = blueprintsAsync.valueOrNull;
  if (profile == null || exercises == null || blueprints == null) {
    return const AsyncValue.data([]);
  }

  final age = WeekCalculator.calculate(
    isPregnant: profile.isPregnant,
    estimatedDueDate: profile.estimatedDueDate,
  );
  final generator = ref.watch(planGeneratorProvider);
  final plan = generator.generateWeeklyPlan(
    allExercises: exercises,
    blueprints: blueprints,
    profile: profile,
    age: age,
    energyOverride: checkIn?.energyLevel,
    dailyDiscomfortAreas: checkIn?.discomfortAreas,
    isEn: isEn,
  );
  return AsyncValue.data(plan);
});

final themeModeProvider = Provider<ThemeMode>((ref) {
  final mode = ref.watch(userProfileProvider).valueOrNull?.themeMode ?? 'light';
  return switch (mode) {
    'dark' => ThemeMode.dark,
    'system' => ThemeMode.system,
    _ => ThemeMode.light,
  };
});

/// One-shot flag raised after a completed workout when the gentle donation
/// reminder policy allows prompting on HomeScreen.
final pendingDonationPromptProvider = StateProvider<bool>((ref) => false);
