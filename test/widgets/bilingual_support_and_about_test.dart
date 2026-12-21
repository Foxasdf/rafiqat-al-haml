import 'dart:convert';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rafiqat_al_haml/app_providers.dart';
import 'package:rafiqat_al_haml/core/services/external_links.dart';
import 'package:rafiqat_al_haml/core/theme/app_colors.dart';
import 'package:rafiqat_al_haml/core/theme/app_theme.dart';
import 'package:rafiqat_al_haml/core/utils/arabic_utils.dart';
import 'package:rafiqat_al_haml/data/datasources/bundled_assets_datasource.dart';
import 'package:rafiqat_al_haml/data/db/app_database.dart';
import 'package:rafiqat_al_haml/data/repositories/profile_repository.dart';
import 'package:rafiqat_al_haml/domain/models/exercise.dart';
import 'package:rafiqat_al_haml/domain/models/pose_definition.dart';
import 'package:rafiqat_al_haml/domain/models/pregnancy_enums.dart';
import 'package:rafiqat_al_haml/domain/models/user_profile.dart';
import 'package:rafiqat_al_haml/domain/services/donation_reminder_service.dart';
import 'package:rafiqat_al_haml/domain/services/plan_generator.dart';
import 'package:rafiqat_al_haml/domain/services/week_calculator.dart';
import 'package:rafiqat_al_haml/features/about/about_screen.dart';
import 'package:rafiqat_al_haml/features/home/home_screen.dart';
import 'package:rafiqat_al_haml/features/onboarding/language_picker_screen.dart';
import 'package:rafiqat_al_haml/features/support/support_screen.dart';
import 'package:rafiqat_al_haml/l10n/app_localizations.dart';

Widget _wrapEn(
  Widget child, {
  double textScale = 1.0,
  List<Override> overrides = const [],
}) {
  return ProviderScope(
    overrides: overrides,
    child: MaterialApp(
      locale: const Locale('en'),
      supportedLocales: const [Locale('ar'), Locale('en')],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: AppTheme.build(AppPalette.light, Brightness.light),
      home: MediaQuery(
        data: MediaQueryData(
          size: const Size(360, 780),
          textScaler: TextScaler.linear(textScale),
        ),
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: child,
        ),
      ),
    ),
  );
}

