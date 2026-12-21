import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app_providers.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/arabic_utils.dart';
import '../../core/widgets/surface_well.dart';
import '../../core/widgets/tactile_button.dart';
import '../../data/datasources/bundled_assets_datasource.dart';
import '../../domain/models/pregnancy_enums.dart';
import '../../domain/models/user_profile.dart';
import '../../domain/services/week_calculator.dart';
import '../../l10n/app_localizations.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  static const int _totalSteps = 7;
  final PageController _pageController = PageController();
  int _step = 0;

  bool _disclaimerAccepted = false;

  final Map<String, bool> _gaqpAnswers = {};
  bool _doctorClearedConfirmed = false;
  bool _gentleModeChosen = false;

  bool _isPregnant = true;
  bool _useDueDateInput = true;
  DateTime _selectedDueDate = DateTime.now().add(const Duration(days: 140));
  int _selectedWeek = 20;
  int _selectedDayInWeek = 0;

  final Set<WorkoutGoal> _goals = {
    WorkoutGoal.stayActive,
    WorkoutGoal.backPainRelief,
  };

  FitnessLevel _fitnessLevel = FitnessLevel.beginner;
  EnergyLevel _initialEnergy = EnergyLevel.moderate;
  final Set<PainArea> _painAreas = {};

  bool _bodyweightOnly = true;
  final Set<EquipmentItem> _equipment = {};
  int _weeklyDays = 4;

  bool _saving = false;

  bool get _gaqpAnyYes => _gaqpAnswers.values.any((v) => v);

  DateTime? get _computedDueDate {
    if (!_isPregnant) return null;
    if (_useDueDateInput) return WeekCalculator.dateOnly(_selectedDueDate);
    return WeekCalculator.dueDateFromWeekAndDay(
      week: _selectedWeek,
      dayInWeek: _selectedDayInWeek,
    );
  }

  GestationalAge get _previewAge => WeekCalculator.calculate(
    isPregnant: _isPregnant,
    estimatedDueDate: _computedDueDate,
  );

  bool _canContinue(int step, int gaqpCount) {
    switch (step) {
      case 0:
        return true;
      case 1:
        return _disclaimerAccepted;
      case 2:
        if (_gaqpAnswers.length < gaqpCount) return false;
        if (_gaqpAnyYes) {
          return _gentleModeChosen || _doctorClearedConfirmed;
        }
        return true;
      case 3:
        return true;
      case 4:
        return _goals.isNotEmpty;
      case 5:
        return true;
      case 6:
        return true;
      default:
        return true;
    }
  }

  void _goToStep(int target) {
    setState(() => _step = target.clamp(0, _totalSteps - 1));
    final reduceMotion = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    if (reduceMotion) {
      _pageController.jumpToPage(_step);
    } else {
      _pageController.animateToPage(
        _step,
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOutCubic,
      );
    }
  }

  Future<void> _finishOnboarding() async {
    if (_saving) return;
    setState(() => _saving = true);
    try {
      final content = await ref.read(safetyContentProvider.future);
      final repo = ref.read(profileRepositoryProvider);
      final existing = ref.read(userProfileProvider).valueOrNull;
      final now = DateTime.now();

      final profile = UserProfileData(
        isPregnant: _isPregnant,
        estimatedDueDate: _computedDueDate,
        stageStartDate: now,
        goals: _goals.isEmpty ? {WorkoutGoal.stayActive} : _goals,
        fitnessLevel: _fitnessLevel,
        initialEnergy: _initialEnergy,
        painAreas: _painAreas,
        equipment: _bodyweightOnly ? <EquipmentItem>{} : _equipment,
        disclaimerAccepted: true,
        disclaimerAcceptedAt: now,
        gaqpFlagged: _gaqpAnyYes,
        doctorClearedConfirmed: _gaqpAnyYes && _doctorClearedConfirmed,
        onboardingCompleted: true,
        weeklyTargetDays: _weeklyDays,
        languageCode: existing?.languageCode ?? ref.read(localeCodeProvider),
        lastDonationPromptAt: existing?.lastDonationPromptAt,
        donationPromptCount: existing?.donationPromptCount ?? 0,
        donationOptOut: existing?.donationOptOut ?? false,
      );

      await repo.recordSafetyAcknowledgment(
        disclaimerVersion: content.disclaimerVersion,
        gaqpAnswers: _gaqpAnswers,
      );
      await repo.saveProfile(profile);
      if (mounted) context.go('/');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final text = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context);
    final isEn = ref.watch(isEnglishProvider);
    final safetyAsync = ref.watch(safetyContentProvider);

    return Scaffold(
      backgroundColor: p.paper,
      body: SafeArea(
        child: safetyAsync.when(
          loading: () => Center(
            child: CircularProgressIndicator(color: p.primary),
          ),
          error: (err, _) => Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                isEn
                    ? "Couldn't load essential content"
                    : 'تعذّر تحميل المحتوى الأساسي',
                style: text.bodyLarge,
              ),
            ),
          ),
          data: (bundle) {
            final gaqpCount = bundle.gaqpQuestions.length;
            final canProceed = _canContinue(_step, gaqpCount);

            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                  child: Row(
                    children: [
                      if (_step > 0)
                        Semantics(
                          button: true,
                          label: isEn
                              ? 'Back to previous step'
                              : 'رجوع إلى الخطوة السابقة',
                          child: IconButton(
                            onPressed: () => _goToStep(_step - 1),
                            icon: const Icon(Icons.arrow_back_rounded),
                            color: p.ink,
                            style: IconButton.styleFrom(
                              minimumSize: const Size(48, 48),
                            ),
                          ),
                        )
                      else
                        Semantics(
                          button: true,
                          label: l10n.languageSettingTitle,
                          child: IconButton(
                            onPressed: () => context.go('/language'),
                            icon: const Icon(Icons.translate_rounded),
                            color: p.primaryDeep,
                            tooltip: l10n.languageSettingTitle,
                            style: IconButton.styleFrom(
                              minimumSize: const Size(48, 48),
                            ),
                          ),
                        ),
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(99),
                          child: LinearProgressIndicator(
                            value: (_step + 1) / _totalSteps,
                            minHeight: 6,
                            backgroundColor: p.paperAlt,
                            color: p.primary,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        '${_step + 1}/$_totalSteps',
                        style: text.labelMedium?.copyWith(
                          fontFeatures: AppTheme.tabularFeatures,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: PageView(
                    controller: _pageController,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      _buildWelcomeStep(p, text, isEn, l10n),
                      _buildDisclaimerStep(p, text, bundle),
                      _buildGaqpStep(p, text, bundle, l10n),
                      _buildStageStep(p, text, isEn),
                      _buildGoalsStep(p, text, isEn),
                      _buildReadinessStep(p, text, isEn),
                      _buildEquipmentAndSummaryStep(p, text, isEn),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
                  child: TactileButton(
                    label: _step == 0
                        ? (isEn ? 'Begin Your Journey' : 'ابدئي رحلتكِ الآن')
                        : _step == _totalSteps - 1
                            ? (_saving
                                  ? (isEn
                                        ? 'Preparing your plan...'
                                        : 'جارٍ تجهيز خطتكِ...')
                                  : (isEn
                                        ? 'Save My Plan & Start'
                                        : 'اعتمدي خطتي وابدئي'))
                            : l10n.continueBtn,
                    icon: _step == _totalSteps - 1
                        ? Icons.check_circle_outline_rounded
                        : null,
                    onPressed: !canProceed || _saving
                        ? null
                        : () {
                            if (_step == _totalSteps - 1) {
                              _finishOnboarding();
                            } else {
                              _goToStep(_step + 1);
                            }
                          },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildWelcomeStep(
    AppPalette p,
    TextTheme text,
    bool isEn,
    AppLocalizations l10n,
  ) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
      children: [
        const SizedBox(height: 16),
        Center(
          child: Container(
            width: 108,
            height: 108,
            decoration: BoxDecoration(
              color: p.primarySoft,
              shape: BoxShape.circle,
              border: Border.all(color: p.rule, width: 1.5),
            ),
            child: Icon(
              Icons.spa_rounded,
              size: 52,
              color: p.primaryDeep,
            ),
          ),
        ),
        const SizedBox(height: 28),
        Text(
          isEn
              ? 'Welcome to ${l10n.appTitle}'
              : 'أهلاً بكِ في رفيقة الحمل',
          style: text.displaySmall,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 12),
        Text(
          isEn
              ? 'Calm, safe home workouts designed to move with you week by week from preparation through birth.'
              : 'تمارين منزلية هادئة وآمنة، مصمّمة لترافقكِ أسبوعاً بأسبوع من الاستعداد للحمل وحتى الولادة.',
          style: text.bodyLarge?.copyWith(color: p.muted),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 32),
        SurfaceWell(
          color: p.paperAlt,
          bordered: false,
          child: Column(
            children: [
              _FeatureRow(
                icon: Icons.verified_user_outlined,
                title: isEn
                    ? 'Automatic safety by week'
                    : 'حماية تلقائية حسب أسبوعكِ',
                subtitle: isEn
                    ? 'Moves unsuitable for your stage are excluded automatically.'
                    : 'تُستبعد التمارين غير المناسبة لمرحلة حملكِ تلقائياً.',
              ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Divider(),
              ),
              _FeatureRow(
                icon: Icons.wifi_off_rounded,
                title: isEn ? 'Works 100% offline' : 'يعمل 100% دون إنترنت',
                subtitle: isEn
                    ? 'All your data and progress stay private on your phone only.'
                    : 'كل بياناتكِ وتقدمكِ تبقى محفوظة بخصوصية تامة على هاتفكِ.',
              ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Divider(),
              ),
              _FeatureRow(
                icon: Icons.air_rounded,
                title: isEn
                    ? 'Gentle pacing & clear breathing'
                    : 'إيقاع لطيف وتنفس واضح',
                subtitle: isEn
                    ? 'Short home sessions with daily pelvic floor lift and release.'
                    : 'تمارين قصيرة منزلية مع جلسات يومية لتقوية وإرخاء قاع الحوض.',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDisclaimerStep(
    AppPalette p,
    TextTheme text,
    SafetyContentBundle bundle,
  ) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
      children: [
        Text(bundle.disclaimerTitle, style: text.headlineMedium),
        const SizedBox(height: 10),
        Text(bundle.disclaimerLead, style: text.bodyLarge),
        const SizedBox(height: 18),
        SurfaceWell(
          child: Column(
            children: [
              for (int i = 0; i < bundle.disclaimerPoints.length; i++) ...[
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.check_circle_outline_rounded,
                        color: p.primary,
                        size: 20,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          bundle.disclaimerPoints[i],
                          style: text.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ),
                if (i < bundle.disclaimerPoints.length - 1) const Divider(),
              ],
            ],
          ),
        ),
        const SizedBox(height: 16),
        Semantics(
          checked: _disclaimerAccepted,
          button: true,
          label: bundle.disclaimerCheckboxLabel,
          child: InkWell(
            onTap: () =>
                setState(() => _disclaimerAccepted = !_disclaimerAccepted),
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: _disclaimerAccepted ? p.primarySoft : p.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _disclaimerAccepted ? p.primary : p.rule,
                  width: _disclaimerAccepted ? 1.8 : 1,
                ),
              ),
              child: Row(
                children: [
                  Checkbox(
                    value: _disclaimerAccepted,
                    onChanged: (v) =>
                        setState(() => _disclaimerAccepted = v ?? false),
                    activeColor: p.primary,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      bundle.disclaimerCheckboxLabel,
                      style: text.titleSmall,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGaqpStep(
    AppPalette p,
    TextTheme text,
    SafetyContentBundle bundle,
    AppLocalizations l10n,
  ) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
      children: [
        Text(bundle.gaqpTitle, style: text.headlineMedium),
        const SizedBox(height: 6),
        Text(
          bundle.gaqpSubtitle,
          style: text.bodyMedium?.copyWith(color: p.muted),
        ),
        const SizedBox(height: 16),
        for (final q in bundle.gaqpQuestions) ...[
          SurfaceWell(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(q.text, style: text.bodyLarge),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: _BinaryChoiceButton(
                        label: l10n.no,
                        selected: _gaqpAnswers[q.id] == false,
                        isSafe: true,
                        onTap: () => setState(() {
                          _gaqpAnswers[q.id] = false;
                          if (!_gaqpAnyYes) {
                            _gentleModeChosen = false;
                            _doctorClearedConfirmed = false;
                          }
                        }),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _BinaryChoiceButton(
                        label: l10n.yes,
                        selected: _gaqpAnswers[q.id] == true,
                        isSafe: false,
                        onTap: () => setState(() {
                          _gaqpAnswers[q.id] = true;
                        }),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
        ],
        if (_gaqpAnyYes) ...[
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: p.cautionSoft,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: p.caution.withValues(alpha: 0.35)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.shield_outlined, color: p.caution, size: 22),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        bundle.gaqpFlaggedTitle,
                        style: text.titleMedium?.copyWith(color: p.caution),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(bundle.gaqpFlaggedBody, style: text.bodyMedium),
                const SizedBox(height: 12),
                SelectableOptionTile(
                  title: bundle.gaqpGentleButton,
                  selected: _gentleModeChosen && !_doctorClearedConfirmed,
                  icon: Icons.air_rounded,
                  onTap: () => setState(() {
                    _gentleModeChosen = true;
                    _doctorClearedConfirmed = false;
                  }),
                ),
                const SizedBox(height: 8),
                SelectableOptionTile(
                  title: bundle.gaqpDoctorClearedButton,
                  selected: _doctorClearedConfirmed,
                  icon: Icons.medical_information_outlined,
                  onTap: () => setState(() {
                    _doctorClearedConfirmed = true;
                    _gentleModeChosen = false;
                  }),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildStageStep(AppPalette p, TextTheme text, bool isEn) {
    final preview = _previewAge;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
      children: [
        Text(
          isEn ? 'What stage are you in right now?' : 'في أي مرحلة أنتِ الآن؟',
          style: text.headlineMedium,
        ),
        const SizedBox(height: 6),
        Text(
          isEn
              ? 'Your week advances automatically offline and safety rules adjust with each stage.'
              : 'سيتقدّم أسبوعكِ تلقائياً دون إنترنت، وتتعدّل سلامة التمارين مع كل مرحلة.',
          style: text.bodyMedium?.copyWith(color: p.muted),
        ),
        const SizedBox(height: 18),
        SelectableOptionTile(
          title: isEn ? 'Preparing for pregnancy' : 'أستعدّ للحمل',
          subtitle: isEn
              ? 'Gentle conditioning for your back and pelvic floor'
              : 'تهيئة لطيفة للجسم وعضلات قاع الحوض والظهر',
          icon: Icons.eco_outlined,
          selected: !_isPregnant,
          onTap: () => setState(() => _isPregnant = false),
        ),
        const SizedBox(height: 10),
        SelectableOptionTile(
          title: isEn ? 'Currently pregnant' : 'أنا حامل حالياً',
          subtitle: isEn
              ? 'A personalized weekly plan following your pregnancy week'
              : 'خطة أسبوعية مخصّصة تتبع أسبوع حملكِ تلقائياً',
          icon: Icons.favorite_outline_rounded,
          selected: _isPregnant,
          onTap: () => setState(() => _isPregnant = true),
        ),
        if (_isPregnant) ...[
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: ChoiceChip(
                  label: Center(
                    child: Text(isEn ? 'Due Date' : 'تاريخ الولادة المتوقع'),
                  ),
                  selected: _useDueDateInput,
                  onSelected: (_) => setState(() => _useDueDateInput = true),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ChoiceChip(
                  label: Center(
                    child: Text(isEn ? 'Current Week' : 'الأسبوع الحالي'),
                  ),
                  selected: !_useDueDateInput,
                  onSelected: (_) => setState(() => _useDueDateInput = false),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          SurfaceWell(
            child: _useDueDateInput
                ? InkWell(
                    onTap: () async {
                      final now = DateTime.now();
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: _selectedDueDate,
                        firstDate: now.subtract(const Duration(days: 14)),
                        lastDate: now.add(const Duration(days: 285)),
                        locale: Locale(isEn ? 'en' : 'ar'),
                      );
                      if (picked != null) {
                        setState(() => _selectedDueDate = picked);
                      }
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Row(
                        children: [
                          Icon(Icons.calendar_today_rounded, color: p.primary),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  isEn
                                      ? 'Estimated Due Date'
                                      : 'تاريخ الولادة المتوقع',
                                  style: text.labelMedium,
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  ArabicUtils.formatWesternDate(
                                    _selectedDueDate,
                                    isEn: isEn,
                                  ),
                                  style: text.titleMedium?.copyWith(
                                    fontFeatures: AppTheme.tabularFeatures,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            isEn ? 'Change' : 'تغيير',
                            style: text.labelLarge?.copyWith(color: p.primary),
                          ),
                        ],
                      ),
                    ),
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            isEn ? 'Current Week' : 'الأسبوع الحالي',
                            style: text.titleSmall,
                          ),
                          Text(
                            isEn ? 'Week $_selectedWeek' : 'الأسبوع $_selectedWeek',
                            style: text.titleMedium?.copyWith(
                              color: p.primaryDeep,
                              fontFeatures: AppTheme.tabularFeatures,
                            ),
                          ),
                        ],
                      ),
                      Slider(
                        value: _selectedWeek.toDouble(),
                        min: 1,
                        max: 41,
                        divisions: 40,
                        activeColor: p.primary,
                        onChanged: (v) =>
                            setState(() => _selectedWeek = v.round()),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            isEn ? 'Day in week' : 'اليوم داخل الأسبوع',
                            style: text.labelMedium,
                          ),
                          Text(
                            isEn
                                ? '$_selectedDayInWeek of 6'
                                : '$_selectedDayInWeek من 6',
                            style: text.labelLarge?.copyWith(
                              fontFeatures: AppTheme.tabularFeatures,
                            ),
                          ),
                        ],
                      ),
                      Slider(
                        value: _selectedDayInWeek.toDouble(),
                        min: 0,
                        max: 6,
                        divisions: 6,
                        activeColor: p.clay,
                        onChanged: (v) =>
                            setState(() => _selectedDayInWeek = v.round()),
                      ),
                    ],
                  ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: p.primarySoft,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Icon(Icons.event_available_rounded, color: p.primaryDeep),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    isEn
                        ? 'Current week: Week ${preview.week}, ${preview.stage.label(true)}'
                        : 'أسبوعكِ الحالي: الأسبوع ${preview.week}، ${preview.stage.label(false)}',
                    style: text.titleSmall?.copyWith(
                      color: p.primaryDeep,
                      fontFeatures: AppTheme.tabularFeatures,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildGoalsStep(AppPalette p, TextTheme text, bool isEn) {
    final icons = <WorkoutGoal, IconData>{
      WorkoutGoal.stayActive: Icons.directions_walk_rounded,
      WorkoutGoal.backPainRelief: Icons.accessibility_new_rounded,
      WorkoutGoal.laborPrep: Icons.favorite_border_rounded,
      WorkoutGoal.gentleStrength: Icons.fitness_center_rounded,
      WorkoutGoal.flexibility: Icons.self_improvement_rounded,
      WorkoutGoal.pelvicFloor: Icons.spa_outlined,
    };

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
      children: [
        Text(
          isEn ? 'What are your priorities right now?' : 'ما هي أولوياتكِ الآن؟',
          style: text.headlineMedium,
        ),
        const SizedBox(height: 6),
        Text(
          isEn
              ? 'Select one or more goals to personalize your weekly sessions.'
              : 'يمكنكِ اختيار هدف واحد أو أكثر لنخصّص تمارينكِ الأسبوعية.',
          style: text.bodyMedium?.copyWith(color: p.muted),
        ),
        const SizedBox(height: 18),
        for (final g in WorkoutGoal.values) ...[
          SelectableOptionTile(
            title: g.label(isEn),
            icon: icons[g],
            selected: _goals.contains(g),
            isMultiSelect: true,
            onTap: () => setState(() {
              if (_goals.contains(g)) {
                if (_goals.length > 1) _goals.remove(g);
              } else {
                _goals.add(g);
              }
            }),
          ),
          const SizedBox(height: 10),
        ],
      ],
    );
  }

  Widget _buildReadinessStep(AppPalette p, TextTheme text, bool isEn) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
      children: [
        Text(
          isEn ? 'Gentle Readiness Check-In' : 'تقييم جاهزية آمن ولطيف',
          style: text.headlineMedium,
        ),
        const SizedBox(height: 6),
        Text(
          isEn
              ? 'No stressful tests needed. Just share your usual pace, energy, and any sore areas.'
              : 'لا نحتاج لأي اختبار مجهد. أخبرينا فقط بمستواكِ المعتاد وطاقتكِ ومناطق الانزعاج.',
          style: text.bodyMedium?.copyWith(color: p.muted),
        ),
        const SizedBox(height: 18),
        Text(
          isEn ? 'Usual activity level' : 'مستوى نشاطكِ المعتاد',
          style: text.titleMedium,
        ),
        const SizedBox(height: 10),
        for (final lvl in FitnessLevel.values) ...[
          SelectableOptionTile(
            title: lvl.label(isEn),
            subtitle: lvl.description(isEn),
            selected: _fitnessLevel == lvl,
            onTap: () => setState(() => _fitnessLevel = lvl),
          ),
          const SizedBox(height: 8),
        ],
        const SizedBox(height: 16),
        Text(
          isEn ? 'Typical daily energy' : 'طاقتكِ اليومية المعتادة',
          style: text.titleMedium,
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            for (final e in EnergyLevel.values) ...[
              Expanded(
                child: ChoiceChip(
                  label: Center(child: Text(e.label(isEn))),
                  selected: _initialEnergy == e,
                  onSelected: (_) => setState(() => _initialEnergy = e),
                ),
              ),
              if (e != EnergyLevel.values.last) const SizedBox(width: 8),
            ],
          ],
        ),
        const SizedBox(height: 18),
        Text(
          isEn
              ? 'Any current pain or discomfort?'
              : 'هل تشعرين بأي ألم أو انزعاج؟',
          style: text.titleMedium,
        ),
        const SizedBox(height: 4),
        Text(
          isEn
              ? 'Selecting hips or pelvic floor automatically switches on symmetrical pelvic protection.'
              : 'اختيار الوركين أو قاع الحوض يفعّل تلقائياً قاعدة الحركات المتماثلة لحماية الحوض.',
          style: text.bodySmall,
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            FilterChip(
              label: Text(isEn ? 'None' : 'لا يوجد ألم'),
              selected: _painAreas.isEmpty,
              onSelected: (_) => setState(() => _painAreas.clear()),
            ),
            for (final area in PainArea.values)
              FilterChip(
                label: Text(area.label(isEn)),
                selected: _painAreas.contains(area),
                onSelected: (sel) => setState(() {
                  if (sel) {
                    _painAreas.add(area);
                  } else {
                    _painAreas.remove(area);
                  }
                }),
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildEquipmentAndSummaryStep(
    AppPalette p,
    TextTheme text,
    bool isEn,
  ) {
    final age = _previewAge;
    final safetyNotes = ref.read(safetyRuleEngineProvider).activeSafetyNotes(
      profile: UserProfileData(
        isPregnant: _isPregnant,
        estimatedDueDate: _computedDueDate,
        stageStartDate: DateTime.now(),
        goals: _goals,
        fitnessLevel: _fitnessLevel,
        initialEnergy: _initialEnergy,
        painAreas: _painAreas,
        equipment: _bodyweightOnly ? {} : _equipment,
        disclaimerAccepted: true,
        gaqpFlagged: _gaqpAnyYes,
        doctorClearedConfirmed: _doctorClearedConfirmed,
        onboardingCompleted: false,
      ),
      age: age,
      activePainAreas: _painAreas,
      isEn: isEn,
    );

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
      children: [
        Text(
          isEn ? 'Equipment Available at Home' : 'الأدوات المتوفرة في منزلكِ',
          style: text.headlineMedium,
        ),
        const SizedBox(height: 6),
        Text(
          isEn
              ? 'Every workout is home-friendly and works great with zero equipment.'
              : 'جميع التمارين منزلية، ويمكنكِ البدء بدون أي أدوات إطلاقاً.',
          style: text.bodyMedium?.copyWith(color: p.muted),
        ),
        const SizedBox(height: 14),
        SelectableOptionTile(
          title: isEn
              ? 'No equipment (bodyweight only)'
              : 'بدون معدات (وزن الجسم فقط)',
          icon: Icons.accessibility_new_rounded,
          selected: _bodyweightOnly,
          onTap: () => setState(() {
            _bodyweightOnly = true;
            _equipment.clear();
          }),
        ),
        const SizedBox(height: 8),
        SelectableOptionTile(
          title: isEn
              ? 'I have some home equipment'
              : 'لديّ بعض الأدوات المنزلية',
          icon: Icons.fitness_center_rounded,
          selected: !_bodyweightOnly,
          onTap: () => setState(() => _bodyweightOnly = false),
        ),
        if (!_bodyweightOnly) ...[
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final item in EquipmentItem.values)
                FilterChip(
                  label: Text(item.label(isEn)),
                  selected: _equipment.contains(item),
                  onSelected: (sel) => setState(() {
                    if (sel) {
                      _equipment.add(item);
                    } else {
                      _equipment.remove(item);
                    }
                  }),
                ),
            ],
          ),
        ],
        const SizedBox(height: 18),
        Text(
          isEn
              ? 'How many days per week suits you?'
              : 'كم يوماً في الأسبوع يناسبكِ؟',
          style: text.titleMedium,
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            for (final days in [3, 4, 5]) ...[
              Expanded(
                child: ChoiceChip(
                  label: Center(
                    child: Text(
                      isEn ? '$days days' : '$days أيام',
                      style: const TextStyle(
                        fontFeatures: AppTheme.tabularFeatures,
                      ),
                    ),
                  ),
                  selected: _weeklyDays == days,
                  onSelected: (_) => setState(() => _weeklyDays = days),
                ),
              ),
              if (days != 5) const SizedBox(width: 8),
            ],
          ],
        ),
        const SizedBox(height: 22),
        SurfaceWell(
          color: p.primarySoft,
          bordered: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.shield_outlined, color: p.primaryDeep, size: 22),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      age.isPrePregnancy
                          ? (isEn
                                ? 'Safety Summary — Prep Phase'
                                : 'ملخص الأمان لمرحلة الاستعداد')
                          : (isEn
                                ? 'Safety Summary — Week ${age.week}'
                                : 'ملخص الأمان للأسبوع ${age.week}'),
                      style: text.titleSmall?.copyWith(color: p.primaryDeep),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              for (final note in safetyNotes) ...[
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 3),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.check_rounded, color: p.primaryDeep, size: 17),
                      const SizedBox(width: 8),
                      Expanded(child: Text(note, style: text.bodyMedium)),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _FeatureRow extends StatelessWidget {
  const _FeatureRow({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final text = Theme.of(context).textTheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: p.primary, size: 24),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: text.titleSmall),
              const SizedBox(height: 2),
              Text(subtitle, style: text.bodySmall),
            ],
          ),
        ),
      ],
    );
  }
}

class _BinaryChoiceButton extends StatelessWidget {
  const _BinaryChoiceButton({
    required this.label,
    required this.selected,
    required this.isSafe,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final bool isSafe;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final bg = !selected
        ? p.paperAlt
        : (isSafe ? p.primarySoft : p.cautionSoft);
    final border = !selected ? p.rule : (isSafe ? p.primary : p.caution);
    final fg = !selected
        ? p.inkSecondary
        : (isSafe ? p.primaryDeep : p.caution);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        height: 48,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: border, width: selected ? 1.8 : 1),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: fg,
          ),
        ),
      ),
    );
  }
}
