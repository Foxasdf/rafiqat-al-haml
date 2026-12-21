import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app_providers.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/arabic_utils.dart';
import '../../core/widgets/surface_well.dart';
import '../../core/widgets/warning_signs_sheet.dart';
import '../../domain/models/pregnancy_enums.dart';
import '../../domain/models/user_profile.dart';
import '../../domain/services/week_calculator.dart';
import '../../l10n/app_localizations.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  Future<void> _updateProfile(WidgetRef ref, UserProfileData next) {
    return ref.read(profileRepositoryProvider).saveProfile(next);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = context.palette;
    final text = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context);
    final isEn = ref.watch(isEnglishProvider);
    final profile = ref.watch(userProfileProvider).valueOrNull;
    final age = ref.watch(currentGestationalAgeProvider);

    if (profile == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      backgroundColor: p.paper,
      appBar: AppBar(
        title: Text(isEn ? 'Profile & Settings' : 'ملفي والإعدادات'),
        actions: const [
          Padding(
            padding: EdgeInsetsDirectional.only(end: 12),
            child: WarningSignsButton(compact: true),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: [
          SurfaceWell(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  age.isPrePregnancy
                      ? (isEn ? 'Pre-Pregnancy Preparation' : 'مرحلة الاستعداد للحمل')
                      : (isEn
                            ? 'Week ${age.week} of Pregnancy'
                            : 'الأسبوع ${age.week} من الحمل'),
                  style: text.titleLarge?.copyWith(
                    fontFeatures: AppTheme.tabularFeatures,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  age.isPrePregnancy
                      ? (isEn
                            ? 'Switch to pregnancy mode anytime to activate weekly safety rules.'
                            : 'يمكنكِ التبديل لحالة الحمل فور حدوثه لتفعيل قواعد الأمان الأسبوعية.')
                      : profile.estimatedDueDate != null
                          ? (isEn
                                ? 'Estimated due date: ${ArabicUtils.formatWesternDate(profile.estimatedDueDate!, isEn: true)}'
                                : 'تاريخ الولادة المتوقع: ${ArabicUtils.formatWesternDate(profile.estimatedDueDate!)}')
                          : age.stage.label(isEn),
                  style: text.bodySmall,
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Divider(),
                ),
                Row(
                  children: [
                    Expanded(
                      child: ChoiceChip(
                        label: Center(
                          child: Text(isEn ? 'Pre-Pregnancy' : 'قبل الحمل'),
                        ),
                        selected: !profile.isPregnant,
                        onSelected: (_) => _updateProfile(
                          ref,
                          profile.copyWith(
                            isPregnant: false,
                            clearDueDate: true,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ChoiceChip(
                        label: Center(
                          child: Text(isEn ? 'Pregnant' : 'حامل حالياً'),
                        ),
                        selected: profile.isPregnant,
                        onSelected: (_) => _updateProfile(
                          ref,
                          profile.copyWith(
                            isPregnant: true,
                            estimatedDueDate: profile.estimatedDueDate ??
                                WeekCalculator.dueDateFromWeekAndDay(
                                  week: 12,
                                  dayInWeek: 0,
                                ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                if (profile.isPregnant) ...[
                  const SizedBox(height: 8),
                  TextButton.icon(
                    onPressed: () async {
                      final now = DateTime.now();
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: profile.estimatedDueDate ??
                            now.add(const Duration(days: 140)),
                        firstDate: now.subtract(const Duration(days: 14)),
                        lastDate: now.add(const Duration(days: 285)),
                        locale: Locale(isEn ? 'en' : 'ar'),
                      );
                      if (picked != null) {
                        await _updateProfile(
                          ref,
                          profile.copyWith(estimatedDueDate: picked),
                        );
                      }
                    },
                    icon: const Icon(Icons.edit_calendar_rounded, size: 18),
                    label: Text(
                      isEn ? 'Update Due Date' : 'تحديث تاريخ الولادة المتوقع',
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text(l10n.languageSettingTitle, style: text.titleMedium),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: ChoiceChip(
                  label: Center(child: Text(l10n.languageArabic)),
                  selected: !isEn,
                  onSelected: (_) async {
                    await _updateProfile(
                      ref,
                      profile.copyWith(languageCode: 'ar'),
                    );
                    if (profile.remindersEnabled) {
                      await ref
                          .read(reminderServiceProvider)
                          .scheduleDailyReminders(
                            hour: profile.reminderHour,
                            minute: profile.reminderMinute,
                            enabled: true,
                            isEn: false,
                          );
                    }
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(l10n.languageUpdated)),
                      );
                    }
                  },
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ChoiceChip(
                  label: Center(child: Text(l10n.languageEnglish)),
                  selected: isEn,
                  onSelected: (_) async {
                    await _updateProfile(
                      ref,
                      profile.copyWith(languageCode: 'en'),
                    );
                    if (profile.remindersEnabled) {
                      await ref
                          .read(reminderServiceProvider)
                          .scheduleDailyReminders(
                            hour: profile.reminderHour,
                            minute: profile.reminderMinute,
                            enabled: true,
                            isEn: true,
                          );
                    }
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(l10n.languageUpdated)),
                      );
                    }
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            isEn ? 'Discomfort & Pain Areas' : 'مناطق الألم والانزعاج',
            style: text.titleMedium,
          ),
          const SizedBox(height: 6),
          Text(
            isEn
                ? 'Selecting hips or pelvic floor automatically excludes asymmetrical moves.'
                : 'اختيار الوركين أو قاع الحوض يستبعد تلقائياً التمارين غير المتماثلة.',
            style: text.bodySmall,
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final area in PainArea.values)
                FilterChip(
                  label: Text(area.label(isEn)),
                  selected: profile.painAreas.contains(area),
                  onSelected: (sel) {
                    final next = Set<PainArea>.from(profile.painAreas);
                    sel ? next.add(area) : next.remove(area);
                    _updateProfile(ref, profile.copyWith(painAreas: next));
                  },
                ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            isEn ? 'Home Equipment Available' : 'الأدوات المنزلية المتوفرة',
            style: text.titleMedium,
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final eq in EquipmentItem.values)
                FilterChip(
                  label: Text(eq.label(isEn)),
                  selected: profile.equipment.contains(eq),
                  onSelected: (sel) {
                    final next = Set<EquipmentItem>.from(profile.equipment);
                    sel ? next.add(eq) : next.remove(eq);
                    _updateProfile(ref, profile.copyWith(equipment: next));
                  },
                ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            isEn
                ? 'Experience & Reminders (Offline)'
                : 'التجربة والتنبيهات (دون إنترنت)',
            style: text.titleMedium,
          ),
          const SizedBox(height: 8),
          SurfaceWell(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                SwitchListTile(
                  title: Text(
                    isEn ? 'Audio cues during workouts' : 'التنبيهات الصوتية أثناء التمرين',
                  ),
                  value: profile.audioEnabled,
                  onChanged: (v) =>
                      _updateProfile(ref, profile.copyWith(audioEnabled: v)),
                ),
                const Divider(),
                SwitchListTile(
                  title: Text(
                    isEn
                        ? 'Gentle haptics for reps & Kegels'
                        : 'الاهتزاز اللطيف للعدّات وتمارين كيجل',
                  ),
                  value: profile.hapticsEnabled,
                  onChanged: (v) =>
                      _updateProfile(ref, profile.copyWith(hapticsEnabled: v)),
                ),
                const Divider(),
                SwitchListTile(
                  title: Text(
                    isEn
                        ? 'Daily local reminder (offline)'
                        : 'تذكير يومي محلي (دون إنترنت)',
                  ),
                  subtitle: Text(
                    profile.remindersEnabled
                        ? (isEn
                              ? 'At ${ArabicUtils.formatTimeOfDay(profile.reminderHour, profile.reminderMinute, isEn: true)}'
                              : 'الساعة ${ArabicUtils.formatTimeOfDay(profile.reminderHour, profile.reminderMinute)}')
                        : (isEn ? 'Currently off' : 'متوقف حالياً'),
                    style: text.bodySmall,
                  ),
                  value: profile.remindersEnabled,
                  onChanged: (v) async {
                    final reminder = ref.read(reminderServiceProvider);
                    if (v) {
                      await reminder.requestPermissionIfNeeded();
                    }
                    await reminder.scheduleDailyReminders(
                      hour: profile.reminderHour,
                      minute: profile.reminderMinute,
                      enabled: v,
                      isEn: isEn,
                    );
                    await _updateProfile(
                      ref,
                      profile.copyWith(remindersEnabled: v),
                    );
                  },
                ),
                if (profile.remindersEnabled) ...[
                  const Divider(),
                  ListTile(
                    leading: const Icon(Icons.access_time_rounded),
                    title: Text(
                      isEn ? 'Change reminder time' : 'تغيير وقت التذكير اليومي',
                    ),
                    trailing: Text(
                      ArabicUtils.formatTimeOfDay(
                        profile.reminderHour,
                        profile.reminderMinute,
                        isEn: isEn,
                      ),
                      style: text.labelLarge?.copyWith(color: p.primary),
                    ),
                    onTap: () async {
                      final picked = await showTimePicker(
                        context: context,
                        initialTime: TimeOfDay(
                          hour: profile.reminderHour,
                          minute: profile.reminderMinute,
                        ),
                      );
                      if (picked != null) {
                        await ref
                            .read(reminderServiceProvider)
                            .scheduleDailyReminders(
                              hour: picked.hour,
                              minute: picked.minute,
                              enabled: true,
                              isEn: isEn,
                            );
                        await _updateProfile(
                          ref,
                          profile.copyWith(
                            reminderHour: picked.hour,
                            reminderMinute: picked.minute,
                          ),
                        );
                      }
                    },
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text(isEn ? 'Appearance' : 'المظهر', style: text.titleMedium),
          const SizedBox(height: 8),
          Row(
            children: [
              for (final m in [
                ('light', isEn ? 'Light' : 'فاتح'),
                ('dark', isEn ? 'Dark' : 'داكن'),
                ('system', isEn ? 'System' : 'تلقائي'),
              ]) ...[
                Expanded(
                  child: ChoiceChip(
                    label: Center(child: Text(m.$2)),
                    selected: profile.themeMode == m.$1,
                    onSelected: (_) =>
                        _updateProfile(ref, profile.copyWith(themeMode: m.$1)),
                  ),
                ),
                if (m.$1 != 'system') const SizedBox(width: 8),
              ],
            ],
          ),
          const SizedBox(height: 20),
          // Support & About indie developer card
          SurfaceWell(
            color: p.claySoft,
            bordered: false,
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.volunteer_activism_outlined, color: p.clay),
                  title: Text(l10n.supportTitle),
                  subtitle: Text(l10n.supportSubtitle, style: text.bodySmall),
                  trailing: Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 15,
                    color: p.clay,
                  ),
                  onTap: () => context.push('/support'),
                ),
                const Divider(),
                ListTile(
                  leading: Icon(Icons.person_outline_rounded, color: p.primaryDeep),
                  title: Text(l10n.aboutTitle),
                  subtitle: Text(l10n.aboutSubtitle, style: text.bodySmall),
                  trailing: Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 15,
                    color: p.primaryDeep,
                  ),
                  onTap: () => context.push('/about'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SurfaceWell(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.menu_book_outlined, color: p.primary),
                  title: Text(
                    isEn
                        ? 'Safety Guide & Clinical Notes'
                        : 'دليل السلامة والإرشادات الطبية',
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 15),
                  onTap: () => context.push('/safety-guide'),
                ),
                const Divider(),
                ListTile(
                  leading: Icon(
                    Icons.health_and_safety_rounded,
                    color: p.medicalAlert,
                  ),
                  title: Text(
                    isEn
                        ? 'Warning Signs — Stop Immediately'
                        : 'علامات تستدعي التوقف فوراً',
                    style: TextStyle(color: p.medicalAlert),
                  ),
                  trailing: Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 15,
                    color: p.medicalAlert,
                  ),
                  onTap: () => showWarningSignsSheet(context),
                ),
                if (profile.gaqpFlagged) ...[
                  const Divider(),
                  SwitchListTile(
                    title: Text(
                      isEn
                          ? 'Doctor clearance confirmed'
                          : 'تأكيد موافقة الطبيب على التمارين',
                    ),
                    subtitle: Text(
                      isEn
                          ? 'Enables stage-appropriate safe workouts instead of breathing-only mode.'
                          : 'عند التفعيل يتوقف وضع التنفس فقط وتفتح التمارين الآمنة لأسبوعكِ.',
                    ),
                    value: profile.doctorClearedConfirmed,
                    onChanged: (v) => _updateProfile(
                      ref,
                      profile.copyWith(doctorClearedConfirmed: v),
                    ),
                  ),
                ],
                const Divider(),
                ListTile(
                  leading: Icon(Icons.delete_outline_rounded, color: p.muted),
                  title: Text(
                    isEn ? 'Reset local data' : 'إعادة ضبط البيانات المحلية',
                  ),
                  onTap: () async {
                    final confirm = await showDialog<bool>(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        title: Text(
                          isEn ? 'Reset app data?' : 'إعادة ضبط التطبيق؟',
                        ),
                        content: Text(
                          isEn
                              ? 'Your local profile and workout history on this device will be permanently removed.'
                              : 'سيتم حذف بيانات ملفكِ وسجل التمارين المحفوظة على هذا الجهاز نهائياً.',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.of(ctx).pop(false),
                            child: Text(l10n.cancel),
                          ),
                          TextButton(
                            onPressed: () => Navigator.of(ctx).pop(true),
                            child: Text(
                              isEn ? 'Delete & Restart' : 'حذف وإعادة البدء',
                              style: TextStyle(color: p.medicalAlert),
                            ),
                          ),
                        ],
                      ),
                    );
                    if (confirm == true) {
                      await ref.read(reminderServiceProvider).cancelAll();
                      await ref.read(profileRepositoryProvider).resetAllData();
                      if (context.mounted) context.go('/language');
                    }
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Center(
            child: Column(
              children: [
                Text(
                  '${l10n.appTitle} — 1.0.0',
                  style: text.bodySmall,
                ),
                Text(l10n.offlineBadge, style: text.bodySmall),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
