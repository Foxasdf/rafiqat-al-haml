import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app_providers.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/exercise_detail_sheet.dart';
import '../../core/widgets/surface_well.dart';
import '../../core/widgets/tactile_button.dart';
import '../../core/widgets/warning_signs_sheet.dart';
import '../../domain/models/exercise.dart';
import '../../domain/models/pregnancy_enums.dart';
import '../../domain/models/workout_plan.dart';

class WorkoutPreviewScreen extends ConsumerStatefulWidget {
  const WorkoutPreviewScreen({super.key, required this.initialSession});

  final WorkoutSessionPlan initialSession;

  @override
  ConsumerState<WorkoutPreviewScreen> createState() =>
      _WorkoutPreviewScreenState();
}

class _WorkoutPreviewScreenState extends ConsumerState<WorkoutPreviewScreen> {
  late WorkoutSessionPlan _session;

  @override
  void initState() {
    super.initState();
    _session = widget.initialSession;
  }

  void _swapToAlternative(int index, Exercise replacement, bool isEn) {
    final updated = List<PlannedExerciseItem>.from(_session.items);
    updated[index] = updated[index].swappedWith(replacement);
    setState(() {
      _session = WorkoutSessionPlan(
        id: _session.id,
        dayIndex: _session.dayIndex,
        dayLabelAr: _session.dayLabelAr,
        titleAr: _session.titleAr,
        subtitleAr: _session.subtitleAr,
        sessionType: _session.sessionType,
        pregnancyWeek: _session.pregnancyWeek,
        stage: _session.stage,
        items: updated,
        activeSafetyNotesAr: _session.activeSafetyNotesAr,
      );
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isEn
              ? 'Swapped with: ${replacement.nameAr}'
              : 'تم استبدال التمرين بـ: ${replacement.nameAr}',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final text = Theme.of(context).textTheme;
    final isEn = ref.watch(isEnglishProvider);
    final age = ref.watch(currentGestationalAgeProvider);
    final allExercises = ref.watch(exercisesProvider).valueOrNull ?? const [];
    final eq = _session.requiredEquipment;

    return Scaffold(
      backgroundColor: p.paper,
      appBar: AppBar(
        title: Text(isEn ? 'Workout Preview' : 'استعراض التمرين'),
        actions: const [
          Padding(
            padding: EdgeInsetsDirectional.only(end: 12),
            child: WarningSignsButton(compact: true),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 110),
        children: [
          Text(_session.titleAr, style: text.headlineMedium),
          const SizedBox(height: 6),
          Text(
            _session.subtitleAr,
            style: text.bodyLarge?.copyWith(color: p.muted),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _InfoChip(
                icon: Icons.schedule_rounded,
                label: isEn
                    ? '${_session.estimatedMinutes} min'
                    : '${_session.estimatedMinutes} دقيقة',
              ),
              _InfoChip(
                icon: Icons.verified_user_outlined,
                label: age.isPrePregnancy
                    ? (isEn ? 'Safe for prep phase' : 'آمن لمرحلة الاستعداد')
                    : (isEn ? 'Safe for Week ${age.week}' : 'آمن للأسبوع ${age.week}'),
                highlight: true,
              ),
              _InfoChip(
                icon: Icons.accessibility_new_rounded,
                label: eq.isEmpty
                    ? (isEn ? 'No equipment' : 'بدون معدات')
                    : eq.map((e) => e.label(isEn)).join(isEn ? ', ' : '، '),
              ),
            ],
          ),
          const SizedBox(height: 14),
          SurfaceWell(
            color: p.primarySoft,
            bordered: false,
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Icon(Icons.record_voice_over_outlined, color: p.primaryDeep),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    isEn
                        ? 'Talk Test: keep a comfortable moderate pace where you can speak a full sentence.'
                        : 'اختبار التحدث: حافظي على شدة متوسطة تسمح لكِ بالتحدث بجملة كاملة براحة.',
                    style: text.bodyMedium?.copyWith(color: p.primaryDeep),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          for (final phase in WorkoutPhase.values) ...[
            if (_session.itemsForPhase(phase).isNotEmpty) ...[
              Text(phase.label(isEn), style: text.titleMedium),
              const SizedBox(height: 8),
              SurfaceWell(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    for (int i = 0; i < _session.items.length; i++)
                      if (_session.items[i].phase == phase) ...[
                        _ExercisePreviewRow(
                          item: _session.items[i],
                          isEn: isEn,
                          onTap: () {
                            final item = _session.items[i];
                            final altId = item.exercise.easierAlternativeId;
                            Exercise? alt;
                            if (altId != null) {
                              for (final e in allExercises) {
                                if (e.id == altId) {
                                  alt = e;
                                  break;
                                }
                              }
                            }
                            showExerciseDetailSheet(
                              context,
                              exercise: item.exercise,
                              bellyScale: age.bellyScale,
                              onSwapWithAlternative: alt == null
                                  ? null
                                  : () => _swapToAlternative(i, alt!, isEn),
                            );
                          },
                        ),
                        if (i !=
                            _session.items.lastIndexWhere((x) => x.phase == phase))
                          const Divider(),
                      ],
                  ],
                ),
              ),
              const SizedBox(height: 18),
            ],
          ],
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
          decoration: BoxDecoration(
            color: p.paper,
            border: Border(top: BorderSide(color: p.rule)),
          ),
          child: TactileButton(
            label: isEn ? 'Start Session Now' : 'ابدئي الجلسة الآن',
            icon: Icons.play_arrow_rounded,
            onPressed: () =>
                context.push('/workout-player', extra: _session),
          ),
        ),
      ),
    );
  }
}

class _ExercisePreviewRow extends StatelessWidget {
  const _ExercisePreviewRow({
    required this.item,
    required this.isEn,
    required this.onTap,
  });
  final PlannedExerciseItem item;
  final bool isEn;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final text = Theme.of(context).textTheme;
    final ex = item.exercise;
    final metric = ex.mode == ExerciseMode.reps
        ? (isEn ? '${item.targetReps} reps' : '${item.targetReps} تكراراً')
        : ex.mode == ExerciseMode.kegelInterval
            ? (isEn ? '${item.kegelCycles} cycles' : '${item.kegelCycles} دورات')
            : (isEn
                  ? '${item.targetDurationSeconds}s'
                  : '${item.targetDurationSeconds} ثانية');

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: p.paperAlt,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                ex.category == ExerciseCategory.pelvicFloor
                    ? Icons.spa_outlined
                    : (ex.mode == ExerciseMode.reps
                          ? Icons.repeat_rounded
                          : Icons.timer_outlined),
                color: p.primaryDeep,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(ex.nameAr, style: text.titleSmall),
                  const SizedBox(height: 2),
                  Text(
                    metric,
                    style: text.bodySmall?.copyWith(
                      fontFeatures: AppTheme.tabularFeatures,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.info_outline_rounded, size: 20, color: p.muted),
          ],
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({
    required this.icon,
    required this.label,
    this.highlight = false,
  });

  final IconData icon;
  final String label;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: highlight ? p.primarySoft : p.paperAlt,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 16,
            color: highlight ? p.primaryDeep : p.muted,
          ),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              label,
              style: TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: highlight ? p.primaryDeep : p.inkSecondary,
                fontFeatures: AppTheme.tabularFeatures,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
