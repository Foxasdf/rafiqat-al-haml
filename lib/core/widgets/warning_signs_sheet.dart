import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app_providers.dart';
import '../../l10n/app_localizations.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'tactile_button.dart';

/// Compact 1-tap button placed consistently across Home, Preview, Player & Settings.
class WarningSignsButton extends ConsumerWidget {
  const WarningSignsButton({
    super.key,
    this.onBeforeOpen,
    this.onStopWorkout,
    this.compact = false,
  });

  final VoidCallback? onBeforeOpen;
  final VoidCallback? onStopWorkout;
  final bool compact;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = context.palette;
    final l10n = AppLocalizations.of(context);
    if (compact) {
      return Semantics(
        button: true,
        label: l10n.warningSignsTooltip,
        child: IconButton(
          onPressed: () {
            onBeforeOpen?.call();
            showWarningSignsSheet(context, onStopWorkout: onStopWorkout);
          },
          icon: Icon(Icons.health_and_safety_rounded, color: p.medicalAlert),
          tooltip: l10n.warningSignsShort,
          style: IconButton.styleFrom(
            backgroundColor: p.medicalAlertSoft,
            minimumSize: const Size(48, 48),
          ),
        ),
      );
    }

    return Semantics(
      button: true,
      label: l10n.warningSignsTooltip,
      child: TextButton.icon(
        onPressed: () {
          onBeforeOpen?.call();
          showWarningSignsSheet(context, onStopWorkout: onStopWorkout);
        },
        style: TextButton.styleFrom(
          backgroundColor: p.medicalAlertSoft,
          foregroundColor: p.medicalAlert,
          minimumSize: const Size(48, 48),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
        ),
        icon: const Icon(Icons.health_and_safety_rounded, size: 18),
        label: Text(
          l10n.warningSignsShort,
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: p.medicalAlert,
          ),
        ),
      ),
    );
  }
}

Future<void> showWarningSignsSheet(
  BuildContext context, {
  VoidCallback? onStopWorkout,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (ctx) => _WarningSignsSheetContent(onStopWorkout: onStopWorkout),
  );
}

class _WarningSignsSheetContent extends ConsumerWidget {
  const _WarningSignsSheetContent({this.onStopWorkout});
  final VoidCallback? onStopWorkout;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = context.palette;
    final text = Theme.of(context).textTheme;
    final isEn = ref.watch(isEnglishProvider);
    final contentAsync = ref.watch(safetyContentProvider);

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.85,
      maxChildSize: 0.94,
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
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
              child: Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: p.medicalAlertSoft,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.health_and_safety_rounded,
                      color: p.medicalAlert,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      isEn
                          ? 'Stop Exercising Immediately If'
                          : 'علامات تستدعي التوقف فوراً',
                      style: text.titleLarge?.copyWith(color: p.medicalAlert),
                    ),
                  ),
                ],
              ),
            ),
            const Divider(),
            Expanded(
              child: contentAsync.when(
                loading: () => Center(
                  child: CircularProgressIndicator(color: p.primary),
                ),
                error: (_, __) => Center(
                  child: Text(
                    isEn ? "Couldn't load guidance" : 'تعذّر تحميل الإرشادات',
                    style: text.bodyLarge,
                  ),
                ),
                data: (bundle) {
                  return ListView(
                    controller: scrollController,
                    padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
                    children: [
                      Text(bundle.warningSignsSubtitle, style: text.bodyLarge),
                      const SizedBox(height: 16),
                      for (int i = 0; i < bundle.warningSigns.length; i++) ...[
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 28,
                                height: 28,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: p.medicalAlertSoft,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  '${i + 1}',
                                  style: text.labelLarge?.copyWith(
                                    color: p.medicalAlert,
                                    fontFeatures: AppTheme.tabularFeatures,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      bundle.warningSigns[i].title,
                                      style: text.titleSmall,
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      bundle.warningSigns[i].detail,
                                      style: text.bodyMedium?.copyWith(
                                        color: p.muted,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (i < bundle.warningSigns.length - 1) const Divider(),
                      ],
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: p.medicalAlertSoft,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          bundle.emergencyNote,
                          style: text.bodyMedium?.copyWith(
                            color: p.medicalAlert,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (onStopWorkout != null) ...[
                    TactileButton(
                      label: isEn
                          ? 'Stop Workout Now'
                          : 'توقفي عن التمرين الآن',
                      isDanger: true,
                      icon: Icons.stop_circle_outlined,
                      onPressed: () {
                        Navigator.of(context).pop();
                        onStopWorkout!();
                      },
                    ),
                    const SizedBox(height: 10),
                  ],
                  TactileButton(
                    label: onStopWorkout != null
                        ? (isEn ? 'Return to Workout' : 'العودة إلى التمرين')
                        : (isEn ? 'Understood' : 'فهمتُ ذلك'),
                    isPrimary: onStopWorkout == null,
                    onPressed: () => Navigator.of(context).pop(),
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
