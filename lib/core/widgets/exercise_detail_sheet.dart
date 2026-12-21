import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app_providers.dart';
import '../../domain/models/exercise.dart';
import '../../domain/models/pregnancy_enums.dart';
import '../../domain/services/safety_rule_engine.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'exercise_media_view.dart';
import 'tactile_button.dart';

Future<void> showExerciseDetailSheet(
  BuildContext context, {
  required Exercise exercise,
  required double bellyScale,
  SafetyDecision? safetyDecision,
  VoidCallback? onSwapWithAlternative,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (ctx) => _ExerciseDetailContent(
      exercise: exercise,
      bellyScale: bellyScale,
      safetyDecision: safetyDecision,
      onSwapWithAlternative: onSwapWithAlternative,
    ),
  );
}

class _ExerciseDetailContent extends ConsumerWidget {
  const _ExerciseDetailContent({
    required this.exercise,
    required this.bellyScale,
    this.safetyDecision,
    this.onSwapWithAlternative,
  });

  final Exercise exercise;
  final double bellyScale;
  final SafetyDecision? safetyDecision;
  final VoidCallback? onSwapWithAlternative;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = context.palette;
    final text = Theme.of(context).textTheme;
    final isEn = ref.watch(isEnglishProvider);
    final excluded = safetyDecision != null && !safetyDecision!.isAllowed;

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.88,
      maxChildSize: 0.95,
      minChildSize: 0.5,
      builder: (context, scrollController) {
        return Column(
          children: [
            const SizedBox(height: 10),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: p.rule,
                borderRadius: BorderRadius.circular(99),
              ),
            ),
            Expanded(
              child: ListView(
                controller: scrollController,
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
                children: [
                  Text(exercise.category.label(isEn), style: text.labelMedium),
                  const SizedBox(height: 4),
                  Text(exercise.nameAr, style: text.headlineMedium),
                  const SizedBox(height: 6),
                  Text(exercise.shortBenefitAr, style: text.bodyLarge),
                  const SizedBox(height: 16),
                  if (excluded) ...[
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: p.cautionSoft,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.shield_outlined, color: p.caution, size: 20),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              safetyDecision!.primaryReason(isEn) ??
                                  (isEn
                                      ? 'Excluded automatically for your safety this week.'
                                      : 'مُستبعد تلقائياً لحماية سلامتكِ في هذا الأسبوع.'),
                              style: text.bodyMedium?.copyWith(
                                color: p.caution,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                  ExerciseMediaView(
                    exercise: exercise,
                    bellyScale: bellyScale,
                    height: 210,
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _MetaPill(
                        icon: exercise.mode == ExerciseMode.reps
                            ? Icons.repeat_rounded
                            : Icons.timer_outlined,
                        label: exercise.mode == ExerciseMode.reps
                            ? (isEn
                                  ? '${exercise.defaultReps} reps'
                                  : '${exercise.defaultReps} تكراراً')
                            : exercise.mode == ExerciseMode.kegelInterval
                                ? (isEn
                                      ? '${exercise.kegelCycles} cycles (lift ${exercise.kegelContractSeconds}s, release ${exercise.kegelRelaxSeconds}s)'
                                      : '${exercise.kegelCycles} دورات (شد ${exercise.kegelContractSeconds}ث، إرخاء ${exercise.kegelRelaxSeconds}ث)')
                                : (isEn
                                      ? '${exercise.defaultDurationSeconds}s'
                                      : '${exercise.defaultDurationSeconds} ثانية'),
                      ),
                      if (exercise.requiredEquipment.isEmpty)
                        _MetaPill(
                          icon: Icons.accessibility_new_rounded,
                          label: isEn ? 'Bodyweight only' : 'بوزن الجسم فقط',
                        )
                      else
                        for (final eq in exercise.requiredEquipment)
                          _MetaPill(
                            icon: Icons.fitness_center_rounded,
                            label: eq.label(isEn),
                          ),
                    ],
                  ),
                  const SizedBox(height: 22),
                  Text(isEn ? 'How to Perform' : 'خطوات الأداء', style: text.titleMedium),
                  const SizedBox(height: 10),
                  for (int i = 0; i < exercise.stepsAr.length; i++) ...[
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 26,
                            height: 26,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: p.primarySoft,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              '${i + 1}',
                              style: text.labelLarge?.copyWith(
                                color: p.primaryDeep,
                                fontFeatures: AppTheme.tabularFeatures,
                                fontSize: 13,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              exercise.stepsAr[i],
                              style: text.bodyLarge,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: 18),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: p.primarySoft,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.air_rounded, color: p.primaryDeep, size: 19),
                            const SizedBox(width: 8),
                            Text(
                              isEn ? 'Breathing Rhythm' : 'إيقاع التنفس',
                              style: text.titleSmall?.copyWith(color: p.primaryDeep),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          isEn
                              ? 'Inhale: ${exercise.breathingInhaleAr}'
                              : 'الشهيق: ${exercise.breathingInhaleAr}',
                          style: text.bodyMedium,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          isEn
                              ? 'Exhale: ${exercise.breathingExhaleAr}'
                              : 'الزفير: ${exercise.breathingExhaleAr}',
                          style: text.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(isEn ? 'Safety Tips' : 'نصائح السلامة', style: text.titleMedium),
                  const SizedBox(height: 8),
                  for (final tip in exercise.safetyTipsAr) ...[
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.verified_user_outlined,
                            color: p.primary,
                            size: 18,
                          ),
                          const SizedBox(width: 10),
                          Expanded(child: Text(tip, style: text.bodyMedium)),
                        ],
                      ),
                    ),
                  ],
                  if (exercise.watchOutDoming) ...[
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: p.cautionSoft,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.visibility_outlined, color: p.caution, size: 19),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              isEn
                                  ? 'Watch your belly midline: if you see doming or coning, ease off or swap to the gentler alternative.'
                                  : 'راقبي وسط بطنكِ: إذا ظهر بروز طولي (تقبّب)، خفّفي الحركة أو انتقلي للبديل الأخف.',
                              style: text.bodyMedium?.copyWith(color: p.caution),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
              child: Row(
                children: [
                  if (onSwapWithAlternative != null) ...[
                    Expanded(
                      child: TactileButton(
                        label: isEn ? 'Swap Easier' : 'اختاري بديلاً أخف',
                        isPrimary: false,
                        onPressed: () {
                          Navigator.of(context).pop();
                          onSwapWithAlternative!();
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                  ],
                  Expanded(
                    child: TactileButton(
                      label: isEn ? 'Close' : 'إغلاق',
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _MetaPill extends StatelessWidget {
  const _MetaPill({required this.icon, required this.label});
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: p.paperAlt,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: p.primaryDeep),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              label,
              style: TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: p.inkSecondary,
                fontFeatures: AppTheme.tabularFeatures,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
