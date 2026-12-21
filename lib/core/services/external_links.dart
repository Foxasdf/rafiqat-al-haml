import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

class DonationOption {
  const DonationOption({
    required this.id,
    required this.title,
    required this.url,
    required this.icon,
    required this.accentColor,
  });

  final String id;
  final String title;
  final String url;
  final IconData icon;
  final Color accentColor;
}

class ExternalLinks {
  const ExternalLinks._();

  static const String liberapayUrl = 'https://en.liberapay.com/VioletFox/';
  static const String patreonUrl = 'https://www.patreon.com/c/pushmore';
  static const String buyMeACoffeeUrl = 'https://buymeacoffee.com/pushmore';
  static const String kofiUrl = 'https://ko-fi.com/pushmore';

  static const String pushMoreWebsiteUrl = 'https://pushmore-app.netlify.app';
  static const String githubProfileUrl = 'https://github.com/Foxasdf';
  static const String developerEmail = 'violetfoxasdf@gmail.com';
  static const String developerMailto = 'mailto:violetfoxasdf@gmail.com';

  static const List<DonationOption> donations = [
    DonationOption(
      id: 'liberapay',
      title: 'Liberapay',
      url: liberapayUrl,
      icon: Icons.favorite_outline_rounded,
      accentColor: Color(0xFFB3861B),
    ),
    DonationOption(
      id: 'patreon',
      title: 'Patreon',
      url: patreonUrl,
      icon: Icons.workspace_premium_outlined,
      accentColor: Color(0xFFC25B47),
    ),
    DonationOption(
      id: 'buymeacoffee',
      title: 'Buy Me a Coffee',
      url: buyMeACoffeeUrl,
      icon: Icons.local_cafe_outlined,
      accentColor: Color(0xFF9E6B24),
    ),
    DonationOption(
      id: 'kofi',
      title: 'Ko-fi',
      url: kofiUrl,
      icon: Icons.volunteer_activism_outlined,
      accentColor: Color(0xFF2E7257),
    ),
  ];

  static Future<void> openUrl(
    BuildContext context,
    String url, {
    required String copiedMessage,
    required String failedMessage,
  }) async {
    final uri = Uri.parse(url);
    bool launched = false;
    try {
      launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      launched = false;
    }
    if (!launched) {
      await Clipboard.setData(ClipboardData(text: url));
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(failedMessage)),
        );
      }
    }
  }

  static Future<void> copyUrl(
    BuildContext context,
    String url, {
    required String copiedMessage,
  }) async {
    await Clipboard.setData(ClipboardData(text: url));
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(copiedMessage)),
      );
    }
  }
}
