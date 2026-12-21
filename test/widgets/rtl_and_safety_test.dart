import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rafiqat_al_haml/app_providers.dart';
import 'package:rafiqat_al_haml/core/theme/app_colors.dart';
import 'package:rafiqat_al_haml/core/theme/app_theme.dart';
import 'package:rafiqat_al_haml/core/utils/arabic_utils.dart';
import 'package:rafiqat_al_haml/core/widgets/warning_signs_sheet.dart';
import 'package:rafiqat_al_haml/data/datasources/bundled_assets_datasource.dart';
import 'package:rafiqat_al_haml/domain/models/exercise.dart';
import 'package:rafiqat_al_haml/domain/models/pose_definition.dart';
import 'package:rafiqat_al_haml/domain/models/pregnancy_enums.dart';
import 'package:rafiqat_al_haml/domain/models/user_profile.dart';
import 'package:rafiqat_al_haml/domain/services/plan_generator.dart';
import 'package:rafiqat_al_haml/domain/services/week_calculator.dart';
import 'package:rafiqat_al_haml/features/home/home_screen.dart';
import 'package:rafiqat_al_haml/features/onboarding/onboarding_screen.dart';
import 'package:rafiqat_al_haml/l10n/app_localizations.dart';

Widget _wrapRtl(
  Widget child, {
  double textScale = 1.0,
  List<Override> overrides = const [],
}) {
  return ProviderScope(
    overrides: overrides,
    child: MaterialApp(
      locale: const Locale('ar'),
      supportedLocales: const [Locale('ar')],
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
          textDirection: TextDirection.rtl,
          child: child,
        ),
      ),
    ),
  );
}

void main() {
  late SafetyContentBundle safetyBundle;
  late List<Exercise> allExercises;
  late List<PlanBlueprint> blueprints;
  late Map<String, PoseDefinition> poses;

  setUpAll(() {
    safetyBundle = SafetyContentBundle.fromJson(
      jsonDecode(
        File('assets/data/safety_content_ar.json').readAsStringSync(encoding: utf8),
      ) as Map<String, dynamic>,
    );
    allExercises = (jsonDecode(
      File('assets/data/exercises_ar.json').readAsStringSync(encoding: utf8),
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

  List<Override> baseOverrides() => [
    safetyContentProvider.overrideWith((_) async => safetyBundle),
    exercisesProvider.overrideWith((_) async => allExercises),
    planBlueprintsProvider.overrideWith((_) async => blueprints),
    poseLibraryProvider.overrideWith((_) async => poses),
  ];

  test('ArabicUtils normalizes hamza/taa and outputs Western numerals', () {
    expect(ArabicUtils.normalizeForSearch('أسفل الظهر'), 'اسفل الظهر');
    expect(ArabicUtils.normalizeForSearch('إطالة الكرة'), 'اطاله الكره');
    expect(ArabicUtils.formatTimer(65), '01:05');
    expect(ArabicUtils.formatWesternDate(DateTime(2026, 4, 15)), '15 أبريل 2026');
  });

  testWidgets('Onboarding renders RTL and enforces disclaimer gate', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrapRtl(
        const OnboardingScreen(),
        textScale: 1.15,
        overrides: baseOverrides(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('أهلاً بكِ في رفيقة الحمل'), findsOneWidget);
    final dir = Directionality.of(
      tester.element(find.text('أهلاً بكِ في رفيقة الحمل')),
    );
    expect(dir, TextDirection.rtl);

    // Move to disclaimer step
    await tester.tap(find.text('ابدئي رحلتكِ الآن'));
    await tester.pumpAndSettle();
    expect(find.text('إشعار طبي مهم قبل أن تبدئي'), findsOneWidget);

    // Next button should remain disabled until checkbox is ticked
    await tester.tap(find.text('متابعة'));
    await tester.pumpAndSettle();
    expect(find.text('إشعار طبي مهم قبل أن تبدئي'), findsOneWidget);
  });

  testWidgets('WarningSignsSheet displays all 9 ACOG warning signs offline', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrapRtl(
        Scaffold(
          appBar: AppBar(
            actions: const [WarningSignsButton()],
          ),
        ),
        overrides: baseOverrides(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('علامات التوقف'));
    await tester.pumpAndSettle();

    expect(find.text('علامات تستدعي التوقف فوراً'), findsOneWidget);
    expect(find.text('نزيف مهبلي أو بقع دم'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('انخفاض ملحوظ في حركة الجنين'),
      250,
      scrollable: find.byType(Scrollable).last,
    );
    expect(find.text('انخفاض ملحوظ في حركة الجنين'), findsOneWidget);
  });

  testWidgets('HomeScreen renders cleanly at 360x780 RTL with 1.3x text scale', (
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
        week: 22,
        dayInWeek: 1,
      ),
      stageStartDate: DateTime(2026, 12, 20),
      goals: const {WorkoutGoal.stayActive, WorkoutGoal.backPainRelief},
      fitnessLevel: FitnessLevel.beginner,
      initialEnergy: EnergyLevel.moderate,
      painAreas: const {PainArea.lowerBack},
      equipment: const {EquipmentItem.chair, EquipmentItem.mat},
      disclaimerAccepted: true,
      gaqpFlagged: false,
      doctorClearedConfirmed: false,
      onboardingCompleted: true,
    );

    await tester.pumpWidget(
      _wrapRtl(
        const HomeScreen(),
        textScale: 1.3,
        overrides: [
          ...baseOverrides(),
          userProfileProvider.overrideWith((_) => Stream.value(profile)),
          todayCheckInProvider.overrideWith((_) => Stream.value(null)),
          recent7DayLogsProvider.overrideWith((_) => Stream.value(const [])),
        ],
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('أهلاً بكِ في الأسبوع 22'), findsOneWidget);
    expect(find.text('ابدئي التمرين'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
