import 'package:drift/drift.dart';

class UserProfiles extends Table {
  IntColumn get id => integer().withDefault(const Constant(1))();
  BoolColumn get isPregnant => boolean().withDefault(const Constant(true))();
  DateTimeColumn get estimatedDueDate => dateTime().nullable()();
  DateTimeColumn get stageStartDate => dateTime()();
  TextColumn get goalsJson => text().withDefault(const Constant('[]'))();
  TextColumn get fitnessLevel =>
      text().withDefault(const Constant('beginner'))();
  TextColumn get initialEnergy =>
      text().withDefault(const Constant('moderate'))();
  TextColumn get painAreasJson => text().withDefault(const Constant('[]'))();
  TextColumn get equipmentJson => text().withDefault(const Constant('[]'))();
  BoolColumn get disclaimerAccepted =>
      boolean().withDefault(const Constant(false))();
  DateTimeColumn get disclaimerAcceptedAt => dateTime().nullable()();
  BoolColumn get gaqpFlagged => boolean().withDefault(const Constant(false))();
  BoolColumn get doctorClearedConfirmed =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get onboardingCompleted =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get audioEnabled => boolean().withDefault(const Constant(true))();
  BoolColumn get hapticsEnabled =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get remindersEnabled =>
      boolean().withDefault(const Constant(false))();
  IntColumn get reminderHour => integer().withDefault(const Constant(10))();
  IntColumn get reminderMinute => integer().withDefault(const Constant(0))();
  TextColumn get themeMode => text().withDefault(const Constant('system'))();
  IntColumn get weeklyTargetDays => integer().withDefault(const Constant(4))();
  // Added in schema v2
  TextColumn get languageCode => text().nullable()();
  DateTimeColumn get lastDonationPromptAt => dateTime().nullable()();
  IntColumn get donationPromptCount =>
      integer().withDefault(const Constant(0))();
  BoolColumn get donationOptOut =>
      boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

class DailyCheckIns extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get date => dateTime()();
  TextColumn get energyLevel => text()();
  TextColumn get discomfortAreasJson =>
      text().withDefault(const Constant('[]'))();
  TextColumn get mood => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
}

class WorkoutLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get sessionId => text()();
  TextColumn get sessionTitleAr => text()();
  TextColumn get sessionType => text()(); // 'full' | 'mobility' | 'breathing' | 'kegel'
  IntColumn get pregnancyWeek => integer()();
  IntColumn get durationSeconds => integer()();
  IntColumn get exercisesCompleted => integer()();
  IntColumn get exercisesSkipped => integer()();
  IntColumn get rpeScore => integer().nullable()();
  BoolColumn get reducedIntensityUsed =>
      boolean().withDefault(const Constant(false))();
  TextColumn get feelingAfter => text().nullable()();
  DateTimeColumn get completedAt => dateTime()();
}

class SafetyAcknowledgments extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get disclaimerVersion => text()();
  TextColumn get gaqpAnswersJson => text()();
  DateTimeColumn get acknowledgedAt => dateTime()();
}
