import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';

import '../../../app_providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../domain/models/exercise.dart';
import '../../../domain/models/pose_definition.dart';
import '../../../features/workout_player/widgets/procedural_pose_painter.dart';

/// Unified offline media facade supporting our first-party parametric 2D pose
/// engine by default, with an optional drop-in Lottie asset adapter.
class ExerciseMediaView extends ConsumerStatefulWidget {
  const ExerciseMediaView({
    super.key,
    required this.exercise,
    required this.bellyScale,
    this.isPlaying = true,
    this.breathingProgress,
    this.kegelContractProgress,
    this.height = 240,
  });

  final Exercise exercise;
  final double bellyScale;
  final bool isPlaying;
  final double? breathingProgress;
  final double? kegelContractProgress;
  final double height;

  @override
  ConsumerState<ExerciseMediaView> createState() => _ExerciseMediaViewState();
}

class _ExerciseMediaViewState extends ConsumerState<ExerciseMediaView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 4200),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncPlayback();
  }

  @override
  void didUpdateWidget(covariant ExerciseMediaView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isPlaying != widget.isPlaying ||
        oldWidget.exercise.poseId != widget.exercise.poseId) {
      _syncPlayback();
    }
  }

  void _syncPlayback() {
    final reduceMotion = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    if (!widget.isPlaying || reduceMotion) {
      _controller.stop();
      if (reduceMotion) _controller.value = 0.25;
    } else {
      if (!_controller.isAnimating) {
        _controller.repeat();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final lottiePath = widget.exercise.lottieAssetPath;

    if (lottiePath != null && lottiePath.isNotEmpty) {
      return Container(
        height: widget.height,
        decoration: BoxDecoration(
          color: palette.paperAlt,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Lottie.asset(
          lottiePath,
          animate: widget.isPlaying &&
              !(MediaQuery.maybeOf(context)?.disableAnimations ?? false),
          repeat: true,
          fit: BoxFit.contain,
        ),
      );
    }

    final posesAsync = ref.watch(poseLibraryProvider);
    return Container(
      height: widget.height,
      width: double.infinity,
      decoration: BoxDecoration(
        color: palette.paperAlt,
        borderRadius: BorderRadius.circular(20),
      ),
      child: posesAsync.when(
        loading: () => Center(
          child: SizedBox(
            width: 28,
            height: 28,
            child: CircularProgressIndicator(
              strokeWidth: 2.5,
              color: palette.primary,
            ),
          ),
        ),
        error: (_, __) => Center(
          child: Icon(
            Icons.self_improvement_rounded,
            size: 56,
            color: palette.primary,
          ),
        ),
        data: (poses) {
          final pose = poses[widget.exercise.poseId] ??
              poses['seated_breathing'] ??
              _fallbackPose;
          final targetMs = (pose.cycleSeconds * 1000).round().clamp(1800, 7000);
          if (_controller.duration?.inMilliseconds != targetMs) {
            _controller.duration = Duration(milliseconds: targetMs);
            if (widget.isPlaying &&
                !(MediaQuery.maybeOf(context)?.disableAnimations ?? false)) {
              _controller.repeat();
            }
          }

          final isEn = ref.watch(isEnglishProvider);
          return Semantics(
            label: isEn
                ? 'Animated illustration for ${widget.exercise.nameAr}'
                : 'رسم توضيحي متحرك لتمرين ${widget.exercise.nameAr}',
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, _) {
                return CustomPaint(
                  painter: ProceduralPosePainter(
                    pose: pose,
                    phase01: _controller.value,
                    bellyScale: widget.bellyScale,
                    palette: palette,
                    breathingProgress: widget.breathingProgress,
                    kegelContractProgress: widget.kegelContractProgress,
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }

  static const PoseDefinition _fallbackPose = PoseDefinition(
    id: 'fallback',
    orientation: PoseViewOrientation.side,
    prop: PoseProp.none,
    cycleSeconds: 4.5,
    showBreathingHalo: true,
    showPelvicRing: false,
    keyframes: [],
  );
}
