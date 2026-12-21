import 'dart:convert';

import 'package:drift/drift.dart';

import '../../domain/models/pregnancy_enums.dart';
import '../../domain/models/user_profile.dart';
import '../../domain/models/workout_plan.dart';
import '../db/app_database.dart';

class ProfileRepository {
  const ProfileRepository(this._db);
  final AppDatabase _db;

  Stream<UserProfileData?> watchProfile() {
    return _db.watchProfile().map((row) => row == null ? null : _mapRow(row));
  }

  Future<UserProfileData?> getProfile() async {
    final row = await _db.getProfile();
    return row == null ? null : _mapRow(row);
  }

  Future<void> saveProfile(UserProfileData data) async {
    await _db.upsertProfile(
      UserProfilesCompanion(
        id: const Value(1),
        isPregnant: Value(data.isPregnant),
        estimatedDueDate: Value(data.estimatedDueDate),
        stageStartDate: Value(data.stageStartDate),
        goalsJson: Value(jsonEncode(data.goals.map((g) => g.key).toList())),
        fitnessLevel: Value(data.fitnessLevel.key),
        initialEnergy: Value(data.initialEnergy.key),
        painAreasJson: Value(
          jsonEncode(data.painAreas.map((p) => p.key).toList()),
        ),
        equipmentJson: Value(
          jsonEncode(data.equipment.map((e) => e.key).toList()),
        ),
        disclaimerAccepted: Value(data.disclaimerAccepted),
        disclaimerAcceptedAt: Value(data.disclaimerAcceptedAt),
        gaqpFlagged: Value(data.gaqpFlagged),
        doctorClearedConfirmed: Value(data.doctorClearedConfirmed),
        onboardingCompleted: Value(data.onboardingCompleted),
        audioEnabled: Value(data.audioEnabled),
        hapticsEnabled: Value(data.hapticsEnabled),
        remindersEnabled: Value(data.remindersEnabled),
        reminderHour: Value(data.reminderHour),
        reminderMinute: Value(data.reminderMinute),
        themeMode: Value(data.themeMode),
        weeklyTargetDays: Value(data.weeklyTargetDays),
        languageCode: Value(data.languageCode),
        lastDonationPromptAt: Value(data.lastDonationPromptAt),
        donationPromptCount: Value(data.donationPromptCount),
        donationOptOut: Value(data.donationOptOut),
      ),
    );
  }

  Future<void> setLanguageCode(String code) async {
    final existing = await getProfile();
    if (existing != null) {
      await saveProfile(existing.copyWith(languageCode: code));
    } else {
      await saveProfile(
        UserProfileData(
          isPregnant: true,
          stageStartDate: DateTime.now(),
          goals: const {WorkoutGoal.stayActive},
          fitnessLevel: FitnessLevel.beginner,
          initialEnergy: EnergyLevel.moderate,
          painAreas: const {},
          equipment: const {},
          disclaimerAccepted: false,
          gaqpFlagged: false,
          doctorClearedConfirmed: false,
          onboardingCompleted: false,
          languageCode: code,
        ),
      );
    }
  }

  Future<void> recordDonationPromptDismissed({bool optOut = false}) async {
    final existing = await getProfile();
    if (existing == null) return;
    await saveProfile(
      existing.copyWith(
        lastDonationPromptAt: DateTime.now(),
        donationPromptCount: existing.donationPromptCount + 1,
        donationOptOut: optOut ? true : existing.donationOptOut,
      ),
    );
  }

  Future<void> recordSafetyAcknowledgment({
    required String disclaimerVersion,
    required Map<String, bool> gaqpAnswers,
  }) {
    return _db.recordSafetyAcknowledgment(
      disclaimerVersion: disclaimerVersion,
      gaqpAnswersJson: jsonEncode(gaqpAnswers),
      at: DateTime.now(),
    );
  }

