import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../domain/models/pose_definition.dart';

/// 100% original, culturally modest 2D articulated maternal figure painter.
/// Adapts torso belly curve dynamically to [bellyScale] (0.0 -> 1.0) and
/// synchronizes breathing halo & pelvic floor ring to workout phase.
class ProceduralPosePainter extends CustomPainter {
  ProceduralPosePainter({
    required this.pose,
    required this.phase01,
    required this.bellyScale,
    required this.palette,
    this.breathingProgress, // 0..1 inhale expansion
    this.kegelContractProgress, // 0=relaxed, 1=contracted
    this.mirrorHorizontal = false,
  });

  final PoseDefinition pose;
  final double phase01;
  final double bellyScale;
  final AppPalette palette;
  final double? breathingProgress;
  final double? kegelContractProgress;
  final bool mirrorHorizontal;

  @override
  void paint(Canvas canvas, Size size) {
    final frame = pose.sampleAt(phase01);
    if (frame.joints.isEmpty) return;

    canvas.save();
    if (mirrorHorizontal) {
      canvas.translate(size.width, 0);
      canvas.scale(-1, 1);
    }

    // Subtle square-ish centered coordinate box preserving proportions
    final side = math.min(size.width, size.height);
    final dx = (size.width - side) / 2;
    final dy = (size.height - side) / 2;
    Offset pt(JointPoint p) => Offset(dx + p.x * side, dy + p.y * side);
    Offset? opt(String key) {
      final jp = frame.joints[key];
      return jp == null ? null : pt(jp);
    }

    // Floor horizon hairline
    final floorY = dy + 0.89 * side;
    final floorPaint = Paint()
      ..color = palette.rule
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(dx + 0.08 * side, floorY),
      Offset(dx + 0.92 * side, floorY),
      floorPaint,
    );

    // Optional breathing halo behind figure
    if (pose.showBreathingHalo) {
      final b = breathingProgress ?? (0.5 - 0.5 * math.cos(phase01 * 2 * math.pi));
      final head = opt('head');
      final shoulder = opt('shoulder') ?? opt('shoulderL');
      final center = shoulder != null
          ? Offset(size.width * 0.5, (head?.dy ?? shoulder.dy) * 0.55 + shoulder.dy * 0.45)
          : Offset(size.width * 0.5, size.height * 0.40);
      final baseR = side * (0.20 + b * 0.08);
      final haloPaint = Paint()
        ..color = palette.primarySoft.withValues(alpha: 0.72)
        ..style = PaintingStyle.fill;
      canvas.drawCircle(center, baseR, haloPaint);
      final ringPaint = Paint()
        ..color = palette.primary.withValues(alpha: 0.22 + b * 0.22)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5;
      canvas.drawCircle(center, baseR * 1.12, ringPaint);
    }

    // Draw background props
    _drawPropBehind(canvas, dx, dy, side, floorY);

    final skinColor = const Color(0xFFD5A589);
    final hairColor = palette.ink;
    final tunicColor = palette.primary;
    final tunicFarColor = palette.primaryDeep;
    final pantColor = palette.inkSecondary;
    final pantFarColor = palette.ink.withValues(alpha: 0.55);

    final strokeScale = side / 240.0;
    final limbW = 14.0 * strokeScale;
    final armW = 11.5 * strokeScale;

