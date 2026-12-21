import '../models/pregnancy_enums.dart';

class GestationalAge {
  const GestationalAge({
    required this.week,
    required this.dayInWeek,
    required this.stage,
    this.daysRemainingToEdd,
  });

  /// 0 for pre-pregnancy; 1..42 for pregnancy.
  final int week;
  final int dayInWeek; // 0..6
  final PregnancyStage stage;
  final int? daysRemainingToEdd;

  bool get isPrePregnancy => stage == PregnancyStage.prePregnancy;

  /// Normalized belly silhouette factor 0.0 (pre-pregnancy) -> 1.0 (week 40).
  double get bellyScale {
    if (week <= 0) return 0.0;
    if (week <= 10) return 0.10;
    return ((week - 10) / 30.0).clamp(0.10, 1.0);
  }

  String get progressFractionLabel =>
      isPrePregnancy ? 'مرحلة الاستعداد' : 'الأسبوع $week من 40';

  String progressFraction(bool isEn) => isPrePregnancy
      ? (isEn ? 'Preparation Phase' : 'مرحلة الاستعداد')
      : (isEn ? 'Week $week of 40' : 'الأسبوع $week من 40');
}

/// Pure-Dart gestational week calculator using Naegele's 280-day convention.
/// Works 100% offline and advances automatically as device date progresses.
class WeekCalculator {
  const WeekCalculator._();

  static const int standardPregnancyDays = 280;

  static DateTime dateOnly(DateTime dt) => DateTime(dt.year, dt.month, dt.day);

  /// Computes Estimated Due Date (EDD) when user enters her current week & day.
  static DateTime dueDateFromWeekAndDay({
    required int week,
    required int dayInWeek,
    DateTime? today,
  }) {
    final now = dateOnly(today ?? DateTime.now());
    final clampedWeek = week.clamp(1, 42);
    final clampedDay = dayInWeek.clamp(0, 6);
    final elapsedDays = ((clampedWeek - 1) * 7) + clampedDay;
    return now.add(Duration(days: standardPregnancyDays - elapsedDays));
  }

  static PregnancyStage stageForWeek(int week, {required bool isPregnant}) {
    if (!isPregnant || week <= 0) return PregnancyStage.prePregnancy;
    if (week <= 13) return PregnancyStage.trimester1;
    if (week <= 27) return PregnancyStage.trimester2;
    if (week <= 40) return PregnancyStage.trimester3;
    return PregnancyStage.lateTerm;
  }

  static GestationalAge calculate({
    required bool isPregnant,
    required DateTime? estimatedDueDate,
    DateTime? today,
  }) {
    if (!isPregnant || estimatedDueDate == null) {
      return const GestationalAge(
        week: 0,
        dayInWeek: 0,
        stage: PregnancyStage.prePregnancy,
      );
    }

    final now = dateOnly(today ?? DateTime.now());
    final edd = dateOnly(estimatedDueDate);
    final lmp = edd.subtract(const Duration(days: standardPregnancyDays));
    final elapsedDays = now.difference(lmp).inDays;

    final clampedDays = elapsedDays.clamp(0, 42 * 7 - 1);
    final week = (clampedDays ~/ 7) + 1;
    final dayInWeek = clampedDays % 7;
    final remaining = edd.difference(now).inDays;

    return GestationalAge(
      week: week.clamp(1, 42),
      dayInWeek: dayInWeek,
      stage: stageForWeek(week, isPregnant: true),
      daysRemainingToEdd: remaining,
    );
  }
}