  Stream<DailyCheckInData?> watchTodayCheckIn() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return _db.watchCheckInForDate(today).map((row) {
      if (row == null) return null;
      final list = (jsonDecode(row.discomfortAreasJson) as List)
          .map((e) => PainArea.fromKey(e as String))
          .toSet();
      return DailyCheckInData(
        date: row.date,
        energyLevel: EnergyLevel.fromKey(row.energyLevel),
        discomfortAreas: list,
        mood: row.mood,
      );
    });
  }

  Future<void> saveTodayCheckIn({
    required EnergyLevel energyLevel,
    required Set<PainArea> discomfortAreas,
    String? mood,
  }) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return _db.upsertDailyCheckIn(
      dateOnly: today,
      energyLevel: energyLevel.key,
      discomfortAreasJson: jsonEncode(
        discomfortAreas.map((p) => p.key).toList(),
      ),
      mood: mood,
    );
  }

  Future<void> logWorkout({
    required String sessionId,
    required String sessionTitleAr,
    required String sessionType,
    required int pregnancyWeek,
    required int durationSeconds,
    required int exercisesCompleted,
    required int exercisesSkipped,
    int? rpeScore,
    required bool reducedIntensityUsed,
    String? feelingAfter,
  }) {
    return _db.insertWorkoutLog(
      WorkoutLogsCompanion.insert(
        sessionId: sessionId,
        sessionTitleAr: sessionTitleAr,
        sessionType: sessionType,
        pregnancyWeek: pregnancyWeek,
        durationSeconds: durationSeconds,
        exercisesCompleted: exercisesCompleted,
        exercisesSkipped: exercisesSkipped,
        rpeScore: Value(rpeScore),
        reducedIntensityUsed: Value(reducedIntensityUsed),
        feelingAfter: Value(feelingAfter),
        completedAt: DateTime.now(),
      ),
    );
  }

  Stream<List<WorkoutSessionLogEntry>> watchWorkoutHistory() {
    return _db.watchAllWorkoutLogs().map(
      (rows) => rows.map(_mapLog).toList(),
    );
  }

  Stream<List<WorkoutSessionLogEntry>> watchRecent7DayLogs() {
    final now = DateTime.now();
    final weekStart = DateTime(now.year, now.month, now.day)
        .subtract(const Duration(days: 6));
    return _db.watchLogsSince(weekStart).map(
      (rows) => rows.map(_mapLog).toList(),
    );
  }

  Future<void> resetAllData() => _db.resetAllData();

  WorkoutSessionLogEntry _mapLog(WorkoutLog row) => WorkoutSessionLogEntry(
    id: row.id,
    sessionId: row.sessionId,
    sessionTitleAr: row.sessionTitleAr,
    sessionType: row.sessionType,
    pregnancyWeek: row.pregnancyWeek,
    durationSeconds: row.durationSeconds,
    exercisesCompleted: row.exercisesCompleted,
    exercisesSkipped: row.exercisesSkipped,
    rpeScore: row.rpeScore,
    reducedIntensityUsed: row.reducedIntensityUsed,
    feelingAfter: row.feelingAfter,
    completedAt: row.completedAt,
  );

  UserProfileData _mapRow(UserProfile row) {
    return UserProfileData(
      isPregnant: row.isPregnant,
      estimatedDueDate: row.estimatedDueDate,
      stageStartDate: row.stageStartDate,
      goals: (jsonDecode(row.goalsJson) as List)
          .map((e) => WorkoutGoal.fromKey(e as String))
          .toSet(),
      fitnessLevel: FitnessLevel.fromKey(row.fitnessLevel),
      initialEnergy: EnergyLevel.fromKey(row.initialEnergy),
      painAreas: (jsonDecode(row.painAreasJson) as List)
          .map((e) => PainArea.fromKey(e as String))
          .toSet(),
      equipment: (jsonDecode(row.equipmentJson) as List)
          .map((e) => EquipmentItem.fromKey(e as String))
          .toSet(),
      disclaimerAccepted: row.disclaimerAccepted,
      disclaimerAcceptedAt: row.disclaimerAcceptedAt,
      gaqpFlagged: row.gaqpFlagged,
      doctorClearedConfirmed: row.doctorClearedConfirmed,
      onboardingCompleted: row.onboardingCompleted,
      audioEnabled: row.audioEnabled,
      hapticsEnabled: row.hapticsEnabled,
      remindersEnabled: row.remindersEnabled,
      reminderHour: row.reminderHour,
      reminderMinute: row.reminderMinute,
      themeMode: row.themeMode,
      weeklyTargetDays: row.weeklyTargetDays,
      languageCode: row.languageCode,
      lastDonationPromptAt: row.lastDonationPromptAt,
      donationPromptCount: row.donationPromptCount,
      donationOptOut: row.donationOptOut,
    );
  }
}
