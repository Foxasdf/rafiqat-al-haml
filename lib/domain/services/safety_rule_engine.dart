import '../models/exercise.dart';
import '../models/pregnancy_enums.dart';
import '../models/user_profile.dart';
import 'week_calculator.dart';

enum SafetyExclusionReason {
  supineAfterWeek16(
    'مُستبعد من الأسبوع 16 لتجنّب الاستلقاء المسطّح على الظهر',
    'Excluded from week 16 to avoid flat supine lying',
  ),
  proneInPregnancy(
    'مُستبعد أثناء الحمل لعدم ملاءمة الاستلقاء على البطن',
    'Excluded during pregnancy because prone lying is unsuitable',
  ),
  highImpactInPregnancy(
    'مُستبعد طوال الحمل لتجنّب القفز والارتطام العالي',
    'Excluded throughout pregnancy to avoid jumping and high impact',
  ),
  deepTwistInPregnancy(
    'مُستبعد من الأسبوع 12 لتجنّب الالتواء العميق للبطن',
    'Excluded from week 12 to avoid deep abdominal twisting',
  ),
  valsalvaRisk(
    'مُستبعد دائماً لمنع حبس النفس ومناورة فالسالفا',
    'Always excluded to prevent breath-holding (Valsalva maneuver)',
  ),
  coreFlexionAfterWeek14(
    'مُستبعد من الأسبوع 14 لتجنّب تقبّب عضلات البطن',
    'Excluded from week 14 to avoid abdominal doming (coning)',
  ),
  asymmetricalForPelvicPain(
    'مُستبعد لحماية الحوض ومفصل العانة عند وجود ألم',
    'Excluded to protect your hips and pubic joint during discomfort',
  ),
  unsupportedBalanceLatePregnancy(
    'مُستبعد من الأسبوع 24 لسلامة التوازن',
    'Excluded from week 24 for balance safety',
  ),
  overheadLongHold(
    'مُستبعد من الأسبوع 20 لتقليل الدوار وتقوّس الظهر',
    'Excluded from week 20 to reduce dizziness and back arching',
  ),
  outsideWeekRange(
    'خارج نطاق الأسابيع الموصى به لهذا التمرين',
    'Outside the recommended week range for this exercise',
  ),
  missingEquipment(
    'يتطلب أداة غير متوفرة حالياً في إعداداتكِ',
    'Requires equipment not selected in your settings',
  ),
  gaqpRequiresGentleOnly(
    'مؤجّل حتى استشارة طبيبتكِ؛ وضع التنفس والاسترخاء مفعّل',
    'Paused until doctor clearance; gentle breathing mode is active',
  );

  const SafetyExclusionReason(this.labelAr, this.labelEn);
  final String labelAr;
  final String labelEn;

  String label(bool isEn) => isEn ? labelEn : labelAr;
}

class SafetyDecision {
  const SafetyDecision({
    required this.isAllowed,
    this.reasons = const [],
    this.recommendedSubstituteId,
  });

  final bool isAllowed;
  final List<SafetyExclusionReason> reasons;
  final String? recommendedSubstituteId;

  String? get primaryReasonAr => reasons.isEmpty ? null : reasons.first.labelAr;
  String? primaryReason(bool isEn) =>
      reasons.isEmpty ? null : reasons.first.label(isEn);
}

/// Pure-Dart, single-source-of-truth safety filter implementing
/// ACOG 804, CSEP/SOGC 2019, GAQ-P, and RCOG/POGP safety rules.
class SafetyRuleEngine {
  const SafetyRuleEngine();

  static const int supineCutoffWeek = 16;
  static const int proneCutoffWeek = 1; // Excluded across all pregnancy weeks
  static const int deepTwistCutoffWeek = 12;
  static const int coreFlexionCutoffWeek = 14;
  static const int overheadCutoffWeek = 20;
  static const int balanceCutoffWeek = 24;

