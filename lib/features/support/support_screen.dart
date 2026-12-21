import 'package:flutter/material.dart';

import '../../core/services/external_links.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/surface_well.dart';
import '../../l10n/app_localizations.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  String _descriptionFor(String id, AppLocalizations l10n) => switch (id) {
    'liberapay' => l10n.supportLiberapayDesc,
    'patreon' => l10n.supportPatreonDesc,
    'buymeacoffee' => l10n.supportBuyMeACoffeeDesc,
    _ => l10n.supportKofiDesc,
  };

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final t = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: p.paper,
      appBar: AppBar(title: Text(l10n.supportTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          SurfaceWell(
            color: p.primarySoft,
            bordered: false,
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: p.primary,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        Icons.volunteer_activism_rounded,
                        color: p.onPrimary,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        l10n.supportHeroHeading,
                        style: t.titleMedium?.copyWith(
                          color: p.primaryDeep,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  l10n.supportHeroBody,
                  style: t.bodyMedium?.copyWith(color: p.ink, height: 1.55),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          ...ExternalLinks.donations.map(
            (opt) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Material(
                color: p.surface,
                borderRadius: BorderRadius.circular(18),
                child: InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: () => ExternalLinks.openUrl(
                    context,
                    opt.url,
                    copiedMessage: l10n.supportLinkCopied,
                    failedMessage: l10n.supportOpenFailed,
                  ),
                  child: Container(
                    constraints: const BoxConstraints(minHeight: 74),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: p.rule),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 46,
                          height: 46,
                          decoration: BoxDecoration(
                            color: opt.accentColor.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Icon(
                            opt.icon,
                            color: opt.accentColor,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                opt.title,
                                style: t.titleSmall?.copyWith(
                                  color: p.ink,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                _descriptionFor(opt.id, l10n),
                                style: t.bodySmall?.copyWith(color: p.muted),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          tooltip: l10n.supportCopyTooltip,
                          icon: Icon(
                            Icons.copy_rounded,
                            size: 20,
                            color: p.muted,
                          ),
                          onPressed: () => ExternalLinks.copyUrl(
                            context,
                            opt.url,
                            copiedMessage: l10n.supportLinkCopied,
                          ),
                        ),
                        Icon(
                          Icons.open_in_new_rounded,
                          size: 18,
                          color: p.muted,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          SurfaceWell(
            color: p.paperAlt,
            bordered: false,
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Icon(Icons.spa_outlined, color: p.primary, size: 20),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    l10n.supportNoPressureNote,
                    style: t.bodySmall?.copyWith(color: p.muted, height: 1.45),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
