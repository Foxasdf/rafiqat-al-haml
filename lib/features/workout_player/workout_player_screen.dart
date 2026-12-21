import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../../app_providers.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/arabic_utils.dart';
import '../../core/widgets/exercise_detail_sheet.dart';
import '../../core/widgets/exercise_media_view.dart';
import '../../core/widgets/surface_well.dart';
import '../../core/widgets/tactile_button.dart';
import '../../core/widgets/warning_signs_sheet.dart';
import '../../domain/models/exercise.dart';
import '../../domain/models/pregnancy_enums.dart';
import '../../domain/models/workout_plan.dart';
import '../../domain/services/donation_reminder_service.dart';
import '../../l10n/app_localizations.dart';

enum _PlayerState { prep, active, rest, completed }

class WorkoutPlayerScreen extends ConsumerStatefulWidget {
  const WorkoutPlayerScreen({super.key, required this.session});

  final WorkoutSessionPlan session;

  @override
  ConsumerState<WorkoutPlayerScreen> createState() =>
      _WorkoutPlayerScreenState();
}

class _WorkoutPlayerScreenState extends ConsumerState<WorkoutPlayerScreen> {
  late List<PlannedExerciseItem> _items;
  int _currentIndex = 0;
  _PlayerState _state = _PlayerState.prep;
  bool _paused = false;

  Timer? _ticker;
  int _remainingSeconds = 3;
  int _totalStageSeconds = 3;
  int _elapsedWorkoutSeconds = 0;

  int _kegelCycleIndex = 0;
  bool _kegelContracting = true;

  int _completedReps = 0;

  int _exercisesCompleted = 0;
  int _exercisesSkipped = 0;
  bool _reducedIntensityUsed = false;
  int _selectedRpe = 12;
  String _selectedFeeling = 'great';
  bool _logSaved = false;

  PlannedExerciseItem get _currentItem => _items[_currentIndex];

  @override
  void initState() {
    super.initState();
    _items = List<PlannedExerciseItem>.from(widget.session.items);
    final profile = ref.read(userProfileProvider).valueOrNull;
    final cue = ref.read(audioCueServiceProvider);
    cue.audioEnabled = profile?.audioEnabled ?? true;
    cue.hapticsEnabled = profile?.hapticsEnabled ?? true;
    WakelockPlus.enable().catchError((_) {});
    _startTicker();
  }

  @override
  void dispose() {
    _ticker?.cancel();
    WakelockPlus.disable().catchError((_) {});
    super.dispose();
  }