void main() {
  late SafetyContentBundle safetyEn;
  late List<Exercise> exercisesEn;
  late List<PlanBlueprint> blueprints;
  late Map<String, PoseDefinition> poses;

  setUpAll(() {
    safetyEn = SafetyContentBundle.fromJson(
      jsonDecode(
        File('assets/data/safety_content_en.json').readAsStringSync(encoding: utf8),
      ) as Map<String, dynamic>,
    );
    exercisesEn = (jsonDecode(
      File('assets/data/exercises_en.json').readAsStringSync(encoding: utf8),
    ) as List<dynamic>)
        .map((e) => Exercise.fromJson(e as Map<String, dynamic>))
        .toList();
    blueprints = ((jsonDecode(
      File('assets/data/plan_templates.json').readAsStringSync(encoding: utf8),
    ) as Map<String, dynamic>)['blueprints'] as List<dynamic>)
        .map((e) => PlanBlueprint.fromJson(e as Map<String, dynamic>))
        .toList();
    poses = {};
    (jsonDecode(
      File('assets/animations/poses/poses_library.json').readAsStringSync(encoding: utf8),
    ) as Map<String, dynamic>)
        .forEach((k, v) => poses[k] = PoseDefinition.fromJson(v as Map<String, dynamic>));
  });

  test('exercises_en.json matches exercises_ar.json IDs and safety metadata', () {
    final arRaw = jsonDecode(
      File('assets/data/exercises_ar.json').readAsStringSync(encoding: utf8),
    ) as List<dynamic>;
    final enRaw = jsonDecode(
      File('assets/data/exercises_en.json').readAsStringSync(encoding: utf8),
    ) as List<dynamic>;
    expect(enRaw.length, arRaw.length);
    expect(enRaw.length, 75);
    for (int i = 0; i < arRaw.length; i++) {
      final a = arRaw[i] as Map<String, dynamic>;
      final e = enRaw[i] as Map<String, dynamic>;
      expect(e['id'], a['id']);
      expect(e['category'], a['category']);
      expect(e['safetyFlags'], a['safetyFlags']);
      expect(e['minWeek'], a['minWeek']);
      expect(e['maxWeek'], a['maxWeek']);
      expect(e['poseId'], a['poseId']);
      expect((e['nameAr'] as String).isNotEmpty, isTrue);
    }
    expect(safetyEn.gaqpQuestions.length, 6);
    expect(safetyEn.warningSigns.length, 9);
  });

  test('ArabicUtils formats English dates and times cleanly', () {
    expect(
      ArabicUtils.formatWesternDate(DateTime(2026, 12, 21), isEn: true),
      '21 Dec 2026',
    );
    expect(ArabicUtils.formatTimeOfDay(9, 5, isEn: true), '9:05 AM');
    expect(ArabicUtils.formatTimeOfDay(19, 30, isEn: true), '7:30 PM');
  });

  test('ExternalLinks contains exact four requested donation URLs', () {
    final urls = ExternalLinks.donations.map((d) => d.url).toList();
    expect(urls, [
      'https://en.liberapay.com/VioletFox/',
      'https://www.patreon.com/c/pushmore',
      'https://buymeacoffee.com/pushmore',
      'https://ko-fi.com/pushmore',
    ]);
  });

  test('DonationReminderService enforces gentle cooldown and opt-out rules', () {
    final now = DateTime(2026, 12, 21);
    final base = UserProfileData(
      isPregnant: true,
      stageStartDate: now,
      goals: const {WorkoutGoal.stayActive},
      fitnessLevel: FitnessLevel.beginner,
      initialEnergy: EnergyLevel.moderate,
      painAreas: const {},
      equipment: const {},
      disclaimerAccepted: true,
      gaqpFlagged: false,
      doctorClearedConfirmed: false,
      onboardingCompleted: true,
      languageCode: 'en',
    );

    expect(
      DonationReminderService.shouldShowReminder(
        profile: base,
        completedWorkouts: 2,
        now: now,
      ),
      isFalse,
    );
    expect(
      DonationReminderService.shouldShowReminder(
        profile: base,
        completedWorkouts: 3,
        now: now,
      ),
      isTrue,
    );
    expect(
      DonationReminderService.shouldShowReminder(
        profile: base.copyWith(lastDonationPromptAt: now.subtract(const Duration(days: 10))),
        completedWorkouts: 5,
        now: now,
      ),
      isFalse,
    );
    expect(
      DonationReminderService.shouldShowReminder(
        profile: base.copyWith(lastDonationPromptAt: now.subtract(const Duration(days: 31))),
        completedWorkouts: 5,
        now: now,
      ),
      isTrue,
    );
    expect(
      DonationReminderService.shouldShowReminder(
        profile: base.copyWith(donationOptOut: true),
        completedWorkouts: 20,
        now: now,
      ),
      isFalse,
    );
    expect(
      DonationReminderService.shouldShowReminder(
        profile: base.copyWith(onboardingCompleted: false),
        completedWorkouts: 10,
        now: now,
      ),
      isFalse,
    );
  });

  test('ProfileRepository persists languageCode and donation opt-out', () async {
    final db = AppDatabase(NativeDatabase.memory());
    final repo = ProfileRepository(db);
    addTearDown(db.close);

    expect(await repo.getProfile(), isNull);
    await repo.setLanguageCode('en');
    final p1 = await repo.getProfile();
    expect(p1?.languageCode, 'en');
    expect(p1?.onboardingCompleted, isFalse);

    await repo.recordDonationPromptDismissed(optOut: false);
    final p2 = await repo.getProfile();
    expect(p2?.donationPromptCount, 1);
    expect(p2?.donationOptOut, isFalse);
    expect(p2?.lastDonationPromptAt, isNotNull);

    await repo.recordDonationPromptDismissed(optOut: true);
    final p3 = await repo.getProfile();
    expect(p3?.donationPromptCount, 2);
    expect(p3?.donationOptOut, isTrue);
  });

  testWidgets('LanguagePickerScreen renders both Arabic and English choices', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrapEn(
        const LanguagePickerScreen(),
        overrides: [
          userProfileProvider.overrideWith((_) => Stream.value(null)),
        ],
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('العربية'), findsOneWidget);
    expect(find.text('English'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('SupportScreen displays all 4 donation platforms', (tester) async {
    tester.view.physicalSize = const Size(390, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });
    await tester.pumpWidget(_wrapEn(const SupportScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Liberapay'), findsOneWidget);
    expect(find.text('Patreon'), findsOneWidget);
    expect(find.text('Buy Me a Coffee'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Ko-fi'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Ko-fi'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('AboutScreen introduces Violet Fox Studio and Push More', (
    tester,
  ) async {
    await tester.pumpWidget(_wrapEn(const AboutScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Hi, I\'m Mohammed Aljald'), findsOneWidget);
    expect(find.text('Push More'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('HomeScreen renders cleanly in English LTR at 360x780 with 1.3x scale', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(360, 780);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    final profile = UserProfileData(
      isPregnant: true,
      estimatedDueDate: WeekCalculator.dueDateFromWeekAndDay(
        week: 24,
        dayInWeek: 2,
      ),
      stageStartDate: DateTime(2026, 12, 21),
      goals: const {WorkoutGoal.stayActive, WorkoutGoal.backPainRelief},
      fitnessLevel: FitnessLevel.beginner,
      initialEnergy: EnergyLevel.moderate,
      painAreas: const {PainArea.lowerBack},
      equipment: const {EquipmentItem.chair, EquipmentItem.mat},
      disclaimerAccepted: true,
      gaqpFlagged: false,
      doctorClearedConfirmed: false,
      onboardingCompleted: true,
      languageCode: 'en',
    );

    await tester.pumpWidget(
      _wrapEn(
        const HomeScreen(),
        textScale: 1.3,
        overrides: [
          safetyContentProvider.overrideWith((_) async => safetyEn),
          exercisesProvider.overrideWith((_) async => exercisesEn),
          planBlueprintsProvider.overrideWith((_) async => blueprints),
          poseLibraryProvider.overrideWith((_) async => poses),
          userProfileProvider.overrideWith((_) => Stream.value(profile)),
          todayCheckInProvider.overrideWith((_) => Stream.value(null)),
          recent7DayLogsProvider.overrideWith((_) => Stream.value(const [])),
        ],
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Welcome to Week 24'), findsOneWidget);
    expect(find.text('Start Workout'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
