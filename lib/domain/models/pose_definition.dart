class JointPoint {
  const JointPoint(this.x, this.y);
  final double x; // Normalized 0..1 within figure canvas
  final double y;

  static JointPoint lerp(JointPoint a, JointPoint b, double t) =>
      JointPoint(a.x + (b.x - a.x) * t, a.y + (b.y - a.y) * t);

  factory JointPoint.fromList(List<dynamic> list) =>
      JointPoint((list[0] as num).toDouble(), (list[1] as num).toDouble());
}

class PoseFrame {
  const PoseFrame({required this.joints});
  final Map<String, JointPoint> joints;

  static PoseFrame lerp(PoseFrame a, PoseFrame b, double t) {
    final result = <String, JointPoint>{};
    for (final key in a.joints.keys) {
      final pa = a.joints[key]!;
      final pb = b.joints[key] ?? pa;
      result[key] = JointPoint.lerp(pa, pb, t);
    }
    return PoseFrame(joints: result);
  }

  factory PoseFrame.fromJson(Map<String, dynamic> json) {
    final map = <String, JointPoint>{};
    json.forEach((key, value) {
      map[key] = JointPoint.fromList(value as List<dynamic>);
    });
    return PoseFrame(joints: map);
  }
}

enum PoseViewOrientation { side, front }

enum PoseProp { none, mat, chair, ball, dumbbells, band, wall, pillow }

class PoseDefinition {
  const PoseDefinition({
    required this.id,
    required this.orientation,
    required this.prop,
    required this.cycleSeconds,
    required this.showBreathingHalo,
    required this.showPelvicRing,
    required this.keyframes,
    this.arrowHint,
    this.propAnchor,
  });

  final String id;
  final PoseViewOrientation orientation;
  final PoseProp prop;
  final double cycleSeconds;
  final bool showBreathingHalo;
  final bool showPelvicRing;
  final List<PoseFrame> keyframes;
  final String? arrowHint; // 'upDown' | 'circle' | 'leftRight' | 'openClose'
  final JointPoint? propAnchor;

  PoseFrame sampleAt(double phase01) {
    if (keyframes.isEmpty) return const PoseFrame(joints: {});
    if (keyframes.length == 1) return keyframes.first;
    final clamped = phase01.clamp(0.0, 1.0);
    // Ping-pong smoothly 0 -> 1 -> 0 across a single cycle
    final pingPong = clamped <= 0.5 ? clamped * 2.0 : (1.0 - clamped) * 2.0;
    // Cubic ease in-out for natural, calm maternal movement
    final eased = pingPong < 0.5
        ? 4 * pingPong * pingPong * pingPong
        : 1 - ((-2 * pingPong + 2) * (-2 * pingPong + 2) * (-2 * pingPong + 2)) / 2;

    final segments = keyframes.length - 1;
    final scaled = eased * segments;
    final index = scaled.floor().clamp(0, segments - 1);
    final localT = (scaled - index).clamp(0.0, 1.0);
    return PoseFrame.lerp(keyframes[index], keyframes[index + 1], localT);
  }

  factory PoseDefinition.fromJson(Map<String, dynamic> json) {
    final orientationStr = json['orientation'] as String? ?? 'side';
    final propStr = json['prop'] as String? ?? 'none';
    return PoseDefinition(
      id: json['id'] as String,
      orientation: orientationStr == 'front'
          ? PoseViewOrientation.front
          : PoseViewOrientation.side,
      prop: PoseProp.values.firstWhere(
        (p) => p.name == propStr,
        orElse: () => PoseProp.none,
      ),
      cycleSeconds: (json['cycleSeconds'] as num?)?.toDouble() ?? 4.0,
      showBreathingHalo: json['showBreathingHalo'] as bool? ?? false,
      showPelvicRing: json['showPelvicRing'] as bool? ?? false,
      arrowHint: json['arrowHint'] as String?,
      propAnchor: json['propAnchor'] != null
          ? JointPoint.fromList(json['propAnchor'] as List<dynamic>)
          : null,
      keyframes: (json['keyframes'] as List<dynamic>)
          .map((k) => PoseFrame.fromJson(k as Map<String, dynamic>))
          .toList(),
    );
  }
}