    void drawLimb(Offset a, Offset b, Color color, double width) {
      canvas.drawLine(
        a,
        b,
        Paint()
          ..color = color
          ..strokeWidth = width
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
    }

    if (pose.orientation == PoseViewOrientation.front) {
      _paintFrontFigure(
        canvas,
        opt,
        side,
        strokeScale,
        skinColor,
        hairColor,
        tunicColor,
        pantColor,
        limbW,
        armW,
        drawLimb,
      );
    } else {
      _paintSideFigure(
        canvas,
        opt,
        side,
        strokeScale,
        skinColor,
        hairColor,
        tunicColor,
        tunicFarColor,
        pantColor,
        pantFarColor,
        limbW,
        armW,
        drawLimb,
      );
    }

    // Draw foreground prop accessories (dumbbells / band)
    _drawPropOverlay(canvas, opt, side, strokeScale);

    // Optional Kegel / pelvic floor indicator ring
    if (pose.showPelvicRing) {
      final k = kegelContractProgress ?? (0.5 - 0.5 * math.cos(phase01 * 2 * math.pi));
      final hip = opt('hip') ??
          (opt('hipL') != null && opt('hipR') != null
              ? Offset(
                  (opt('hipL')!.dx + opt('hipR')!.dx) / 2,
                  (opt('hipL')!.dy + opt('hipR')!.dy) / 2,
                )
              : Offset(dx + 0.5 * side, dy + 0.62 * side));
      final ringCenter = Offset(hip.dx, hip.dy + 0.04 * side);
      final ringR = side * (0.068 - k * 0.022);
      canvas.drawCircle(
        ringCenter,
        ringR,
        Paint()
          ..color = palette.clay.withValues(alpha: 0.24 + k * 0.25)
          ..style = PaintingStyle.fill,
      );
      canvas.drawCircle(
        ringCenter,
        ringR,
        Paint()
          ..color = palette.clay
          ..style = PaintingStyle.stroke
          ..strokeWidth = (2.2 + k * 1.4) * strokeScale,
      );
    }

    // Subtle directional hint glyph
    if (pose.arrowHint != null) {
      _drawArrowHint(canvas, dx, dy, side, strokeScale);
    }

    canvas.restore();
  }

  void _paintSideFigure(
    Canvas canvas,
    Offset? Function(String) opt,
    double side,
    double strokeScale,
    Color skinColor,
    Color hairColor,
    Color tunicColor,
    Color tunicFarColor,
    Color pantColor,
    Color pantFarColor,
    double limbW,
    double armW,
    void Function(Offset, Offset, Color, double) drawLimb,
  ) {
    final head = opt('head');
    final neck = opt('neck');
    final shoulder = opt('shoulder');
    final hip = opt('hip');
    final knee = opt('knee');
    final ankle = opt('ankle');
    final toe = opt('toe');
    final elbow = opt('elbow');
    final hand = opt('hand');
    if (head == null || shoulder == null || hip == null) return;

    // Far leg
    final kneeFar = opt('kneeFar');
    final ankleFar = opt('ankleFar');
    final toeFar = opt('toeFar');
    if (kneeFar != null && ankleFar != null) {
      drawLimb(hip, kneeFar, pantFarColor, limbW * 0.94);
      drawLimb(kneeFar, ankleFar, pantFarColor, limbW * 0.86);
      if (toeFar != null) {
        drawLimb(ankleFar, toeFar, pantFarColor, limbW * 0.62);
      }
    }

    // Far arm
    final elbowFar = opt('elbowFar');
    final handFar = opt('handFar');
    if (elbowFar != null && handFar != null) {
      drawLimb(shoulder, elbowFar, tunicFarColor, armW * 0.92);
      drawLimb(elbowFar, handFar, skinColor, armW * 0.78);
    }

    // Modest tunic torso with dynamic pregnancy bump
    final torsoVec = hip - shoulder;
    final torsoLen = torsoVec.distance.clamp(1.0, side);
    final dir = torsoVec / torsoLen;
    // Outward normal facing left (figure's front when facing left)
    Offset frontNormal = Offset(-dir.dy, dir.dx);
    // For upright figures facing left, normal pointing left has negative dx
    if (frontNormal.dx > 0 && dir.dy.abs() > dir.dx.abs()) {
      frontNormal = -frontNormal;
    }
    // For quadruped / child_pose / side_rest horizontal torsos, belly curves downward (+dy)
    if (dir.dx.abs() >= dir.dy.abs() && frontNormal.dy < 0) {
      frontNormal = -frontNormal;
    }

    final isSupineBridge = pose.id == 'glute_bridge';
    if (isSupineBridge) {
      frontNormal = Offset(0, -1);
    }

    final bumpAmount = (0.015 + bellyScale * 0.085) * side;
    final halfWidth = 14.5 * strokeScale;
    final backNormal = -frontNormal;

    final path = Path()
      ..moveTo(
        shoulder.dx + backNormal.dx * halfWidth * 0.85,
        shoulder.dy + backNormal.dy * halfWidth * 0.85,
      )
      ..lineTo(
        hip.dx + backNormal.dx * halfWidth,
        hip.dy + backNormal.dy * halfWidth,
      )
      ..lineTo(
        hip.dx + frontNormal.dx * (halfWidth + bumpAmount * 0.35),
        hip.dy + frontNormal.dy * (halfWidth + bumpAmount * 0.35),
      )
      ..quadraticBezierTo(
        (shoulder.dx + hip.dx) * 0.52 + frontNormal.dx * (halfWidth + bumpAmount * 1.45),
        (shoulder.dy + hip.dy) * 0.52 + frontNormal.dy * (halfWidth + bumpAmount * 1.45),
        shoulder.dx + frontNormal.dx * halfWidth * 0.85,
        shoulder.dy + frontNormal.dy * halfWidth * 0.85,
      )
      ..close();

    canvas.drawPath(path, Paint()..color = tunicColor);
    // Subtle tunic hem accent
    canvas.drawLine(
      hip + backNormal * (halfWidth * 0.9),
      hip + frontNormal * (halfWidth + bumpAmount * 0.30),
      Paint()
        ..color = palette.primaryDeep.withValues(alpha: 0.45)
        ..strokeWidth = 3.0 * strokeScale
        ..strokeCap = StrokeCap.round,
    );

    // Near leg
    if (knee != null && ankle != null) {
      drawLimb(hip, knee, pantColor, limbW);
      drawLimb(knee, ankle, pantColor, limbW * 0.88);
      if (toe != null) {
        drawLimb(ankle, toe, pantColor, limbW * 0.66);
      }
    }

    // Neck & head with neat bun
    if (neck != null) {
      drawLimb(shoulder, neck, skinColor, armW * 0.95);
    }
    final headR = 16.0 * strokeScale;
    canvas.drawCircle(head, headR, Paint()..color = skinColor);
    // Hair cap + neat low bun (modest clean silhouette)
    canvas.drawArc(
      Rect.fromCircle(center: head, radius: headR * 1.04),
      -math.pi * 0.95,
      math.pi * 1.08,
      true,
      Paint()..color = hairColor,
    );
    canvas.drawCircle(
      Offset(head.dx + headR * 0.92, head.dy - headR * 0.12),
      headR * 0.44,
      Paint()..color = hairColor,
    );

    // Near arm
    if (elbow != null && hand != null) {
      drawLimb(shoulder, elbow, tunicColor, armW);
      drawLimb(elbow, hand, skinColor, armW * 0.82);
      canvas.drawCircle(hand, armW * 0.46, Paint()..color = skinColor);
    }
  }

