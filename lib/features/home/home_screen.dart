import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app_providers.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/surface_well.dart';
import '../../core/widgets/tactile_button.dart';
import '../../core/widgets/warning_signs_sheet.dart';
import '../../domain/models/pregnancy_enums.dart';
import '../../domain/models/workout_plan.dart';
import '../../l10n/app_localizations.dart';
import '../support/donation_reminder_sheet.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = context.palette;
    final text = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context);
    final isEn = ref.watch(isEnglishProvider);
    final profile = ref.watch(userProfileProvider).valueOrNull;
    final age = ref.watch(currentGestationalAgeProvider);
    final planAsync = ref.watch(weeklyPlanProvider);
    final checkIn = ref.watch(todayCheckInProvider).valueOrNull;
    final recentLogs = ref.watch(recent7DayLogsProvider).valueOrNull ?? const [];

    ref.listen<bool>(pendingDonationPromptProvider, (prev, next) {
      if (next && context.mounted) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!context.mounted) return;
          ref.read(pendingDonationPromptProvider.notifier).state = false;
          showDonationReminderSheet(context, ref);
        });
      }
    });

    final weeklySeconds = recentLogs.fold<int>(
      0,
      (sum, log) => sum + log.durationSeconds,
    );
    final weeklyMinutes = (weeklySeconds / 60).round();
    final activeEnergy =
        checkIn?.energyLevel ?? profile?.initialEnergy ?? EnergyLevel.moderate;

    return Scaffold(
      backgroundColor: p.paper,
      appBar: AppBar(
        title: Text(l10n.appTitle, style: text.titleLarge),
        actions: const [
          Padding(
            padding: EdgeInsetsDirectional.only(end: 12),
            child: WarningSignsButton(),
          ),
        ],
      ),
      body: RefreshIndicator(
        color: p.primary,
        onRefresh: () async {
          ref.invalidate(exercisesProvider);
        },
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        age.isPrePregnancy
                            ? (isEn
                                  ? 'Welcome to Preparation'
                                  : 'مرحباً بكِ في مرحلة الاستعداد')
                            : (isEn
                                  ? 'Welcome to Week ${age.week}'
                                  : 'أهلاً بكِ في الأسبوع ${age.week}'),
                        style: text.headlineMedium?.copyWith(
                          fontFeatures: AppTheme.tabularFeatures,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        age.isPrePregnancy
                            ? (isEn
                                  ? 'Gentle steps to prepare your body.'
                                  : 'نبدأ بخطوات لطيفة تهيّئ جسمكِ.')
                            : (isEn
                                  ? '${age.stage.label(true)} — move safely at your own pace.'
                                  : '${age.stage.label(false)}، تتحرّكين اليوم بما يناسب جسمكِ.'),
                        style: text.bodyMedium?.copyWith(color: p.muted),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                MetricRing(
                  progress: weeklyMinutes / 150.0,
                  valueText: '$weeklyMinutes',
                  captionText: isEn ? 'of 150m' : 'من 150 د',
                  size: 88,
                  strokeWidth: 7.5,
                ),
              ],
            ),
            if (!age.isPrePregnancy) ...[
              const SizedBox(height: 14),
              ClipRRect(
                borderRadius: BorderRadius.circular(99),
                child: LinearProgressIndicator(
                  value: (age.week / 40.0).clamp(0.02, 1.0),
                  minHeight: 7,
                  backgroundColor: p.paperAlt,
                  color: p.primary,
                ),
              ),
              const SizedBox(height: 6),
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                spacing: 8,
                runSpacing: 4,
                children: [
                  Text(isEn ? 'Week 1' : 'أسبوع 1', style: text.bodySmall),
                  Text(
                    age.daysRemainingToEdd != null && age.daysRemainingToEdd! > 0
                        ? (isEn
                              ? 'About ${age.daysRemainingToEdd} days left'
                              : 'باقي نحو ${age.daysRemainingToEdd} يوماً')
                        : (isEn
                              ? 'Close to your big day'
                              : 'قريبة من موعدكِ السعيد'),
                    style: text.bodySmall?.copyWith(
                      fontFeatures: AppTheme.tabularFeatures,
                    ),
                  ),
                  Text(isEn ? 'Week 40' : 'أسبوع 40', style: text.bodySmall),
                ],
              ),
            ],
            if (profile != null && profile.restrictedToGentleOnly) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: p.cautionSoft,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.shield_outlined, color: p.caution, size: 20),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        isEn
                            ? 'Gentle breathing & relaxation mode is active until you speak with your doctor. Update clearance anytime in Profile.'
                            : 'وضع التنفس والاسترخاء الهادئ مفعّل حالياً حتى استشارة طبيبتكِ. يمكنكِ تحديث حالتكِ من تبويب ملفي.',
                        style: text.bodyMedium?.copyWith(color: p.caution),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 20),
            SurfaceWell(
              color: p.paperAlt,
              bordered: false,
              padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isEn ? 'How is your energy today?' : 'كيف طاقتكِ اليوم؟',
                    style: text.titleSmall,
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      for (final e in EnergyLevel.values) ...[
                        Expanded(
                          child: _EnergyPill(
                            label: e.label(isEn),
                            selected: activeEnergy == e,
                            isEn: isEn,
                            onTap: () {
                              ref
                                  .read(profileRepositoryProvider)
                                  .saveTodayCheckIn(
                                    energyLevel: e,
                                    discomfortAreas:
                                        checkIn?.discomfortAreas ?? const {},
                                  );
                            },
                          ),
                        ),
                        if (e != EnergyLevel.values.last)
                          const SizedBox(width: 8),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            planAsync.when(
              loading: () => const Padding(
                padding: EdgeInsets.all(32),
                child: Center(child: CircularProgressIndicator()),
              ),
              error: (_, __) => SurfaceWell(
                child: Text(
                  isEn
                      ? "Couldn't prepare today's plan"
                      : 'تعذّر تجهيز خطة اليوم',
                  style: text.bodyLarge,
                ),
              ),
              data: (sessions) {
                if (sessions.isEmpty) return const SizedBox.shrink();
                final todaySession = sessions.first;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _TodayWorkoutCard(session: todaySession, isEn: isEn),
                    const SizedBox(height: 16),
                    SurfaceWell(
                      color: p.claySoft,
                      bordered: false,
                      onTap: () => context.push('/kegel'),
                      child: Row(
                        children: [
                          Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              color: p.surface,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Icon(
                              Icons.spa_rounded,
                              color: p.clay,
                              size: 26,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  isEn
                                      ? 'Daily Pelvic Floor Practice'
                                      : 'تمرين قاع الحوض اليومي',
                                  style: text.titleSmall,
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  isEn
                                      ? '2 to 5 minutes for balanced strength & release'
                                      : 'دقيقتان إلى 5 دقائق للتقوية والإرخاء المتوازن',
                                  style: text.bodySmall,
                                ),
                              ],
                            ),
                          ),
                          Icon(
                            Icons.arrow_forward_ios_rounded,
                            size: 16,
                            color: p.clay,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      isEn ? 'Your Weekly Plan' : 'خطة أسبوعكِ',
                      style: text.titleMedium,
                    ),
                    const SizedBox(height: 10),
                    SurfaceWell(
                      padding: EdgeInsets.zero,
                      child: Column(
                        children: [
                          for (int i = 0; i < sessions.length; i++) ...[
                            _WeekSessionRow(
                              session: sessions[i],
                              isToday: i == 0,
                              isEn: isEn,
                            ),
                            if (i < sessions.length - 1) const Divider(),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    if (todaySession.activeSafetyNotesAr.isNotEmpty)
                      SurfaceWell(
                        color: p.primarySoft,
                        bordered: false,
                        padding: const EdgeInsets.all(14),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.verified_user_outlined,
                              color: p.primaryDeep,
                              size: 20,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                todaySession.activeSafetyNotesAr.first,
                                style: text.bodyMedium?.copyWith(
                                  color: p.primaryDeep,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _TodayWorkoutCard extends StatelessWidget {
  const _TodayWorkoutCard({required this.session, required this.isEn});
  final WorkoutSessionPlan session;
  final bool isEn;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final text = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context);
    final warmCount = session.itemsForPhase(WorkoutPhase.warmup).length;
    final mainCount = session.itemsForPhase(WorkoutPhase.main).length;
    final coolCount = session.itemsForPhase(WorkoutPhase.cooldown).length;

    return SurfaceWell(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 6,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: p.primarySoft,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  isEn ? "Today's Workout" : 'تمرين اليوم',
                  style: text.labelMedium?.copyWith(
                    color: p.primaryDeep,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.schedule_rounded, size: 17, color: p.muted),
                  const SizedBox(width: 4),
                  Text(
                    isEn
                        ? '${session.estimatedMinutes} min'
                        : '${session.estimatedMinutes} دقيقة',
                    style: text.labelMedium?.copyWith(
                      fontFeatures: AppTheme.tabularFeatures,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(session.titleAr, style: text.headlineMedium),
          const SizedBox(height: 4),
          Text(
            session.subtitleAr,
            style: text.bodyMedium?.copyWith(color: p.muted),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _PhaseSummaryTag(
                label: isEn ? 'Warm-up $warmCount' : 'إحماء $warmCount',
              ),
              _PhaseSummaryTag(
                label: isEn ? 'Main $mainCount' : 'أساسي $mainCount',
              ),
              _PhaseSummaryTag(
                label: isEn ? 'Stretch $coolCount' : 'تهدئة $coolCount',
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                flex: 3,
                child: TactileButton(
                  label: l10n.startWorkout,
                  icon: Icons.play_arrow_rounded,
                  onPressed: () =>
                      context.push('/workout-player', extra: session),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 2,
                child: TactileButton(
                  label: isEn ? 'Preview' : 'استعراض',
                  isPrimary: false,
                  onPressed: () =>
                      context.push('/workout-preview', extra: session),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PhaseSummaryTag extends StatelessWidget {
  const _PhaseSummaryTag({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: p.paperAlt,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontFamily: AppTheme.fontFamily,
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: p.inkSecondary,
          fontFeatures: AppTheme.tabularFeatures,
        ),
      ),
    );
  }
}

class _EnergyPill extends StatelessWidget {
  const _EnergyPill({
    required this.label,
    required this.selected,
    required this.isEn,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final bool isEn;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Semantics(
      button: true,
      selected: selected,
      label: isEn ? 'Energy level: $label' : 'مستوى الطاقة: $label',
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          height: 44,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? p.surface : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: selected ? p.primary : p.rule,
              width: selected ? 1.6 : 1.0,
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontSize: 13,
              fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
              color: selected ? p.primaryDeep : p.muted,
            ),
          ),
        ),
      ),
    );
  }
}

class _WeekSessionRow extends StatelessWidget {
  const _WeekSessionRow({
    required this.session,
    required this.isToday,
    required this.isEn,
  });
  final WorkoutSessionPlan session;
  final bool isToday;
  final bool isEn;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final text = Theme.of(context).textTheme;
    return InkWell(
      onTap: () => context.push('/workout-preview', extra: session),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isToday ? p.primarySoft : p.paperAlt,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '${session.dayIndex + 1}',
                style: text.titleSmall?.copyWith(
                  color: isToday ? p.primaryDeep : p.muted,
                  fontFeatures: AppTheme.tabularFeatures,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(session.titleAr, style: text.titleSmall),
                  Text(
                    isEn
                        ? '${session.estimatedMinutes} min, ${session.items.length} moves'
                        : '${session.estimatedMinutes} دقيقة، ${session.items.length} تمارين',
                    style: text.bodySmall?.copyWith(
                      fontFeatures: AppTheme.tabularFeatures,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 16,
              color: p.muted,
            ),
          ],
        ),
      ),
    );
  }
}
