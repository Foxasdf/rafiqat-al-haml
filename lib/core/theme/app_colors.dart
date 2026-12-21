import 'package:flutter/material.dart';

/// Token-only palette for «رفيقة الحمل», derived from Hallmark Dose/Garden
/// principles: warm sunlit linen paper, green-black ink, living botanical green,
/// soft clay accent, and strictly scoped medical crimson.
@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.paper,
    required this.paperAlt,
    required this.surface,
    required this.ink,
    required this.inkSecondary,
    required this.muted,
    required this.rule,
    required this.primary,
    required this.primaryDeep,
    required this.primarySoft,
    required this.onPrimary,
    required this.clay,
    required this.claySoft,
    required this.caution,
    required this.cautionSoft,
    required this.medicalAlert,
    required this.medicalAlertSoft,
    required this.glint,
  });

  final Color paper;
  final Color paperAlt;
  final Color surface;
  final Color ink;
  final Color inkSecondary;
  final Color muted;
  final Color rule;
  final Color primary;
  final Color primaryDeep;
  final Color primarySoft;
  final Color onPrimary;
  final Color clay;
  final Color claySoft;
  final Color caution;
  final Color cautionSoft;
  final Color medicalAlert;
  final Color medicalAlertSoft;
  final Color glint;

  static const AppPalette light = AppPalette(
    paper: Color(0xFFF9F6EE),
    paperAlt: Color(0xFFF1ECE1),
    surface: Color(0xFFFFFDF9),
    ink: Color(0xFF182921),
    inkSecondary: Color(0xFF31463B),
    muted: Color(0xFF52655A),
    rule: Color(0xFFDED7C7),
    primary: Color(0xFF2E7257),
    primaryDeep: Color(0xFF20543F),
    primarySoft: Color(0xFFDCECE3),
    onPrimary: Color(0xFFFAFCF9),
    clay: Color(0xFFC26C52),
    claySoft: Color(0xFFF6E7E1),
    caution: Color(0xFF915D12),
    cautionSoft: Color(0xFFFAF0DC),
    medicalAlert: Color(0xFFB43C3C),
    medicalAlertSoft: Color(0xFFFAE8E8),
    glint: Color(0xFFFFFFFF),
  );

  static const AppPalette dark = AppPalette(
    paper: Color(0xFF111A16),
    paperAlt: Color(0xFF18241E),
    surface: Color(0xFF1E2D26),
    ink: Color(0xFFF1EFE7),
    inkSecondary: Color(0xFFC8D2CA),
    muted: Color(0xFF95A69B),
    rule: Color(0xFF2B3D34),
    primary: Color(0xFF5EB390),
    primaryDeep: Color(0xFF428A6C),
    primarySoft: Color(0xFF213A2F),
    onPrimary: Color(0xFF0E1B15),
    clay: Color(0xFFE09279),
    claySoft: Color(0xFF392721),
    caution: Color(0xFFE4B05A),
    cautionSoft: Color(0xFF332917),
    medicalAlert: Color(0xFFE87777),
    medicalAlertSoft: Color(0xFF3A1F1F),
    glint: Color(0x28FFFFFF),
  );

  @override
  AppPalette copyWith({
    Color? paper,
    Color? paperAlt,
    Color? surface,
    Color? ink,
    Color? inkSecondary,
    Color? muted,
    Color? rule,
    Color? primary,
    Color? primaryDeep,
    Color? primarySoft,
    Color? onPrimary,
    Color? clay,
    Color? claySoft,
    Color? caution,
    Color? cautionSoft,
    Color? medicalAlert,
    Color? medicalAlertSoft,
    Color? glint,
  }) {
    return AppPalette(
      paper: paper ?? this.paper,
      paperAlt: paperAlt ?? this.paperAlt,
      surface: surface ?? this.surface,
      ink: ink ?? this.ink,
      inkSecondary: inkSecondary ?? this.inkSecondary,
      muted: muted ?? this.muted,
      rule: rule ?? this.rule,
      primary: primary ?? this.primary,
      primaryDeep: primaryDeep ?? this.primaryDeep,
      primarySoft: primarySoft ?? this.primarySoft,
      onPrimary: onPrimary ?? this.onPrimary,
      clay: clay ?? this.clay,
      claySoft: claySoft ?? this.claySoft,
      caution: caution ?? this.caution,
      cautionSoft: cautionSoft ?? this.cautionSoft,
      medicalAlert: medicalAlert ?? this.medicalAlert,
      medicalAlertSoft: medicalAlertSoft ?? this.medicalAlertSoft,
      glint: glint ?? this.glint,
    );
  }

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) return this;
    return AppPalette(
      paper: Color.lerp(paper, other.paper, t)!,
      paperAlt: Color.lerp(paperAlt, other.paperAlt, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      ink: Color.lerp(ink, other.ink, t)!,
      inkSecondary: Color.lerp(inkSecondary, other.inkSecondary, t)!,
      muted: Color.lerp(muted, other.muted, t)!,
      rule: Color.lerp(rule, other.rule, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      primaryDeep: Color.lerp(primaryDeep, other.primaryDeep, t)!,
      primarySoft: Color.lerp(primarySoft, other.primarySoft, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      clay: Color.lerp(clay, other.clay, t)!,
      claySoft: Color.lerp(claySoft, other.claySoft, t)!,
      caution: Color.lerp(caution, other.caution, t)!,
      cautionSoft: Color.lerp(cautionSoft, other.cautionSoft, t)!,
      medicalAlert: Color.lerp(medicalAlert, other.medicalAlert, t)!,
      medicalAlertSoft: Color.lerp(medicalAlertSoft, other.medicalAlertSoft, t)!,
      glint: Color.lerp(glint, other.glint, t)!,
    );
  }
}

extension AppPaletteContext on BuildContext {
  AppPalette get palette =>
      Theme.of(this).extension<AppPalette>() ?? AppPalette.light;
}