  void _paintFrontFigure(
    Canvas canvas,
    Offset? Function(String) opt,
    double side,
    double strokeScale,
    Color skinColor,
    Color hairColor,
    Color tunicColor,
    Color pantColor,
    double limbW,
    double armW,
    void Function(Offset, Offset, Color, double) drawLimb,
  ) {
    final head = opt('head');
    final neck = opt('neck');
    final sL = opt('shoulderL');
    final sR = opt('shoulderR');
    final hL = opt('hipL');
    final hR = opt('hipR');
    if (head == null || sL == null || sR == null || hL == null || hR == null) {
      return;
    }

    // Legs
    final kL = opt('kneeL');
    final aL = opt('ankleL');
    final kR = opt('kneeR');
    final aR = opt('ankleR');
    if (kL != null && aL != null) {
      drawLimb(hL, kL, pantColor, limbW);
      drawLimb(kL, aL, pantColor, limbW * 0.86);
      canvas.drawCircle(aL, limbW * 0.42, Paint()..color = pantColor);
    }
    if (kR != null && aR != null) {
      drawLimb(hR, kR, pantColor, limbW);
      drawLimb(kR, aR, pantColor, limbW * 0.86);
      canvas.drawCircle(aR, limbW * 0.42, Paint()..color = pantColor);
    }

    // Rounded maternity tunic body
    final bellyExtra = bellyScale * 0.036 * side;
    final bodyPath = Path()
      ..moveTo(sL.dx, sL.dy)
      ..lineTo(sR.dx, sR.dy)
      ..quadraticBezierTo(
        hR.dx + bellyExtra,
        (sR.dy + hR.dy) * 0.56,
        hR.dx + bellyExtra * 0.4,
        hR.dy + 4 * strokeScale,
      )
      ..quadraticBezierTo(
        (hL.dx + hR.dx) * 0.5,
        hL.dy + 12 * strokeScale + bellyExtra * 0.35,
        hL.dx - bellyExtra * 0.4,
        hL.dy + 4 * strokeScale,
      )
      ..quadraticBezierTo(
        hL.dx - bellyExtra,
        (sL.dy + hL.dy) * 0.56,
        sL.dx,
        sL.dy,
      )
      ..close();
    canvas.drawPath(bodyPath, Paint()..color = tunicColor);

    // Subtle belly highlight circle indicating pregnancy stage gracefully
    if (bellyScale > 0.15) {
      final bellyCenter = Offset(
        (hL.dx + hR.dx) / 2,
        (sL.dy + hL.dy) * 0.56,
      );
      canvas.drawOval(
        Rect.fromCenter(
          center: bellyCenter,
          width: (hR.dx - hL.dx) * (0.95 + bellyScale * 0.42),
          height: (hL.dy - sL.dy) * (0.58 + bellyScale * 0.16),
        ),
        Paint()..color = palette.primarySoft.withValues(alpha: 0.24),
      );
    }

    // Neck + head
    if (neck != null) {
      drawLimb(
        Offset((sL.dx + sR.dx) / 2, (sL.dy + sR.dy) / 2),
        neck,
        skinColor,
        armW * 0.96,
      );
    }
    final headR = 16.0 * strokeScale;
    canvas.drawCircle(
      Offset(head.dx, head.dy - headR * 0.65),
      headR * 0.48,
      Paint()..color = hairColor,
    );
    canvas.drawCircle(head, headR, Paint()..color = skinColor);
    canvas.drawArc(
      Rect.fromCircle(center: head, radius: headR * 1.03),
      math.pi * 0.98,
      math.pi * 1.04,
      true,
      Paint()..color = hairColor,
    );

    // Arms
    final eL = opt('elbowL');
    final handL = opt('handL');
    final eR = opt('elbowR');
    final handR = opt('handR');
    if (eL != null && handL != null) {
      drawLimb(sL, eL, tunicColor, armW);
      drawLimb(eL, handL, skinColor, armW * 0.80);
      canvas.drawCircle(handL, armW * 0.44, Paint()..color = skinColor);
    }
    if (eR != null && handR != null) {
      drawLimb(sR, eR, tunicColor, armW);
      drawLimb(eR, handR, skinColor, armW * 0.80);
      canvas.drawCircle(handR, armW * 0.44, Paint()..color = skinColor);
    }
  }

