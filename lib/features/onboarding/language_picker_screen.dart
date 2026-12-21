import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app_providers.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/surface_well.dart';
import '../../core/widgets/tactile_button.dart';

/// Bilingual first-startup language selector.
/// Shown before onboarding whenever [UserProfileData.languageCode] is null.
class LanguagePickerScreen extends ConsumerStatefulWidget {
  const LanguagePickerScreen({super.key});

  @override
  ConsumerState<LanguagePickerScreen> createState() =>
      _LanguagePickerScreenState();
}

class _LanguagePickerScreenState extends ConsumerState<LanguagePickerScreen> {
  String _selected = 'en';
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final existing = ref.read(userProfileProvider).valueOrNull?.languageCode;
      if (existing != null) {
        setState(() => _selected = existing);
      } else {
        final sysLang =
            WidgetsBinding.instance.platformDispatcher.locale.languageCode;
        setState(() => _selected = sysLang == 'ar' ? 'ar' : 'en');
      }
    });
  }

  Future<void> _confirm() async {
    if (_saving) return;
    setState(() => _saving = true);
    try {
      await ref.read(profileRepositoryProvider).setLanguageCode(_selected);
      if (mounted) {
        final completed =
            ref.read(userProfileProvider).valueOrNull?.onboardingCompleted ??
            false;
        context.go(completed ? '/' : '/onboarding');
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final t = Theme.of(context).textTheme;

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(
        backgroundColor: p.paper,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 18),
                Center(
                  child: Container(
                    width: 76,
                    height: 76,
                    decoration: BoxDecoration(
                      color: p.primarySoft,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: p.primary.withValues(alpha: 0.28),
                      ),
                    ),
                    child: Icon(
                      Icons.spa_outlined,
                      size: 38,
                      color: p.primaryDeep,
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                Text(
                  'اختاري لغتكِ · Choose Your Language',
                  textAlign: TextAlign.center,
                  style: t.headlineSmall?.copyWith(
                    color: p.ink,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'رفيقة الحمل  /  Pregnancy Companion',
                  textAlign: TextAlign.center,
                  style: t.bodyMedium?.copyWith(color: p.muted),
                ),
                const SizedBox(height: 12),
                Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: p.surface,
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(color: p.rule),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.wifi_off_rounded,
                          size: 14,
                          color: p.primary,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '100% Offline · دون إنترنت',
                          style: t.labelSmall?.copyWith(
                            color: p.muted,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                _LanguageChoiceCard(
                  selected: _selected == 'ar',
                  title: 'العربية',
                  subtitle: 'واجهة عربية كاملة من اليمين إلى اليسار (RTL)',
                  badge: 'AR',
                  textDirection: TextDirection.rtl,
                  onTap: () => setState(() => _selected = 'ar'),
                ),
                const SizedBox(height: 14),
                _LanguageChoiceCard(
                  selected: _selected == 'en',
                  title: 'English',
                  subtitle:
                      'Full English interface, workouts & safety guide (LTR)',
                  badge: 'EN',
                  textDirection: TextDirection.ltr,
                  onTap: () => setState(() => _selected = 'en'),
                ),
                const SizedBox(height: 22),
                SurfaceWell(
                  color: p.paperAlt,
                  bordered: false,
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      Icon(
                        Icons.swap_horiz_rounded,
                        size: 20,
                        color: p.muted,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Change anytime in Profile. يمكنكِ تغيير اللغة لاحقاً من ملفي.',
                          style: t.bodySmall?.copyWith(color: p.muted),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),
                TactileButton(
                  label: _selected == 'ar'
                      ? 'متابعة بالعربية'
                      : 'Continue in English',
                  icon: Icons.arrow_forward_rounded,
                  onPressed: _saving ? null : _confirm,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LanguageChoiceCard extends StatelessWidget {
  const _LanguageChoiceCard({
    required this.selected,
    required this.title,
    required this.subtitle,
    required this.badge,
    required this.textDirection,
    required this.onTap,
  });

  final bool selected;
  final String title;
  final String subtitle;
  final String badge;
  final TextDirection textDirection;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final t = Theme.of(context).textTheme;

    return Directionality(
      textDirection: textDirection,
      child: Material(
        color: selected ? p.primarySoft : p.surface,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            constraints: const BoxConstraints(minHeight: 84),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: selected ? p.primary : p.rule,
                width: selected ? 2 : 1,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: selected ? p.primary : p.paperAlt,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    badge,
                    style: t.labelLarge?.copyWith(
                      color: selected ? p.onPrimary : p.ink,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: t.titleMedium?.copyWith(
                          color: p.ink,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        subtitle,
                        style: t.bodySmall?.copyWith(color: p.muted),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  selected
                      ? Icons.check_circle_rounded
                      : Icons.radio_button_unchecked_rounded,
                  color: selected ? p.primary : p.muted,
                  size: 26,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
