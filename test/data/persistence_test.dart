import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rafiqat_al_haml/data/db/app_database.dart';
import 'package:rafiqat_al_haml/data/repositories/profile_repository.dart';
import 'package:rafiqat_al_haml/domain/models/pregnancy_enums.dart';
import 'package:rafiqat_al_haml/domain/models/user_profile.dart';

void main() {
  late AppDatabase db;
  late ProfileRepository repo;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repo = ProfileRepository(db);
  });

  tearDown(() async {
    await db.close();
  });

  test('saves and loads user profile, check-in, and workout log offline', () async {
    final profile = UserProfileData(
      isPregnant: true,
      estimatedDueDate: DateTime(2027, 4, 10),
      stageStartDate: DateTime(2026, 12, 20),
      goals: const {WorkoutGoal.backPainRelief, WorkoutGoal.pelvicFloor},
      fitnessLevel: FitnessLevel.light,
      initialEnergy: EnergyLevel.moderate,
      painAreas: const {PainArea.lowerBack},
      equipment: const {EquipmentItem.chair, EquipmentItem.stabilityBall},
      disclaimerAccepted: true,
      disclaimerAcceptedAt: DateTime(2026, 12, 20),
      gaqpFlagged: false,
      doctorClearedConfirmed: false,
      onboardingCompleted: true,
      remindersEnabled: true,
      reminderHour: 9,
      reminderMinute: 30,
    );

    await repo.saveProfile(profile);
    final loaded = await repo.getProfile();
    expect(loaded, isNotNull);
    expect(loaded!.isPregnant, isTrue);
    expect(loaded.onboardingCompleted, isTrue);
    expect(loaded.equipment, contains(EquipmentItem.stabilityBall));
    expect(loaded.reminderHour, 9);
    expect(loaded.reminderMinute, 30);

    await repo.logWorkout(
      sessionId: 'wk22_test',
      sessionTitleAr: 'قوة لطيفة ودعم القوام',
      sessionType: 'full',
      pregnancyWeek: 22,
      durationSeconds: 900,
      exercisesCompleted: 8,
      exercisesSkipped: 1,
      rpeScore: 13,
      reducedIntensityUsed: false,
      feelingAfter: 'great',
    );

    final logs = await repo.watchWorkoutHistory().first;
    expect(logs.length, 1);
    expect(logs.first.pregnancyWeek, 22);
    expect(logs.first.durationSeconds, 900);

    await repo.resetAllData();
    expect(await repo.getProfile(), isNull);
    expect(await repo.watchWorkoutHistory().first, isEmpty);
  });
}
