import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:rafiqat_al_haml/domain/models/exercise.dart';
import 'package:rafiqat_al_haml/domain/models/pose_definition.dart';
import 'package:rafiqat_al_haml/domain/models/pregnancy_enums.dart';
import 'package:rafiqat_al_haml/domain/models/user_profile.dart';
import 'package:rafiqat_al_haml/domain/models/workout_plan.dart';
import 'package:rafiqat_al_haml/domain/services/plan_generator.dart';
import 'package:rafiqat_al_haml/domain/services/safety_rule_engine.dart';
import 'package:rafiqat_al_haml/domain/services/week_calculator.dart';

void main() {
  late List<Exercise> allExercises;
  late List<PlanBlueprint> blueprints;
  late Map<String, PoseDefinition> poses;
  const safety = SafetyRuleEngine();
  const generator = PlanGenerator();

  setUpAll(() {
    final exRaw =
        File('assets/data/exercises_ar.json').readAsStringSync(encoding: utf8);
    allExercises = (jsonDecode(exRaw) as List<dynamic>)
        .map((e) => Exercise.fromJson(e as Map<String, dynamic>))
        .toList();

    final bpRaw =
        File('assets/data/plan_templates.json').readAsStringSync(encoding: utf8);
    blueprints =
        ((jsonDecode(bpRaw) as Map<String, dynamic>)['blueprints'] as List)
            .map((e) => PlanBlueprint.fromJson(e as Map<String, dynamic>))
            .toList();

    final poseRaw = File('assets/animations/poses/poses_library.json')
        .readAsStringSync(encoding: utf8);
    poses = {};
    (jsonDecode(poseRaw) as Map<String, dynamic>).forEach((k, v) {
      poses[k] = PoseDefinition.fromJson(v as Map<String, dynamic>);
    });
  });

  group('Offline asset integrity', () {
    test('all exercises have unique IDs, valid poses, and Arabic content', () {
      final ids = allExercises.map((e) => e.id).toSet();
      expect(ids.length, allExercises.length);
      expect(allExercises.length, greaterThanOrEqualTo(50));

      for (final ex in allExercises) {
        expect(ex.nameAr.trim(), isNotEmpty, reason: 'Empty name for ${ex.id}');
        expect(ex.shortBenefitAr.trim(), isNotEmpty);
        expect(ex.stepsAr, isNotEmpty, reason: 'No steps for ${ex.id}');
        expect(ex.breathingInhaleAr.trim(), isNotEmpty);
        expect(ex.breathingExhaleAr.trim(), isNotEmpty);
        expect(ex.safetyTipsAr, isNotEmpty);
        expect(
          poses.containsKey(ex.poseId),
          isTrue,
          reason: 'Missing poseId ${ex.poseId} referenced by ${ex.id}',
        );
        if (ex.easierAlternativeId != null) {
          expect(
            ids.contains(ex.easierAlternativeId),
            isTrue,
            reason:
                'Broken easierAlternativeId ${ex.easierAlternativeId} in ${ex.id}',
          );
        }
      }
    });

    test('no cycle in easierAlternativeId chains', () {
      final byId = {for (final e in allExercises) e.id: e};
      for (final ex in allExercises) {
        final seen = <String>{ex.id};
        var curr = ex.easierAlternativeId;
        while (curr != null) {
          expect(
            seen.add(curr),
            isTrue,
            reason: 'Cycle detected starting from ${ex.id} at $curr',
          );
          curr = byId[curr]?.easierAlternativeId;
        }
      }
    });

    test('every allowed exercise alternative is also safe at that week', () {
      final byId = {for (final e in allExercises) e.id: e};
      for (final week in [6, 12, 14, 16, 20, 24, 28, 36, 40]) {
        for (final ex in allExercises) {
          final decision = safety.evaluate(
            exercise: ex,
            isPregnant: true,
            pregnancyWeek: week,
            activePainAreas: const {},
            availableEquipment: EquipmentItem.values.toSet(),
            restrictedToGentleOnly: false,
          );
          if (!decision.isAllowed || ex.easierAlternativeId == null) continue;
          final alt = byId[ex.easierAlternativeId]!;
          final altDecision = safety.evaluate(
            exercise: alt,
            isPregnant: true,
            pregnancyWeek: week,
            activePainAreas: const {},
            availableEquipment: EquipmentItem.values.toSet(),
            restrictedToGentleOnly: false,
          );
          expect(
            altDecision.isAllowed,
            isTrue,
            reason:
                'At week $week, safe ${ex.id} points to unsafe alternative ${alt.id} (${altDecision.reasons})',
          );
        }
      }
    });
  });

  group('WeekCalculator', () {
    test('calculates pre-pregnancy and trimester boundaries cleanly', () {
      final today = DateTime(2026, 6, 15);
      final pre = WeekCalculator.calculate(
        isPregnant: false,
        estimatedDueDate: null,
        today: today,
      );
      expect(pre.stage, PregnancyStage.prePregnancy);
      expect(pre.week, 0);
      expect(pre.bellyScale, 0.0);

      for (final expectedWeek in [1, 13, 14, 16, 20, 24, 27, 28, 40, 41]) {
        final edd = WeekCalculator.dueDateFromWeekAndDay(
          week: expectedWeek,
          dayInWeek: 2,
          today: today,
        );
        final res = WeekCalculator.calculate(
          isPregnant: true,
          estimatedDueDate: edd,
          today: today,
        );
        expect(res.week, expectedWeek);
        expect(res.dayInWeek, 2);
      }

      // Automatic advancement 7 days later
      final edd15 = WeekCalculator.dueDateFromWeekAndDay(
        week: 15,
        dayInWeek: 0,
        today: today,
      );
      final nextWeek = WeekCalculator.calculate(
        isPregnant: true,
        estimatedDueDate: edd15,
        today: today.add(const Duration(days: 7)),
      );
      expect(nextWeek.week, 16);
    });
  });

  group('SafetyRuleEngine exhaustive contraindications', () {
    test('blocks contraindicated movements at exact gestational cutoffs', () {
      for (int week = 1; week <= 42; week++) {
        for (final ex in allExercises) {
          final decision = safety.evaluate(
            exercise: ex,
            isPregnant: true,
            pregnancyWeek: week,
            activePainAreas: const {},
            availableEquipment: EquipmentItem.values.toSet(),
            restrictedToGentleOnly: false,
          );
          if (decision.isAllowed) {
            expect(ex.safetyFlags.contains(SafetyFlag.valsalva), isFalse);
            expect(ex.safetyFlags.contains(SafetyFlag.highImpactJump), isFalse);
            expect(ex.safetyFlags.contains(SafetyFlag.prone), isFalse);
            if (week >= 12) {
              expect(ex.safetyFlags.contains(SafetyFlag.deepTwist), isFalse);
            }
            if (week >= 14) {
              expect(ex.safetyFlags.contains(SafetyFlag.coreFlexion), isFalse);
            }
            if (week >= 16) {
              expect(ex.safetyFlags.contains(SafetyFlag.supineFlat), isFalse);
            }
            if (week >= 20) {
              expect(
                ex.safetyFlags.contains(SafetyFlag.overheadLongHold),
                isFalse,
              );
            }
            if (week >= 24) {
              expect(ex.safetyFlags.contains(SafetyFlag.balanceRisk), isFalse);
            }
          }
        }
      }
    });

    test('blocks pelvic/hip shear moves when pelvic pain is active', () {
      for (final ex in allExercises) {
        final d = safety.evaluate(
          exercise: ex,
          isPregnant: true,
          pregnancyWeek: 22,
          activePainAreas: const {PainArea.pelvicFloor},
          availableEquipment: EquipmentItem.values.toSet(),
          restrictedToGentleOnly: false,
        );
        if (d.isAllowed) {
          expect(ex.safetyFlags.contains(SafetyFlag.asymmetricalShear), isFalse);
          expect(ex.painCautionAreas.contains(PainArea.pelvicFloor), isFalse);
        }
      }
    });

    test('GAQ-P flagged user only receives gentle breathing/awareness moves', () {
      for (final ex in allExercises) {
        final d = safety.evaluate(
          exercise: ex,
          isPregnant: true,
          pregnancyWeek: 22,
          activePainAreas: const {},
          availableEquipment: EquipmentItem.values.toSet(),
          restrictedToGentleOnly: true,
        );
        if (d.isAllowed) {
          expect(ex.gentleGaqpSafe, isTrue, reason: '${ex.id} leaked!');
        }
      }
    });
  });

  group('PlanGenerator', () {
    test('always generates non-empty 3-phase safe sessions for every combo', () {
      for (final week in [0, 8, 16, 22, 32, 41]) {
        final isPregnant = week > 0;
        final edd = isPregnant
            ? WeekCalculator.dueDateFromWeekAndDay(week: week, dayInWeek: 0)
            : null;
        final age = WeekCalculator.calculate(
          isPregnant: isPregnant,
          estimatedDueDate: edd,
        );

        for (final equipment in [
          <EquipmentItem>{},
          {EquipmentItem.mat, EquipmentItem.chair},
          EquipmentItem.values.toSet(),
        ]) {
          for (final pain in [
            <PainArea>{},
            {PainArea.lowerBack, PainArea.pelvicFloor},
          ]) {
            for (final gaqp in [false, true]) {
              final profile = UserProfileData(
                isPregnant: isPregnant,
                estimatedDueDate: edd,
                stageStartDate: DateTime(2026, 6, 1),
                goals: const {
                  WorkoutGoal.stayActive,
                  WorkoutGoal.backPainRelief,
                  WorkoutGoal.laborPrep,
                },
                fitnessLevel: FitnessLevel.beginner,
                initialEnergy: EnergyLevel.moderate,
                painAreas: pain,
                equipment: equipment,
                disclaimerAccepted: true,
                gaqpFlagged: gaqp,
                doctorClearedConfirmed: false,
                onboardingCompleted: true,
                weeklyTargetDays: 4,
              );

              final plan = generator.generateWeeklyPlan(
                allExercises: allExercises,
                blueprints: blueprints,
                profile: profile,
                age: age,
              );

              expect(plan, isNotEmpty);
              for (final session in plan) {
                expect(session.items, isNotEmpty);
                expect(session.itemsForPhase(WorkoutPhase.warmup), isNotEmpty);
                expect(session.itemsForPhase(WorkoutPhase.main), isNotEmpty);
                expect(session.itemsForPhase(WorkoutPhase.cooldown), isNotEmpty);

                for (final item in session.items) {
                  final check = safety.evaluate(
                    exercise: item.exercise,
                    isPregnant: isPregnant,
                    pregnancyWeek: week,
                    activePainAreas: pain,
                    availableEquipment: equipment,
                    restrictedToGentleOnly: gaqp,
                  );
                  expect(
                    check.isAllowed,
                    isTrue,
                    reason:
                        'Plan leaked ${item.exercise.id} at week $week (gaqp=$gaqp, pain=$pain): ${check.reasons}',
                  );
                }
              }
            }
          }
        }
      }
    });
  });
}