  void _startTicker() {
    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted || _paused || _state == _PlayerState.completed) return;
      _onTick();
    });
  }

  void _onTick() {
    final cue = ref.read(audioCueServiceProvider);
    if (_state == _PlayerState.active || _state == _PlayerState.rest) {
      _elapsedWorkoutSeconds++;
    }

    if (_state == _PlayerState.prep) {
      if (_remainingSeconds <= 1) {
        _beginCurrentExercise();
      } else {
        setState(() => _remainingSeconds--);
        cue.playTick();
      }
      return;
    }

    if (_state == _PlayerState.rest) {
      if (_remainingSeconds <= 1) {
        _advanceToNextExercise();
      } else {
        setState(() => _remainingSeconds--);
        if (_remainingSeconds <= 3) cue.playTick();
      }
      return;
    }

    final ex = _currentItem.exercise;
    if (ex.mode == ExerciseMode.reps) {
      setState(() {});
      return;
    }

    if (ex.mode == ExerciseMode.kegelInterval) {
      if (_remainingSeconds <= 1) {
        if (_kegelContracting) {
          setState(() {
            _kegelContracting = false;
            _remainingSeconds = ex.kegelRelaxSeconds;
            _totalStageSeconds = ex.kegelRelaxSeconds;
          });
          cue.playKegelRelease();
        } else {
          if (_kegelCycleIndex + 1 >= _currentItem.kegelCycles) {
            _completeCurrentExercise();
          } else {
            setState(() {
              _kegelCycleIndex++;
              _kegelContracting = true;
              _remainingSeconds = ex.kegelContractSeconds;
              _totalStageSeconds = ex.kegelContractSeconds;
            });
            cue.playKegelContract();
          }
        }
      } else {
        setState(() => _remainingSeconds--);
      }
      return;
    }

    if (_remainingSeconds <= 1) {
      _completeCurrentExercise();
    } else {
      setState(() => _remainingSeconds--);
      if (_remainingSeconds <= 3) cue.playTick();
    }
  }

  void _beginCurrentExercise() {
    final ex = _currentItem.exercise;
    final cue = ref.read(audioCueServiceProvider);
    setState(() {
      _state = _PlayerState.active;
      _paused = false;
      _completedReps = 0;
      _kegelCycleIndex = 0;
      _kegelContracting = true;
      if (ex.mode == ExerciseMode.kegelInterval) {
        _remainingSeconds = ex.kegelContractSeconds;
        _totalStageSeconds = ex.kegelContractSeconds;
        cue.playKegelContract();
      } else if (ex.mode == ExerciseMode.timed) {
        _remainingSeconds = _currentItem.targetDurationSeconds;
        _totalStageSeconds = _currentItem.targetDurationSeconds;
        cue.playStart();
      } else {
        _remainingSeconds = 0;
        _totalStageSeconds = _currentItem.targetReps;
        cue.playStart();
      }
    });
  }

  void _completeCurrentExercise() {
    _exercisesCompleted++;
    if (_currentIndex >= _items.length - 1) {
      _finishWorkout();
      return;
    }
    final rest = _currentItem.restSecondsAfter;
    ref.read(audioCueServiceProvider).playRest();
    setState(() {
      _state = _PlayerState.rest;
      _remainingSeconds = rest;
      _totalStageSeconds = rest;
    });
  }

  void _skipCurrentExercise() {
    _exercisesSkipped++;
    if (_currentIndex >= _items.length - 1) {
      _finishWorkout();
      return;
    }
    setState(() => _currentIndex++);
    _beginCurrentExercise();
  }

  void _advanceToNextExercise() {
    if (_currentIndex >= _items.length - 1) {
      _finishWorkout();
      return;
    }
    setState(() => _currentIndex++);
    _beginCurrentExercise();
  }

  void _lowerIntensityMidWorkout() {
    final isEn = ref.read(isEnglishProvider);
    final item = _currentItem;
    final allExercises = ref.read(exercisesProvider).valueOrNull ?? const [];
    final profile = ref.read(userProfileProvider).valueOrNull;
    final age = ref.read(currentGestationalAgeProvider);
    final safety = ref.read(safetyRuleEngineProvider);

    Exercise? safeAlternative;
    final altId = item.exercise.easierAlternativeId;
    if (altId != null && profile != null) {
      for (final e in allExercises) {
        if (e.id == altId) {
          final decision = safety.evaluate(
            exercise: e,
            isPregnant: profile.isPregnant,
            pregnancyWeek: age.week,
            activePainAreas: profile.painAreas,
            availableEquipment: profile.equipment,
            restrictedToGentleOnly: profile.restrictedToGentleOnly,
          );
          if (decision.isAllowed) {
            safeAlternative = e;
          }
          break;
        }
      }
    }

    setState(() {
      _reducedIntensityUsed = true;
      if (safeAlternative != null && !item.isReducedIntensity) {
        _items[_currentIndex] = item.swappedWith(safeAlternative);
        _beginCurrentExercise();
      } else {
        _items[_currentIndex] = item.withReducedIntensity();
        final next = _items[_currentIndex];
        if (next.exercise.mode == ExerciseMode.timed) {
          _remainingSeconds = _remainingSeconds.clamp(
            10,
            next.targetDurationSeconds,
          );
          _totalStageSeconds = next.targetDurationSeconds;
        }
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          safeAlternative != null && !item.isReducedIntensity
              ? (isEn
                    ? 'Swapped to gentler move: ${safeAlternative.nameAr}'
                    : 'تم التبديل إلى النسخة الأخف: ${safeAlternative.nameAr}')
              : (isEn
                    ? 'Reduced time and reps for your comfort'
                    : 'تم تخفيف المدة والتكرارات لراحتكِ'),
        ),
      ),
    );
  }

  void _finishWorkout() {
    ref.read(audioCueServiceProvider).playComplete();
    WakelockPlus.disable().catchError((_) {});
    setState(() {
      _state = _PlayerState.completed;
      _paused = true;
    });
  }

  Future<void> _saveAndExit() async {
    if (!_logSaved) {
      final age = ref.read(currentGestationalAgeProvider);
      final priorCount =
          ref.read(workoutHistoryProvider).valueOrNull?.length ?? 0;
      await ref.read(profileRepositoryProvider).logWorkout(
        sessionId: widget.session.id,
        sessionTitleAr: widget.session.titleAr,
        sessionType: widget.session.sessionType,
        pregnancyWeek: age.week,
        durationSeconds: _elapsedWorkoutSeconds.clamp(30, 7200),
        exercisesCompleted: _exercisesCompleted,
        exercisesSkipped: _exercisesSkipped,
        rpeScore: _selectedRpe,
        reducedIntensityUsed: _reducedIntensityUsed,
        feelingAfter: _selectedFeeling,
      );
      _logSaved = true;

      final profile = ref.read(userProfileProvider).valueOrNull;
      if (profile != null &&
          DonationReminderService.shouldShowReminder(
            profile: profile,
            completedWorkouts: priorCount + 1,
            now: DateTime.now(),
          )) {
        ref.read(pendingDonationPromptProvider.notifier).state = true;
      }
    }
    if (mounted) context.go('/');
  }

  Future<void> _confirmClose() async {
    if (_state == _PlayerState.completed) {
      await _saveAndExit();
      return;
    }
    final isEn = ref.read(isEnglishProvider);
    setState(() => _paused = true);
    final shouldExit = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(isEn ? 'End this session?' : 'هل تريدين إنهاء الجلسة؟'),
        content: Text(
          isEn
              ? 'You are always in control of your pace. Rest and stop anytime you need.'
              : 'أنتِ دائماً تتحكمين بوتيرتكِ. يمكنكِ التوقف الآن والراحة في أي وقت.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(isEn ? 'Keep Moving' : 'متابعة التمرين'),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(isEn ? 'End Now' : 'إنهاء الآن'),
          ),
        ],
      ),
    );
    if (shouldExit == true && mounted) {
      context.pop();
    } else if (mounted) {
      setState(() => _paused = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final text = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context);
    final isEn = ref.watch(isEnglishProvider);
    final age = ref.watch(currentGestationalAgeProvider);
    final cue = ref.watch(audioCueServiceProvider);

    if (_state == _PlayerState.completed) {
      return _buildCompletionView(p, text, isEn);
    }

    final ex = _currentItem.exercise;
    final isRest = _state == _PlayerState.rest;
    final isPrep = _state == _PlayerState.prep;
    final displayExercise = isRest && _currentIndex + 1 < _items.length
        ? _items[_currentIndex + 1].exercise
        : ex;

    final progress = _totalStageSeconds > 0
        ? (1.0 - (_remainingSeconds / _totalStageSeconds)).clamp(0.0, 1.0)
        : 0.0;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _confirmClose();
      },
      child: Scaffold(
        backgroundColor: p.paper,
        appBar: AppBar(
          leading: IconButton(
            onPressed: _confirmClose,
            icon: const Icon(Icons.close_rounded),
            tooltip: l10n.close,
          ),
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _currentItem.phase.label(isEn),
                style: text.labelMedium?.copyWith(color: p.primaryDeep),
              ),
              Text(
                isEn
                    ? 'Move ${_currentIndex + 1} of ${_items.length}'
                    : 'تمرين ${_currentIndex + 1} من ${_items.length}',
                style: text.bodySmall?.copyWith(
                  fontFeatures: AppTheme.tabularFeatures,
                ),
              ),
            ],
          ),
          actions: [
            IconButton(
              onPressed: () {
                setState(() => cue.audioEnabled = !cue.audioEnabled);
              },
              icon: Icon(
                cue.audioEnabled
                    ? Icons.volume_up_rounded
                    : Icons.volume_off_rounded,
                color: cue.audioEnabled ? p.primaryDeep : p.muted,
              ),
              tooltip: cue.audioEnabled
                  ? (isEn ? 'Mute audio' : 'كتم الصوت')
                  : (isEn ? 'Unmute audio' : 'تفعيل الصوت'),
            ),
            IconButton(
              onPressed: () {
                setState(() => cue.hapticsEnabled = !cue.hapticsEnabled);
              },
              icon: Icon(
                cue.hapticsEnabled
                    ? Icons.vibration_rounded
                    : Icons.mobile_off_rounded,
                color: cue.hapticsEnabled ? p.primaryDeep : p.muted,
              ),
              tooltip: cue.hapticsEnabled
                  ? (isEn ? 'Disable haptics' : 'إيقاف الاهتزاز')
                  : (isEn ? 'Enable haptics' : 'تفعيل الاهتزاز'),
            ),
            Padding(
              padding: const EdgeInsetsDirectional.only(end: 8),
              child: WarningSignsButton(
                compact: true,
                onBeforeOpen: () => setState(() => _paused = true),
                onStopWorkout: () => context.go('/'),
              ),
            ),
          ],
        ),
        body: SafeArea(
          child: Column(
            children: [
              LinearProgressIndicator(
                value: (_currentIndex + (isRest ? 1.0 : 0.25)) /
                    _items.length.clamp(1, 99),
                minHeight: 4,
                backgroundColor: p.paperAlt,
                color: p.primary,
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 14, 20, 16),
                  children: [
                    if (isPrep)
                      Center(
                        child: Text(
                          isEn ? 'Get ready for move 1' : 'استعدي للتمرين الأول',
                          style: text.titleLarge?.copyWith(color: p.primaryDeep),
                        ),
                      )
                    else if (isRest)
                      Center(
                        child: Column(
                          children: [
                            Text(
                              l10n.restTitle,
                              style: text.titleLarge?.copyWith(color: p.clay),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              isEn
                                  ? 'Next: ${displayExercise.nameAr}'
                                  : 'التالي: ${displayExercise.nameAr}',
                              style: text.bodyMedium?.copyWith(color: p.muted),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      )
                    else
                      Row(
                        children: [
                          Expanded(
                            child: Text(ex.nameAr, style: text.titleLarge),
                          ),
                          IconButton(
                            onPressed: () {
                              setState(() => _paused = true);
                              showExerciseDetailSheet(
                                context,
                                exercise: ex,
                                bellyScale: age.bellyScale,
                              );
                            },
                            icon: Icon(Icons.help_outline_rounded, color: p.muted),
                            tooltip: isEn ? 'View full steps' : 'عرض الخطوات كاملة',
                          ),
                        ],
                      ),
                    const SizedBox(height: 12),
                    ExerciseMediaView(
                      exercise: displayExercise,
                      bellyScale: age.bellyScale,
                      isPlaying: !_paused && !isRest,
                      height: 230,
                      kegelContractProgress:
                          ex.mode == ExerciseMode.kegelInterval && !isRest
                              ? (_kegelContracting ? 1.0 : 0.0)
                              : null,
                      breathingProgress:
                          ex.mode == ExerciseMode.kegelInterval && !isRest
                              ? (_kegelContracting ? 0.15 : 0.95)
                              : null,
                    ),
                    const SizedBox(height: 14),
                    if (!isRest && !isPrep)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: ex.mode == ExerciseMode.kegelInterval
                              ? (_kegelContracting ? p.claySoft : p.primarySoft)
                              : p.primarySoft,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              ex.mode == ExerciseMode.kegelInterval
                                  ? Icons.spa_rounded
                                  : Icons.air_rounded,
                              color: ex.mode == ExerciseMode.kegelInterval &&
                                      _kegelContracting
                                  ? p.clay
                                  : p.primaryDeep,
                              size: 20,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                ex.mode == ExerciseMode.kegelInterval
                                    ? (_kegelContracting
                                          ? (isEn
                                                ? 'Gentle lift on exhale (cycle ${_kegelCycleIndex + 1} of ${_currentItem.kegelCycles})'
                                                : 'انقباض لطيف مع زفير هادئ (دورة ${_kegelCycleIndex + 1} من ${_currentItem.kegelCycles})')
                                          : (isEn
                                                ? 'Full pelvic floor release on deep inhale'
                                                : 'إرخاء كامل لقاع الحوض مع شهيق عميق'))
                                    : ex.breathingExhaleAr,
                                style: text.bodyMedium?.copyWith(
                                  color: p.ink,
                                  fontWeight: FontWeight.w600,
                                  fontFeatures: AppTheme.tabularFeatures,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    const SizedBox(height: 18),
                    Center(
                      child: ex.mode == ExerciseMode.reps && !isPrep && !isRest
                          ? Column(
                              children: [
                                MetricRing(
                                  progress: _currentItem.targetReps > 0
                                      ? _completedReps / _currentItem.targetReps
                                      : 0,
                                  valueText:
                                      '$_completedReps / ${_currentItem.targetReps}',
                                  captionText: isEn ? 'reps' : 'تكرارات',
                                  size: 138,
                                  strokeWidth: 10,
                                ),
                                const SizedBox(height: 12),
                                Wrap(
                                  spacing: 10,
                                  children: [
                                    TactileButton(
                                      label: isEn ? 'Log 1 Rep' : 'سجّلي تكراراً',
                                      icon: Icons.add_rounded,
                                      expand: false,
                                      onPressed: () {
                                        ref
                                            .read(audioCueServiceProvider)
                                            .playTick();
                                        if (_completedReps + 1 >=
                                            _currentItem.targetReps) {
                                          _completeCurrentExercise();
                                        } else {
                                          setState(() => _completedReps++);
                                        }
                                      },
                                    ),
                                    TactileButton(
                                      label: isEn ? 'Finished' : 'أنهيتُها',
                                      isPrimary: false,
                                      expand: false,
                                      onPressed: _completeCurrentExercise,
                                    ),
                                  ],
                                ),
                              ],
                            )
                          : MetricRing(
                              progress: progress,
                              valueText: isPrep
                                  ? '$_remainingSeconds'
                                  : ArabicUtils.formatTimer(_remainingSeconds),
                              captionText: isPrep
                                  ? (isEn ? 'Ready' : 'استعدي')
                                  : isRest
                                      ? (isEn ? 'Rest' : 'راحة')
                                      : (ex.mode == ExerciseMode.kegelInterval
                                            ? (_kegelContracting
                                                  ? l10n.kegelContractCue
                                                  : l10n.kegelRelaxCue)
                                            : (isEn ? 'Left' : 'متبقٍ')),
                              size: 138,
                              strokeWidth: 10,
                              color: isRest ||
                                      (ex.mode == ExerciseMode.kegelInterval &&
                                          _kegelContracting)
                                  ? p.clay
                                  : p.primary,
                            ),
                    ),
                    if (!isRest && !isPrep && ex.stepsAr.isNotEmpty) ...[
                      const SizedBox(height: 14),
                      Text(
                        ex.stepsAr.first,
                        style: text.bodyMedium?.copyWith(color: p.muted),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                decoration: BoxDecoration(
                  color: p.surface,
                  border: Border(top: BorderSide(color: p.rule)),
                ),
                child: isRest
                    ? Row(
                        children: [
                          Expanded(
                            child: TactileButton(
                              label: isEn ? '+15s rest' : '+15 ث راحة',
                              isPrimary: false,
                              onPressed: () => setState(() {
                                _remainingSeconds += 15;
                                _totalStageSeconds += 15;
                              }),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: TactileButton(
                              label: l10n.skipRest,
                              icon: Icons.skip_next_rounded,
                              onPressed: _advanceToNextExercise,
                            ),
                          ),
                        ],
                      )
                    : Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                flex: 2,
                                child: TactileButton(
                                  label: _paused
                                      ? (isEn ? 'Resume' : 'متابعة')
                                      : l10n.pause,
                                  icon: _paused
                                      ? Icons.play_arrow_rounded
                                      : Icons.pause_rounded,
                                  onPressed: () =>
                                      setState(() => _paused = !_paused),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: TactileButton(
                                  label: l10n.skip,
                                  isPrimary: false,
                                  onPressed: _skipCurrentExercise,
                                ),
                              ),
                            ],
                          ),
                          if (!isPrep) ...[
                            const SizedBox(height: 8),
                            SizedBox(
                              height: 44,
                              width: double.infinity,
                              child: TextButton.icon(
                                onPressed: _lowerIntensityMidWorkout,
                                icon: Icon(
                                  Icons.tune_rounded,
                                  size: 18,
                                  color: p.primaryDeep,
                                ),
                                label: Text(
                                  isEn
                                      ? 'Ease intensity or swap gentler move'
                                      : 'تخفيف الشدة أو اختيار بديل أخف',
                                  style: text.labelLarge?.copyWith(
                                    color: p.primaryDeep,
                                    fontSize: 13.5,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCompletionView(AppPalette p, TextTheme text, bool isEn) {
    final mins = (_elapsedWorkoutSeconds / 60).ceil().clamp(1, 90);
    return Scaffold(
      backgroundColor: p.paper,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 36, 24, 24),
          children: [
            Center(
              child: Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  color: p.primarySoft,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.check_circle_rounded,
                  color: p.primaryDeep,
                  size: 54,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              isEn
                  ? 'Well Done! Session Complete'
                  : 'أحسنتِ! أنهيتِ جلستكِ بنجاح',
              style: text.headlineMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            Text(
              isEn
                  ? 'Every gentle session supports your comfort and wellbeing.'
                  : 'كل خطوة هادئة تصنع فرقاً كبيراً لراحتكِ وصحة حملكِ.',
              style: text.bodyLarge?.copyWith(color: p.muted),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            SurfaceWell(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _SummaryStat(
                    value: isEn ? '${mins}m' : '$mins د',
                    label: isEn ? 'Duration' : 'المدة',
                  ),
                  Container(width: 1, height: 36, color: p.rule),
                  _SummaryStat(
                    value: '$_exercisesCompleted',
                    label: isEn ? 'Completed' : 'تمارين مكتملة',
                  ),
                  Container(width: 1, height: 36, color: p.rule),
                  _SummaryStat(
                    value: '$_exercisesSkipped',
                    label: isEn ? 'Skipped' : 'تم تخطيها',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            Text(
              isEn
                  ? 'How do you feel after moving?'
                  : 'كيف تشعرين بعد التمرين؟',
              style: text.titleMedium,
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final item in [
                  ('great', isEn ? 'Great & relaxed' : 'ممتازة ومرتاحة'),
                  ('good', isEn ? 'Good' : 'جيدة'),
                  ('tired', isEn ? 'A bit tired' : 'متعبة قليلاً'),
                  ('discomfort', isEn ? 'Felt discomfort' : 'شعرتُ بانزعاج'),
                ])
                  ChoiceChip(
                    label: Text(item.$2),
                    selected: _selectedFeeling == item.$1,
                    onSelected: (_) =>
                        setState(() => _selectedFeeling = item.$1),
                  ),
              ],
            ),
            const SizedBox(height: 18),
            Text(
              isEn
                  ? 'Perceived Effort (Talk Test: 12–14 feels comfortable)'
                  : 'درجة المجهود (اختبار التحدث: 12 إلى 14 مريح)',
              style: text.titleSmall,
            ),
            const SizedBox(height: 8),
            Slider(
              value: _selectedRpe.toDouble(),
              min: 8,
              max: 17,
              divisions: 9,
              label: '$_selectedRpe',
              activeColor: p.primary,
              onChanged: (v) => setState(() => _selectedRpe = v.round()),
            ),
            Center(
              child: Text(
                isEn
                    ? 'Logged effort: $_selectedRpe of 20'
                    : 'المجهود المسجّل: $_selectedRpe من 20',
                style: text.labelMedium?.copyWith(
                  fontFeatures: AppTheme.tabularFeatures,
                ),
              ),
            ),
            const SizedBox(height: 28),
            TactileButton(
              label: isEn
                  ? 'Save Session & Return Home'
                  : 'حفظ الجلسة والعودة للرئيسية',
              icon: Icons.check_rounded,
              onPressed: _saveAndExit,
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryStat extends StatelessWidget {
  const _SummaryStat({required this.value, required this.label});
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Column(
      children: [
        Text(
          value,
          style: text.titleLarge?.copyWith(
            fontFeatures: AppTheme.tabularFeatures,
          ),
        ),
        const SizedBox(height: 2),
        Text(label, style: text.bodySmall),
      ],
    );
  }
}
