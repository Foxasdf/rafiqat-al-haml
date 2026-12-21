import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app_providers.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/tactile_button.dart';
import '../../l10n/app_localizations.dart';

/// Shows a calm, respectful, zero-pressure donation reminder bottom sheet.
Future<void> showDonationReminderSheet(
  BuildContext context,
  WidgetRef ref,
) async {
  final l10n = AppLocalizations.of(context);
  final p = context.palette;
  final t = Theme.of(context).textTheme;

  final action = await showModalBottomSheet<String>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    backgroundColor: p.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (sheetCtx) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(22, 8, 22, 22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: p.claySoft,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Icon(
                    Icons.volunteer_activism_rounded,
                    color: p.clay,
                    size: 28,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                l10n.supportReminderTitle,
                textAlign: TextAlign.center,
                style: t.titleLarge?.copyWith(
                  color: p.ink,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                l10n.supportReminderBody,
                textAlign: TextAlign.center,
                style: t.bodyMedium?.copyWith(color: p.muted, height: 1.55),
              ),
              const SizedBox(height: 22),
              TactileButton(
                label: l10n.supportReminderPrimary,
                icon: Icons.favorite_outline_rounded,
                onPressed: () => Navigator.of(sheetCtx).pop('support'),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(sheetCtx).pop('later'),
                      child: Text(l10n.supportReminderLater),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextButton(
                      onPressed: () => Navigator.of(sheetCtx).pop('never'),
                      child: Text(
                        l10n.supportReminderNever,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );

  final repo = ref.read(profileRepositoryProvider);
  if (action == 'never') {
    await repo.recordDonationPromptDismissed(optOut: true);
  } else {
    await repo.recordDonationPromptDismissed(optOut: false);
    if (action == 'support' && context.mounted) {
      context.push('/support');
    }
  }
}
