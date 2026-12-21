import 'dart:convert';

import 'package:flutter/services.dart';

import '../../domain/models/exercise.dart';
import '../../domain/models/pose_definition.dart';
import '../../domain/services/plan_generator.dart';

class SafetyContentBundle {
  const SafetyContentBundle({
    required this.disclaimerVersion,
    required this.disclaimerTitle,
    required this.disclaimerLead,
    required this.disclaimerPoints,
    required this.disclaimerCheckboxLabel,
    required this.gaqpTitle,
    required this.gaqpSubtitle,
    required this.gaqpQuestions,
    required this.gaqpFlaggedTitle,
    required this.gaqpFlaggedBody,
    required this.gaqpGentleButton,
    required this.gaqpDoctorClearedButton,
    required this.warningSignsTitle,
    required this.warningSignsSubtitle,
    required this.warningSigns,
    required this.emergencyNote,
    required this.talkTestTitle,
    required this.talkTestBody,
    required this.rpeTitle,
    required this.rpeBody,
    required this.trimesterRules,
    required this.specialTopics,
    required this.references,
  });

  final String disclaimerVersion;
  final String disclaimerTitle;
  final String disclaimerLead;
  final List<String> disclaimerPoints;
  final String disclaimerCheckboxLabel;
  final String gaqpTitle;
  final String gaqpSubtitle;
  final List<({String id, String text})> gaqpQuestions;
  final String gaqpFlaggedTitle;
  final String gaqpFlaggedBody;
  final String gaqpGentleButton;
  final String gaqpDoctorClearedButton;
  final String warningSignsTitle;
  final String warningSignsSubtitle;
  final List<({String id, String title, String detail})> warningSigns;
  final String emergencyNote;
  final String talkTestTitle;
  final String talkTestBody;
  final String rpeTitle;
  final String rpeBody;
  final List<({String stageTitle, String weekLabel, String focus, String exclusions})>
      trimesterRules;
  final List<({String title, String body})> specialTopics;
  final List<String> references;

  factory SafetyContentBundle.fromJson(Map<String, dynamic> json) {
    final disc = json['medicalDisclaimer'] as Map<String, dynamic>;
    final gaqp = json['gaqpScreening'] as Map<String, dynamic>;
    final flagged = gaqp['flaggedNotice'] as Map<String, dynamic>;
    final warns = json['warningSigns'] as Map<String, dynamic>;
    final intensity = json['intensityGuide'] as Map<String, dynamic>;

    return SafetyContentBundle(
      disclaimerVersion: json['disclaimerVersion'] as String,
      disclaimerTitle: disc['title'] as String,
      disclaimerLead: disc['lead'] as String,
      disclaimerPoints: List<String>.from(disc['points'] as List),
      disclaimerCheckboxLabel: disc['checkboxLabel'] as String,
      gaqpTitle: gaqp['title'] as String,
      gaqpSubtitle: gaqp['subtitle'] as String,
      gaqpQuestions: (gaqp['questions'] as List)
          .map(
            (q) => (
              id: (q as Map<String, dynamic>)['id'] as String,
              text: q['text'] as String,
            ),
          )
          .toList(),
      gaqpFlaggedTitle: flagged['title'] as String,
      gaqpFlaggedBody: flagged['body'] as String,
      gaqpGentleButton: flagged['gentleModeButton'] as String,
      gaqpDoctorClearedButton: flagged['doctorClearedButton'] as String,
      warningSignsTitle: warns['title'] as String,
      warningSignsSubtitle: warns['subtitle'] as String,
      warningSigns: (warns['signs'] as List)
          .map(
            (s) => (
              id: (s as Map<String, dynamic>)['id'] as String,
              title: s['title'] as String,
              detail: s['detail'] as String,
            ),
          )
          .toList(),
      emergencyNote: warns['emergencyNote'] as String,
      talkTestTitle: intensity['talkTestTitle'] as String,
      talkTestBody: intensity['talkTestBody'] as String,
      rpeTitle: intensity['rpeTitle'] as String,
      rpeBody: intensity['rpeBody'] as String,
      trimesterRules: (json['trimesterRules'] as List)
          .map(
            (r) => (
              stageTitle: (r as Map<String, dynamic>)['stageTitle'] as String,
              weekLabel: r['weekLabel'] as String,
              focus: r['focus'] as String,
              exclusions: r['exclusions'] as String,
            ),
          )
          .toList(),
      specialTopics: (json['specialTopics'] as List)
          .map(
            (t) => (
              title: (t as Map<String, dynamic>)['title'] as String,
              body: t['body'] as String,
            ),
          )
          .toList(),
      references: List<String>.from(json['references'] as List),
    );
  }
}

class BundledAssetsDatasource {
  const BundledAssetsDatasource();

  Future<List<Exercise>> loadExercises({String localeCode = 'ar'}) async {
    final path = localeCode == 'en'
        ? 'assets/data/exercises_en.json'
        : 'assets/data/exercises_ar.json';
    final raw = await rootBundle.loadString(path);
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((item) => Exercise.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<List<PlanBlueprint>> loadPlanBlueprints() async {
    final raw = await rootBundle.loadString('assets/data/plan_templates.json');
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    final list = decoded['blueprints'] as List<dynamic>;
    return list
        .map((item) => PlanBlueprint.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<SafetyContentBundle> loadSafetyContent({
    String localeCode = 'ar',
  }) async {
    final path = localeCode == 'en'
        ? 'assets/data/safety_content_en.json'
        : 'assets/data/safety_content_ar.json';
    final raw = await rootBundle.loadString(path);
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    return SafetyContentBundle.fromJson(decoded);
  }

  Future<Map<String, PoseDefinition>> loadPoseDefinitions() async {
    final raw = await rootBundle.loadString(
      'assets/animations/poses/poses_library.json',
    );
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    final map = <String, PoseDefinition>{};
    decoded.forEach((key, value) {
      map[key] = PoseDefinition.fromJson(value as Map<String, dynamic>);
    });
    return map;
  }
}
