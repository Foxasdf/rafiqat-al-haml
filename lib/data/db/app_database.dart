import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'tables.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    UserProfiles,
    DailyCheckIns,
    WorkoutLogs,
    SafetyAcknowledgments,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
    },
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.addColumn(userProfiles, userProfiles.languageCode);
        await m.addColumn(userProfiles, userProfiles.lastDonationPromptAt);
        await m.addColumn(userProfiles, userProfiles.donationPromptCount);
        await m.addColumn(userProfiles, userProfiles.donationOptOut);
      }
    },
  );

  Stream<UserProfile?> watchProfile() {
    return (select(userProfiles)..where((t) => t.id.equals(1)))
        .watchSingleOrNull();
  }

  Future<UserProfile?> getProfile() {
    return (select(userProfiles)..where((t) => t.id.equals(1)))
        .getSingleOrNull();
  }

  Future<void> upsertProfile(UserProfilesCompanion entry) async {
    await into(userProfiles).insertOnConflictUpdate(entry);
  }

  Future<void> recordSafetyAcknowledgment({
    required String disclaimerVersion,
    required String gaqpAnswersJson,
    required DateTime at,
  }) async {
    await into(safetyAcknowledgments).insert(
      SafetyAcknowledgmentsCompanion.insert(
        disclaimerVersion: disclaimerVersion,
        gaqpAnswersJson: gaqpAnswersJson,
        acknowledgedAt: at,
      ),
    );
  }

  Stream<DailyCheckIn?> watchCheckInForDate(DateTime dateOnly) {
    final start = DateTime(dateOnly.year, dateOnly.month, dateOnly.day);
    final end = start.add(const Duration(days: 1));
    return (select(dailyCheckIns)
          ..where((t) => t.date.isBiggerOrEqualValue(start) & t.date.isSmallerThanValue(end))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)])
          ..limit(1))
        .watchSingleOrNull();
  }

  Future<void> upsertDailyCheckIn({
    required DateTime dateOnly,
    required String energyLevel,
    required String discomfortAreasJson,
    String? mood,
  }) async {
    final start = DateTime(dateOnly.year, dateOnly.month, dateOnly.day);
    final end = start.add(const Duration(days: 1));
    await (delete(dailyCheckIns)
          ..where((t) => t.date.isBiggerOrEqualValue(start) & t.date.isSmallerThanValue(end)))
        .go();
    await into(dailyCheckIns).insert(
      DailyCheckInsCompanion.insert(
        date: start,
        energyLevel: energyLevel,
        discomfortAreasJson: Value(discomfortAreasJson),
        mood: Value(mood),
        createdAt: DateTime.now(),
      ),
    );
  }

  Future<int> insertWorkoutLog(WorkoutLogsCompanion entry) {
    return into(workoutLogs).insert(entry);
  }

  Stream<List<WorkoutLog>> watchAllWorkoutLogs() {
    return (select(workoutLogs)
          ..orderBy([(t) => OrderingTerm.desc(t.completedAt)]))
        .watch();
  }

  Stream<List<WorkoutLog>> watchLogsSince(DateTime since) {
    return (select(workoutLogs)
          ..where((t) => t.completedAt.isBiggerOrEqualValue(since))
          ..orderBy([(t) => OrderingTerm.desc(t.completedAt)]))
        .watch();
  }

  Future<void> resetAllData() async {
    await transaction(() async {
      await delete(dailyCheckIns).go();
      await delete(workoutLogs).go();
      await delete(safetyAcknowledgments).go();
      await delete(userProfiles).go();
    });
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'rafiqat_al_haml.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
