import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app_providers.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/surface_well.dart';
import '../../core/widgets/warning_signs_sheet.dart';
import '../../l10n/app_localizations.dart';

class SafetyGuideScreen extends ConsumerWidget {
  const SafetyGuideScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = context.palette;
    final text = Theme.of(context).textTheme;
    final isEn = ref.watch(isEnglishProvider);
    final l10n = AppLocalizations.of(context);
    final contentAsync = ref.watch(safetyContentProvider);

    return Scaffold(
      backgroundColor: p.paper,
      appBar: AppBar(
        title: Text(
          isEn ? 'Safety Guide & Clinical Notes' : 'دليل السلامة والإرشادات الطبية',
        ),
      ),
      body: contentAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, __) => Center(
          child: Text(isEn ? "Couldn't load guide" : 'تعذّر تحميل الدليل'),
        ),
        data: (bundle) {
          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 32),
            children: [
              SurfaceWell(
                color: p.medicalAlertSoft,
                bordered: false,
                onTap: () => showWarningSignsSheet(context),
                child: Row(
                  children: [
                    Icon(
                      Icons.health_and_safety_rounded,
                      color: p.medicalAlert,
                      size: 32,
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            bundle.warningSignsTitle,
                            style: text.titleSmall?.copyWith(
                              color: p.medicalAlert,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            isEn
                                ? 'Tap to view all 9 warning signs.'
                                : 'اضغطي لعرض القائمة الكاملة للعلامات التسع.',
                            style: text.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 16,
                      color: p.medicalAlert,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Text(bundle.talkTestTitle, style: text.titleMedium),
              const SizedBox(height: 8),
              SurfaceWell(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(bundle.talkTestBody, style: text.bodyLarge),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 12),
                      child: Divider(),
                    ),
                    Text(bundle.rpeTitle, style: text.titleSmall),
                    const SizedBox(height: 4),
                    Text(bundle.rpeBody, style: text.bodyMedium),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              Text(
                isEn ? 'Safety Rules by Stage' : 'قواعد السلامة حسب كل مرحلة',
                style: text.titleMedium,
              ),
              const SizedBox(height: 10),
              SurfaceWell(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    for (int i = 0; i < bundle.trimesterRules.length; i++) ...[
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Wrap(
                              alignment: WrapAlignment.spaceBetween,
                              spacing: 8,
                              runSpacing: 4,
                              children: [
                                Text(
                                  bundle.trimesterRules[i].stageTitle,
                                  style: text.titleSmall,
                                ),
                                Text(
                                  bundle.trimesterRules[i].weekLabel,
                                  style: text.labelMedium?.copyWith(
                                    color: p.primaryDeep,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              bundle.trimesterRules[i].focus,
                              style: text.bodyMedium,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              bundle.trimesterRules[i].exclusions,
                              style: text.bodySmall?.copyWith(color: p.caution),
                            ),
                          ],
                        ),
                      ),
                      if (i < bundle.trimesterRules.length - 1) const Divider(),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 22),
              Text(
                isEn ? 'Key Wellness Topics' : 'موضوعات مهمة لصحتكِ',
                style: text.titleMedium,
              ),
              const SizedBox(height: 10),
              for (final topic in bundle.specialTopics) ...[
                SurfaceWell(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(topic.title, style: text.titleSmall),
                      const SizedBox(height: 6),
                      Text(topic.body, style: text.bodyMedium),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
              ],
              const SizedBox(height: 14),
              Text(
                isEn ? 'Clinical References' : 'المراجع الطبية',
                style: text.titleMedium,
              ),
              const SizedBox(height: 8),
              SurfaceWell(
                color: p.paperAlt,
                bordered: false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final refText in bundle.references) ...[
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Text(
                          refText,
                          textDirection: TextDirection.ltr,
                          style: text.bodySmall,
                        ),
                      ),
                    ],
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 10),
                      child: Divider(),
                    ),
                    TextButton.icon(
                      onPressed: () => showLicensePage(
                        context: context,
                        applicationName: l10n.appTitle,
                        applicationVersion: '1.0.0',
                      ),
                      icon: const Icon(Icons.article_outlined, size: 18),
                      label: Text(l10n.aboutLicensesBtn),
                    ),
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
