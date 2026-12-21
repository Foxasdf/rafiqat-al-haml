import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app_providers.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/arabic_utils.dart';
import '../../core/widgets/exercise_detail_sheet.dart';
import '../../core/widgets/surface_well.dart';
import '../../core/widgets/warning_signs_sheet.dart';
import '../../domain/models/exercise.dart';
import '../../domain/models/pregnancy_enums.dart';
import '../../domain/services/safety_rule_engine.dart';

class ExerciseLibraryScreen extends ConsumerStatefulWidget {
  const ExerciseLibraryScreen({super.key});

  @override
  ConsumerState<ExerciseLibraryScreen> createState() =>
      _ExerciseLibraryScreenState();
}

class _ExerciseLibraryScreenState extends ConsumerState<ExerciseLibraryScreen> {
  final TextEditingController _searchController = TextEditingController();
  ExerciseCategory? _selectedCategory;
  bool _showExcluded = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final text = Theme.of(context).textTheme;
    final isEn = ref.watch(isEnglishProvider);
    final exercisesAsync = ref.watch(exercisesProvider);
    final profile = ref.watch(userProfileProvider).valueOrNull;
    final age = ref.watch(currentGestationalAgeProvider);
    final safety = ref.watch(safetyRuleEngineProvider);

    return Scaffold(
      backgroundColor: p.paper,
      appBar: AppBar(
        title: Text(isEn ? 'Exercise Library' : 'مكتبة التمارين'),
        actions: const [
          Padding(
            padding: EdgeInsetsDirectional.only(end: 12),
            child: WarningSignsButton(compact: true),
          ),
        ],
      ),
      body: exercisesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, __) => Center(
          child: Text(isEn ? "Couldn't load library" : 'تعذّر تحميل المكتبة'),
        ),
        data: (allExercises) {
          final query = ArabicUtils.normalizeForSearch(_searchController.text);
          final evaluated = <({Exercise exercise, SafetyDecision decision})>[];

          for (final ex in allExercises) {
            if (_selectedCategory != null && ex.category != _selectedCategory) {
              continue;
            }
            if (query.isNotEmpty) {
              final haystack = ArabicUtils.normalizeForSearch(
                '${ex.nameAr} ${ex.shortBenefitAr} ${ex.category.label(isEn)}',
              );
              if (!haystack.contains(query)) continue;
            }
            final decision = safety.evaluate(
              exercise: ex,
              isPregnant: profile?.isPregnant ?? true,
              pregnancyWeek: age.week,
              activePainAreas: profile?.painAreas ?? const {},
              availableEquipment: profile?.equipment ?? const {},
              restrictedToGentleOnly: profile?.restrictedToGentleOnly ?? false,
              ignoreEquipment: true,
            );
            if (!_showExcluded && !decision.isAllowed) continue;
            evaluated.add((exercise: ex, decision: decision));
          }

          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
            children: [
              TextField(
                controller: _searchController,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: isEn
                      ? 'Search moves (e.g., back, Kegel, ball)'
                      : 'ابحثي عن تمرين (مثل: ظهر، كيجل، كرة)',
                  prefixIcon: Icon(Icons.search_rounded, color: p.muted),
                  suffixIcon: _searchController.text.isEmpty
                      ? null
                      : IconButton(
                          onPressed: () {
                            _searchController.clear();
                            setState(() {});
                          },
                          icon: const Icon(Icons.close_rounded),
                        ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 44,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    Padding(
                      padding: const EdgeInsetsDirectional.only(end: 8),
                      child: ChoiceChip(
                        label: Text(isEn ? 'All' : 'الكل'),
                        selected: _selectedCategory == null,
                        onSelected: (_) =>
                            setState(() => _selectedCategory = null),
                      ),
                    ),
                    for (final cat in ExerciseCategory.values)
                      Padding(
                        padding: const EdgeInsetsDirectional.only(end: 8),
                        child: ChoiceChip(
                          label: Text(cat.label(isEn)),
                          selected: _selectedCategory == cat,
                          onSelected: (_) => setState(
                            () => _selectedCategory =
                                _selectedCategory == cat ? null : cat,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      age.isPrePregnancy
                          ? (isEn
                                ? 'Showing: ${evaluated.length} moves'
                                : 'المعروض: ${evaluated.length} تمريناً')
                          : (isEn
                                ? 'Week ${age.week}: ${evaluated.length} moves'
                                : 'المعروض للأسبوع ${age.week}: ${evaluated.length} تمريناً'),
                      style: text.labelMedium?.copyWith(
                        fontFeatures: AppTheme.tabularFeatures,
                      ),
                    ),
                  ),
                  FilterChip(
                    label: Text(isEn ? 'Show excluded' : 'إظهار المُستبعدة'),
                    selected: _showExcluded,
                    onSelected: (v) => setState(() => _showExcluded = v),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              if (evaluated.isEmpty)
                SurfaceWell(
                  color: p.paperAlt,
                  bordered: false,
                  child: Text(
                    isEn
                        ? 'No exercises match your current search.'
                        : 'لا توجد تمارين مطابقة لبحثكِ الحالي.',
                    style: text.bodyLarge,
                    textAlign: TextAlign.center,
                  ),
                )
              else
                SurfaceWell(
                  padding: EdgeInsets.zero,
                  child: Column(
                    children: [
                      for (int i = 0; i < evaluated.length; i++) ...[
                        _LibraryExerciseTile(
                          exercise: evaluated[i].exercise,
                          decision: evaluated[i].decision,
                          bellyScale: age.bellyScale,
                          isEn: isEn,
                        ),
                        if (i < evaluated.length - 1) const Divider(),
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

class _LibraryExerciseTile extends StatelessWidget {
  const _LibraryExerciseTile({
    required this.exercise,
    required this.decision,
    required this.bellyScale,
    required this.isEn,
  });

  final Exercise exercise;
  final SafetyDecision decision;
  final double bellyScale;
  final bool isEn;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final text = Theme.of(context).textTheme;
    final allowed = decision.isAllowed;

    return InkWell(
      onTap: () => showExerciseDetailSheet(
        context,
        exercise: exercise,
        bellyScale: bellyScale,
        safetyDecision: decision,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: allowed ? p.primarySoft : p.cautionSoft,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                allowed
                    ? (exercise.category == ExerciseCategory.pelvicFloor
                          ? Icons.spa_outlined
                          : Icons.accessibility_new_rounded)
                    : Icons.shield_outlined,
                color: allowed ? p.primaryDeep : p.caution,
                size: 22,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    exercise.nameAr,
                    style: text.titleSmall?.copyWith(
                      color: allowed ? p.ink : p.muted,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    allowed
                        ? exercise.shortBenefitAr
                        : (decision.primaryReason(isEn) ??
                              (isEn
                                  ? 'Excluded automatically'
                                  : 'مُستبعد تلقائياً')),
                    style: text.bodySmall?.copyWith(
                      color: allowed ? p.muted : p.caution,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 15,
              color: p.muted,
            ),
          ],
        ),
      ),
    );
  }
}