  SafetyDecision evaluate({
    required Exercise exercise,
    required bool isPregnant,
    required int pregnancyWeek,
    required Set<PainArea> activePainAreas,
    required Set<EquipmentItem> availableEquipment,
    required bool restrictedToGentleOnly,
    bool ignoreEquipment = false,
  }) {
    final reasons = <SafetyExclusionReason>[];

    if (exercise.safetyFlags.contains(SafetyFlag.valsalva)) {
      reasons.add(SafetyExclusionReason.valsalvaRisk);
    }

    if (restrictedToGentleOnly && !exercise.gentleGaqpSafe) {
      reasons.add(SafetyExclusionReason.gaqpRequiresGentleOnly);
    }

    if (!isPregnant) {
      if (!exercise.allowPrePregnancy) {
        reasons.add(SafetyExclusionReason.outsideWeekRange);
      }
    } else {
      if (pregnancyWeek < exercise.minWeek || pregnancyWeek > exercise.maxWeek) {
        reasons.add(SafetyExclusionReason.outsideWeekRange);
      }

      if (exercise.safetyFlags.contains(SafetyFlag.highImpactJump)) {
        reasons.add(SafetyExclusionReason.highImpactInPregnancy);
      }

      if (exercise.safetyFlags.contains(SafetyFlag.prone) &&
          pregnancyWeek >= proneCutoffWeek) {
        reasons.add(SafetyExclusionReason.proneInPregnancy);
      }

      if (exercise.safetyFlags.contains(SafetyFlag.deepTwist) &&
          pregnancyWeek >= deepTwistCutoffWeek) {
        reasons.add(SafetyExclusionReason.deepTwistInPregnancy);
      }

      if (exercise.safetyFlags.contains(SafetyFlag.coreFlexion) &&
          pregnancyWeek >= coreFlexionCutoffWeek) {
        reasons.add(SafetyExclusionReason.coreFlexionAfterWeek14);
      }

      if (exercise.safetyFlags.contains(SafetyFlag.supineFlat) &&
          pregnancyWeek >= supineCutoffWeek) {
        reasons.add(SafetyExclusionReason.supineAfterWeek16);
      }

      if (exercise.safetyFlags.contains(SafetyFlag.overheadLongHold) &&
          pregnancyWeek >= overheadCutoffWeek) {
        reasons.add(SafetyExclusionReason.overheadLongHold);
      }

      if (exercise.safetyFlags.contains(SafetyFlag.balanceRisk) &&
          pregnancyWeek >= balanceCutoffWeek) {
        reasons.add(SafetyExclusionReason.unsupportedBalanceLatePregnancy);
      }
    }

    final hasPelvicOrHipPain = activePainAreas.contains(PainArea.pelvicFloor) ||
        activePainAreas.contains(PainArea.hips);
    if (hasPelvicOrHipPain &&
        (exercise.safetyFlags.contains(SafetyFlag.asymmetricalShear) ||
            exercise.painCautionAreas.contains(PainArea.pelvicFloor) ||
            exercise.painCautionAreas.contains(PainArea.hips))) {
      reasons.add(SafetyExclusionReason.asymmetricalForPelvicPain);
    }

    if (!ignoreEquipment) {
      final hasAll = exercise.requiredEquipment.every(
        availableEquipment.contains,
      );
      if (!hasAll) {
        reasons.add(SafetyExclusionReason.missingEquipment);
      }
    }

    return SafetyDecision(
      isAllowed: reasons.isEmpty,
      reasons: reasons,
      recommendedSubstituteId:
          reasons.isEmpty ? null : exercise.easierAlternativeId,
    );
  }

  List<String> activeSafetyNotes({
    required UserProfileData profile,
    required GestationalAge age,
    required Set<PainArea> activePainAreas,
    bool isEn = false,
  }) {
    final notes = <String>[];
    if (profile.restrictedToGentleOnly) {
      notes.add(
        isEn
            ? 'Gentle breathing & relaxation mode is active until your doctor clears exercise.'
            : 'وضع التنفس والاسترخاء الهادئ مفعّل حتى استشارة طبيبتكِ.',
      );
      return notes;
    }
    if (!age.isPrePregnancy) {
      notes.add(
        isEn
            ? 'High-impact jumps and breath-holding are excluded automatically.'
            : 'تُستبعد التمارين عالية الارتطام والقفز وحبس النفس تلقائياً.',
      );
      if (age.week >= deepTwistCutoffWeek) {
        notes.add(
          isEn
              ? 'Deep abdominal twists and prone lying are excluded.'
              : 'تم استبعاد الالتواءات العميقة للبطن والاستلقاء على البطن.',
        );
      }
      if (age.week >= coreFlexionCutoffWeek) {
        notes.add(
          isEn
              ? 'Direct core flexion (crunches) is excluded to protect your midline.'
              : 'تم استبعاد تمارين ثني البطن المباشرة لحماية العضلات.',
        );
      }
      if (age.week >= supineCutoffWeek) {
        notes.add(
          isEn
              ? 'Flat supine lying on your back is excluded automatically (week ${age.week}).'
              : 'تم استبعاد الاستلقاء المسطّح على الظهر تلقائياً (الأسبوع ${age.week}).',
        );
      }
      if (age.week >= overheadCutoffWeek) {
        notes.add(
          isEn
              ? 'Long overhead holds are excluded to reduce dizziness.'
              : 'تم استبعاد التمارين الطويلة فوق الرأس لتقليل الدوار.',
        );
      }
      if (age.week >= balanceCutoffWeek) {
        notes.add(
          isEn
              ? 'Chair- and wall-supported alternatives are enabled for balance safety.'
              : 'تم تفعيل بدائل مدعومة بالكرسي أو الجدار لدعم توازنكِ.',
        );
      }
    } else {
      notes.add(
        isEn
            ? 'Gentle preparation plan with no heavy lifting or breath-holding.'
            : 'خطة تهيئة لطيفة خالية من حبس النفس أو الأحمال الثقيلة.',
      );
    }

    if (activePainAreas.contains(PainArea.pelvicFloor) ||
        activePainAreas.contains(PainArea.hips)) {
      notes.add(
        isEn
            ? 'Only symmetrical moves are selected to protect your hips and pubic joint.'
            : 'تم اختيار حركات متماثلة فقط لحماية الحوض ومفصل العانة.',
      );
    }
    return notes;
  }
}