  void _drawPropBehind(
    Canvas canvas,
    double dx,
    double dy,
    double side,
    double floorY,
  ) {
    final propColor = palette.muted.withValues(alpha: 0.34);
    final anchor = pose.propAnchor ?? const JointPoint(0.5, 0.65);
    final ax = dx + anchor.x * side;
    final ay = dy + anchor.y * side;

    switch (pose.prop) {
      case PoseProp.mat:
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(dx + 0.12 * side, floorY - 0.025 * side, 0.76 * side, 0.028 * side),
            Radius.circular(0.014 * side),
          ),
          Paint()..color = palette.primary.withValues(alpha: 0.25),
        );
      case PoseProp.chair:
        final chairPaint = Paint()
          ..color = propColor
          ..strokeWidth = 0.022 * side
          ..strokeCap = StrokeCap.round;
        if (pose.orientation == PoseViewOrientation.front) {
          canvas.drawRRect(
            RRect.fromRectAndRadius(
              Rect.fromCenter(center: Offset(ax, ay - 0.12 * side), width: 0.28 * side, height: 0.22 * side),
              Radius.circular(0.02 * side),
            ),
            Paint()..color = palette.rule.withValues(alpha: 0.7),
          );
          canvas.drawLine(Offset(ax - 0.15 * side, ay), Offset(ax + 0.15 * side, ay), chairPaint);
          canvas.drawLine(Offset(ax - 0.12 * side, ay), Offset(ax - 0.12 * side, floorY), chairPaint);
          canvas.drawLine(Offset(ax + 0.12 * side, ay), Offset(ax + 0.12 * side, floorY), chairPaint);
        } else {
          // Side view chair facing figure
          final facingBackOnLeft = anchor.x < 0.4;
          final backX = facingBackOnLeft ? ax - 0.06 * side : ax + 0.09 * side;
          final frontX = facingBackOnLeft ? ax + 0.06 * side : ax - 0.09 * side;
          canvas.drawLine(Offset(backX, ay - 0.19 * side), Offset(backX, floorY), chairPaint);
          canvas.drawLine(Offset(frontX, ay), Offset(frontX, floorY), chairPaint);
          canvas.drawLine(Offset(backX, ay), Offset(frontX, ay), chairPaint);
        }
      case PoseProp.ball:
        final r = 0.145 * side;
        final ballCenter = Offset(ax, math.min(ay, floorY - r));
        canvas.drawCircle(
          ballCenter,
          r,
          Paint()..color = palette.claySoft,
        );
        canvas.drawCircle(
          ballCenter,
          r,
          Paint()
            ..color = palette.clay.withValues(alpha: 0.55)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 0.012 * side,
        );
      case PoseProp.wall:
        final wx = dx + anchor.x * side;
        canvas.drawLine(
          Offset(wx, dy + 0.08 * side),
          Offset(wx, floorY),
          Paint()
            ..color = palette.muted.withValues(alpha: 0.36)
            ..strokeWidth = 0.028 * side
            ..strokeCap = StrokeCap.round,
        );
      case PoseProp.pillow:
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(dx + 0.12 * side, floorY - 0.025 * side, 0.76 * side, 0.028 * side),
            Radius.circular(0.014 * side),
          ),
          Paint()..color = palette.primary.withValues(alpha: 0.25),
        );
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(center: Offset(ax, ay), width: 0.16 * side, height: 0.085 * side),
            Radius.circular(0.04 * side),
          ),
          Paint()..color = palette.claySoft,
        );
      case PoseProp.none:
      case PoseProp.dumbbells:
      case PoseProp.band:
        break;
    }
  }

  void _drawPropOverlay(
    Canvas canvas,
    Offset? Function(String) opt,
    double side,
    double strokeScale,
  ) {
    if (pose.prop == PoseProp.dumbbells) {
      final dbPaint = Paint()
        ..color = palette.clay
        ..strokeCap = StrokeCap.round
        ..strokeWidth = 6.5 * strokeScale;
      for (final key in ['hand', 'handL', 'handR']) {
        final h = opt(key);
        if (h != null) {
          canvas.drawLine(
            Offset(h.dx - 7 * strokeScale, h.dy),
            Offset(h.dx + 7 * strokeScale, h.dy),
            dbPaint,
          );
        }
      }
    } else if (pose.prop == PoseProp.band) {
      final hand = opt('hand');
      final anchor = pose.id == 'seated_chest_press'
          ? (opt('shoulder') ?? hand)
          : Offset(hand?.dx ?? 0, (hand?.dy ?? 0) + 0.02 * side);
      if (hand != null && anchor != null) {
        final bandOrigin = pose.id == 'seated_chest_press'
            ? anchor
            : Offset(hand.dx - 0.14 * side, hand.dy);
        canvas.drawLine(
          bandOrigin,
          hand,
          Paint()
            ..color = palette.clay.withValues(alpha: 0.85)
            ..strokeWidth = 3.2 * strokeScale
            ..strokeCap = StrokeCap.round,
        );
      }
    }
  }

  void _drawArrowHint(
    Canvas canvas,
    double dx,
    double dy,
    double side,
    double strokeScale,
  ) {
    final p = Paint()
      ..color = palette.clay.withValues(alpha: 0.55)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6 * strokeScale
      ..strokeCap = StrokeCap.round;

    if (pose.arrowHint == 'circle') {
      final rect = Rect.fromCenter(
        center: Offset(dx + 0.5 * side, dy + 0.14 * side),
        width: 0.11 * side,
        height: 0.11 * side,
      );
      canvas.drawArc(rect, -math.pi * 0.8, math.pi * 1.4, false, p);
    } else if (pose.arrowHint == 'leftRight') {
      final y = dy + 0.15 * side;
      canvas.drawLine(
        Offset(dx + 0.36 * side, y),
        Offset(dx + 0.64 * side, y),
        p,
      );
    }
  }

  @override
  bool shouldRepaint(covariant ProceduralPosePainter oldDelegate) {
    return oldDelegate.phase01 != phase01 ||
        oldDelegate.bellyScale != bellyScale ||
        oldDelegate.pose.id != pose.id ||
        oldDelegate.breathingProgress != breathingProgress ||
        oldDelegate.kegelContractProgress != kegelContractProgress ||
        oldDelegate.palette != palette;
  }
}
