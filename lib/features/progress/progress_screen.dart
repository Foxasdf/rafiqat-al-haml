import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app_providers.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/arabic_utils.dart';
import '../../core/widgets/surface_well.dart';
import '../../core/widgets/warning_signs_sheet.dart';
import '../../domain/models/workout_plan.dart';

class ProgressScreen extends ConsumerWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = context.palette;
    final text = Theme.of(context).textTheme;
    final isEn = ref.watch(isEnglishProvider);
    final age = ref.watch(currentGestationalAgeProvider);
    final historyAsync = ref.watch(workoutHistoryProvider);
    final recentAsync = ref.watch(recent7DayLogsProvider);

    final recentLogs = recentAsync.valueOrNull ?? const <WorkoutSessionLogEntry>[];
    final weeklyMinutes =
        (recentLogs.fold<int>(0, (s, l) => s + l.durationSeconds) / 60).round();
    final weeklySessions = recentLogs.length;

    return Scaffold(
      backgroundColor: p.paper,
      appBar: AppBar(
        title: Text(isEn ? 'Progress & Activity' : 'تقدّمي ونشاطي'),
        actions: const [
          Padding(
            padding: EdgeInsetsDirectional.only(end: 12),
            child: WarningSignsButton(compact: true),
          ),
        ],
      ),
      body: historyAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, __) => Center(
          child: Text(isEn ? "Couldn't load history" : 'تعذّر تحميل السجل'),
        ),
        data: (history) {
          final totalMinutes =
              (history.fold<int>(0, (s, l) => s + l.durationSeconds) / 60)
                  .round();

          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
            children: [
              SurfaceWell(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    MetricRing(
                      progress: weeklyMinutes / 150.0,
                      valueText: '$weeklyMinutes',
                      captionText: isEn ? 'min / 150' : 'دقيقة / 150',
                      size: 112,
                      strokeWidth: 9,
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            isEn ? 'Last 7 Days' : 'نشاط آخر 7 أيام',
                            style: text.titleMedium,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            weeklyMinutes >= 150
                                ? (isEn
                                      ? 'Wonderful! You reached this week’s gentle goal.'
                                      : 'أحسنتِ! حققتِ التوصية الأسبوعية بلطف.')
                                : (isEn
                                      ? 'Guidelines suggest ~150 gentle minutes per week — every step counts.'
                                      : 'توصي الإرشادات بنحو 150 دقيقة معتدلة أسبوعياً، وكل خطوة محسوبة.'),
                            style: text.bodySmall,
                          ),
                          const SizedBox(height: 10),
                          Wrap(
                            spacing: 14,
                            children: [
                              _MiniMetric(
                                label: isEn ? 'This week' : 'جلسات الأسبوع',
                                value: '$weeklySessions',
                              ),
                              _MiniMetric(
                                label: isEn ? 'All time' : 'الإجمالي',
                                value: isEn ? '${totalMinutes}m' : '$totalMinutes د',
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _WeeklyBarChart(logs: recentLogs, isEn: isEn),
              const SizedBox(height: 16),
              if (!age.isPrePregnancy)
                SurfaceWell(
                  color: p.primarySoft,
                  bordered: false,
                  child: Row(
                    children: [
                      Icon(Icons.favorite_outline_rounded, color: p.primaryDeep),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          '${age.progressFraction(isEn)} (${age.stage.label(isEn)})',
                          style: text.titleSmall?.copyWith(
                            color: p.primaryDeep,
                            fontFeatures: AppTheme.tabularFeatures,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 22),
              Text(
                isEn ? 'Completed Sessions' : 'سجل الجلسات المكتملة',
                style: text.titleMedium,
              ),
              const SizedBox(height: 10),
              if (history.isEmpty)
                SurfaceWell(
                  color: p.paperAlt,
                  bordered: false,
                  child: Column(
                    children: [
                      Icon(Icons.spa_outlined, color: p.muted, size: 36),
                      const SizedBox(height: 8),
                      Text(
                        isEn
                            ? 'Completed sessions will appear here right away'
                            : 'ستظهر هنا جميع جلساتكِ فور إنهائها',
                        style: text.bodyLarge,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        isEn
                            ? 'Stored privately on your device only.'
                            : 'محفوظة محلياً على جهازكِ فقط.',
                        style: text.bodySmall,
                      ),
                    ],
                  ),
                )
              else
                SurfaceWell(
                  padding: EdgeInsets.zero,
                  child: Column(
                    children: [
                      for (int i = 0; i < history.length; i++) ...[
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 42,
                                height: 42,
                                decoration: BoxDecoration(
                                  color: history[i].sessionType == 'kegel'
                                      ? p.claySoft
                                      : p.primarySoft,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(
                                  history[i].sessionType == 'kegel'
                                      ? Icons.spa_rounded
                                      : Icons.check_rounded,
                                  color: history[i].sessionType == 'kegel'
                                      ? p.clay
                                      : p.primaryDeep,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      history[i].sessionTitleAr,
                                      style: text.titleSmall,
                                    ),
                                    Text(
                                      isEn
                                          ? '${ArabicUtils.formatShortDate(history[i].completedAt, isEn: true)}, ${(history[i].durationSeconds / 60).ceil()} min'
                                          : '${ArabicUtils.formatShortDate(history[i].completedAt)}، ${(history[i].durationSeconds / 60).ceil()} دقيقة',
                                      style: text.bodySmall?.copyWith(
                                        fontFeatures: AppTheme.tabularFeatures,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              if (history[i].pregnancyWeek > 0)
                                Text(
                                  isEn
                                      ? 'Wk ${history[i].pregnancyWeek}'
                                      : 'أسبوع ${history[i].pregnancyWeek}',
                                  style: text.labelMedium?.copyWith(
                                    color: p.primaryDeep,
                                    fontFeatures: AppTheme.tabularFeatures,
                                  ),
                                ),
                            ],
                          ),
                        ),
                        if (i < history.length - 1) const Divider(),
                      ],
                    ],
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _MiniMetric extends StatelessWidget {
  const _MiniMetric({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: text.titleSmall?.copyWith(
            fontFeatures: AppTheme.tabularFeatures,
          ),
        ),
        Text(label, style: text.bodySmall),
      ],
    );
  }
}

class _WeeklyBarChart extends StatelessWidget {
  const _WeeklyBarChart({required this.logs, required this.isEn});
  final List<WorkoutSessionLogEntry> logs;
  final bool isEn;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final text = Theme.of(context).textTheme;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    final dayMinutes = List<int>.filled(7, 0);
    for (final log in logs) {
      final d = DateTime(
        log.completedAt.year,
        log.completedAt.month,
        log.completedAt.day,
      );
      final diff = today.difference(d).inDays;
      if (diff >= 0 && diff < 7) {
        dayMinutes[6 - diff] += (log.durationSeconds / 60).ceil();
      }
    }
    final maxMin = dayMinutes.fold<int>(25, (m, v) => v > m ? v : m);

    return SurfaceWell(
      color: p.paperAlt,
      bordered: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            isEn ? 'Daily Movement Minutes' : 'دقائق الحركة اليومية',
            style: text.titleSmall,
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 92,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (int i = 0; i < 7; i++) ...[
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        if (dayMinutes[i] > 0)
                          Text(
                            '${dayMinutes[i]}',
                            style: text.bodySmall?.copyWith(
                              fontSize: 11,
                              fontFeatures: AppTheme.tabularFeatures,
                            ),
                          ),
                        const SizedBox(height: 4),
                        Container(
                          height: (dayMinutes[i] / maxMin * 54)
                              .clamp(dayMinutes[i] > 0 ? 10.0 : 4.0, 54.0),
                          width: 20,
                          decoration: BoxDecoration(
                            color: dayMinutes[i] > 0 ? p.primary : p.rule,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          i == 6
                              ? (isEn ? 'Today' : 'اليوم')
                              : (isEn ? '${6 - i}d' : '${6 - i}ي'),
                          style: text.bodySmall?.copyWith(
                            fontSize: 11,
                            color: i == 6 ? p.primaryDeep : p.muted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
