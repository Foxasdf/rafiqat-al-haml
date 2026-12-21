import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/services/external_links.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/surface_well.dart';
import '../../core/widgets/tactile_button.dart';
import '../../l10n/app_localizations.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final t = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: p.paper,
      appBar: AppBar(title: Text(l10n.aboutTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          SurfaceWell(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: p.primarySoft,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    l10n.aboutStudioBadge,
                    style: t.labelSmall?.copyWith(
                      color: p.primaryDeep,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  l10n.aboutHeading,
                  style: t.headlineSmall?.copyWith(
                    color: p.ink,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  l10n.aboutBio,
                  style: t.bodyMedium?.copyWith(color: p.muted, height: 1.55),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          SurfaceWell(
            color: p.claySoft,
            bordered: false,
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: p.clay,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.fitness_center_rounded,
                        color: Colors.white,
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.aboutPushMoreTitle,
                            style: t.titleMedium?.copyWith(
                              color: p.ink,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            l10n.aboutPushMoreTagline,
                            style: t.bodySmall?.copyWith(color: p.muted),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  l10n.aboutPushMoreBody,
                  style: t.bodyMedium?.copyWith(color: p.ink, height: 1.55),
                ),
                const SizedBox(height: 14),
                OutlinedButton.icon(
                  onPressed: () => ExternalLinks.openUrl(
                    context,
                    ExternalLinks.pushMoreWebsiteUrl,
                    copiedMessage: l10n.supportLinkCopied,
                    failedMessage: l10n.supportOpenFailed,
                  ),
                  icon: const Icon(Icons.open_in_new_rounded, size: 18),
                  label: Text(l10n.aboutPushMoreWebsite),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          TactileButton(
            label: l10n.supportTitle,
            icon: Icons.volunteer_activism_outlined,
            onPressed: () => context.push('/support'),
          ),
          const SizedBox(height: 14),
          SurfaceWell(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.code_rounded, color: p.primary),
                  title: Text(l10n.aboutGithubProfile),
                  trailing: const Icon(Icons.open_in_new_rounded, size: 18),
                  onTap: () => ExternalLinks.openUrl(
                    context,
                    ExternalLinks.githubProfileUrl,
                    copiedMessage: l10n.supportLinkCopied,
                    failedMessage: l10n.supportOpenFailed,
                  ),
                ),
                const Divider(),
                ListTile(
                  leading: Icon(Icons.mail_outline_rounded, color: p.primary),
                  title: Text(l10n.aboutEmailContact),
                  subtitle: const Text(ExternalLinks.developerEmail),
                  trailing: const Icon(Icons.open_in_new_rounded, size: 18),
                  onTap: () => ExternalLinks.openUrl(
                    context,
                    ExternalLinks.developerMailto,
                    copiedMessage: l10n.supportLinkCopied,
                    failedMessage: l10n.supportOpenFailed,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          SurfaceWell(
            color: p.paperAlt,
            bordered: false,
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.shield_outlined, color: p.primaryDeep, size: 22),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.aboutPrivacyTitle,
                        style: t.titleSmall?.copyWith(
                          color: p.primaryDeep,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        l10n.aboutPrivacyBody,
                        style: t.bodySmall?.copyWith(
                          color: p.muted,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          SurfaceWell(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.info_outline_rounded, color: p.muted),
                  title: Text(l10n.aboutVersionLabel),
                  trailing: Text(
                    '1.0.0',
                    style: t.labelLarge?.copyWith(color: p.muted),
                  ),
                ),
                const Divider(),
                ListTile(
                  leading: Icon(Icons.description_outlined, color: p.muted),
                  title: Text(l10n.aboutLicensesBtn),
                  trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 15),
                  onTap: () => showLicensePage(
                    context: context,
                    applicationName: l10n.appTitle,
                    applicationVersion: '1.0.0',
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
