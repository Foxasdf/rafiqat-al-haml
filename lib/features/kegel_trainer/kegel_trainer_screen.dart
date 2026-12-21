import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app_providers.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/surface_well.dart';
import '../../core/widgets/tactile_button.dart';
import '../../core/widgets/warning_signs_sheet.dart';

class KegelTrainerScreen extends ConsumerStatefulWidget {
  const KegelTrainerScreen({super.key});

  @override
  ConsumerState<KegelTrainerScreen> createState() => _KegelTrainerScreenState();
}

class _KegelTrainerScreenState extends ConsumerState<KegelTrainerScreen> {
  String _mode = 'beginner';

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final text = Theme.of(context).textTheme;
    final isEn = ref.watch(isEnglishProvider);
    final profile = ref.watch(userProfileProvider).valueOrNull;
    final exercisesAsync = ref.watch(exercisesProvider);
    final age = ref.watch(currentGestationalAgeProvider);

    return Scaffold(
      backgroundColor: p.paper,
      appBar: AppBar(
        title: Text(
          isEn ? 'Daily Pelvic Floor Practice' : 'تمارين قاع الحوض اليومية',
        ),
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
          child: Text(isEn ? "Couldn't load exercises" : 'تعذّر تحميل التمارين'),
        ),
        data: (exercises) {
          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: p.claySoft,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.spa_rounded, color: p.clay, size: 36),
                    const SizedBox(height: 12),
                    Text(
                      isEn
                          ? 'Balanced Daily Lift & Release'
                          : 'تقوية وإرخاء بتوازن يومي',
                      style: text.headlineMedium,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      isEn
                          ? 'Clinical guidelines recommend daily pelvic floor exercises to reduce leakage risk and prepare for birth — full relaxation matters just as much as gentle lifting.'
                          : 'توصي الإرشادات الطبية بأداء تمارين قاع الحوض يومياً لتقليل خطر تسرب البول وتهيئة جسمكِ للولادة، مع الاهتمام بالإرخاء الكامل بجانب الشد.',
                      style: text.bodyMedium,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              Text(
                isEn
                    ? 'Choose your session for today'
                    : 'اختاري الجلسة المناسبة لكِ الآن',
                style: text.titleMedium,
              ),
              const SizedBox(height: 12),
              SelectableOptionTile(
                title: isEn
                    ? 'Gentle Beginner Session'
                    : 'جلسة لطيفة للمبتدئات',
                subtitle: isEn
                    ? '2 minutes to learn calm lift and release'
                    : 'دقيقتان للتعرّف على الشد والإرخاء الهادئ',
                icon: Icons.air_rounded,
                selected: _mode == 'beginner',
                onTap: () => setState(() => _mode = 'beginner'),
              ),
              const SizedBox(height: 10),
              SelectableOptionTile(
                title: isEn
                    ? 'Balanced Strength Session'
                    : 'تقوية متوازنة لقاع الحوض',
                subtitle: isEn
                    ? '4 minutes combining slow holds and quick flicks'
                    : '4 دقائق تجمع بين الثبات البطيء والانقباضات السريعة',
                icon: Icons.fitness_center_rounded,
                selected: _mode == 'strength',
                onTap: () => setState(() => _mode = 'strength'),
              ),
              const SizedBox(height: 10),
              SelectableOptionTile(
                title: isEn
                    ? 'Deep Release for Birth'
                    : 'إرخاء عميق للاستعداد للولادة',
                subtitle: isEn
                    ? '3 minutes focused on releasing tension and long exhales'
                    : '3 دقائق تركّز على تحرير العضلات والتنفس الطويل',
                icon: Icons.self_improvement_rounded,
                selected: _mode == 'release',
                onTap: () => setState(() => _mode = 'release'),
              ),
              const SizedBox(height: 22),
              SurfaceWell(
                color: p.paperAlt,
                bordered: false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isEn ? 'Reminder before you begin' : 'تذكير مهم قبل البدء',
                      style: text.titleSmall,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      isEn
                          ? 'Never hold your breath or clench your glutes or thighs. Lift gently on the exhale and release completely on the inhale.'
                          : 'لا تحبسي أنفاسكِ، ولا تشدي الأرداف أو الفخذين. ابدئي دائماً مع الزفير، وأرخي العضلات بالكامل مع الشهيق.',
                      style: text.bodyMedium,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              TactileButton(
                label: isEn
                    ? 'Start Pelvic Floor Session'
                    : 'ابدئي جلسة قاع الحوض',
                icon: Icons.play_arrow_rounded,
                onPressed: profile == null
                    ? null
                    : () {
                        final session = ref
                            .read(planGeneratorProvider)
                            .buildQuickKegelSession(
                              allExercises: exercises,
                              profile: profile,
                              age: age,
                              mode: _mode,
                              isEn: isEn,
                            );
                        context.push('/workout-player', extra: session);
                      },
              ),
            ],
          );
        },
      ),
    );
  }
}
