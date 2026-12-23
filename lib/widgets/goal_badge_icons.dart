import 'package:flutter/material.dart';
import '../theme/flo_theme.dart';
import 'flori_mascot.dart';

enum FloGoalType {
  getPregnant,
  alreadyPregnant,
  trackPeriod,
  chargeWellBeing,
  manageWeight,
  enhanceSexLife,
  decodeDischarge,
  exploreContraception,
}

/// Circular pastel icon badges matching the 2x4 grid on
/// "What can we help you do?" (Image C, Screens 3 & 4).
class GoalBadgeIcon extends StatelessWidget {
  const GoalBadgeIcon({
    super.key,
    required this.type,
    this.size = 56,
  });

  final FloGoalType type;
  final double size;

  @override
  Widget build(BuildContext context) {
    final bgColor = switch (type) {
      FloGoalType.getPregnant => const Color(0xFFEDE2F5),
      FloGoalType.alreadyPregnant => const Color(0xFFFBE1DF),
      FloGoalType.trackPeriod => const Color(0xFFDDEDF8),
      FloGoalType.chargeWellBeing => const Color(0xFFE3F2FA),
      FloGoalType.manageWeight => const Color(0xFFDCEEE9),
      FloGoalType.enhanceSexLife => const Color(0xFFEFE1F0),
      FloGoalType.decodeDischarge => const Color(0xFFEDE2F2),
      FloGoalType.exploreContraception => const Color(0xFFF9DEE9),
    };

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: bgColor,
      ),
      alignment: Alignment.center,
      child: switch (type) {
        FloGoalType.chargeWellBeing => FloriMascot(
            pose: FloriPose.cheering,
            height: size * 0.80,
            showFeather: false,
          ),
        _ => CustomPaint(
            size: Size(size * 0.68, size * 0.68),
            painter: _GoalGlyphPainter(type: type),
          ),
      },
    );
  }
}

class _GoalGlyphPainter extends CustomPainter {
  const _GoalGlyphPainter({required this.type});

  final FloGoalType type;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    switch (type) {
      case FloGoalType.getPregnant:
        // Diagonal pink pregnancy test stick
        canvas.save();
        canvas.translate(w * 0.5, h * 0.5);
        canvas.rotate(-0.62);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(center: Offset.zero, width: w * 0.96, height: h * 0.24),
            Radius.circular(h * 0.12),
          ),
          Paint()..color = FloColors.primaryPink,
        );
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(
              center: Offset(-w * 0.18, 0),
              width: w * 0.34,
              height: h * 0.16,
            ),
            const Radius.circular(3),
          ),
          Paint()..color = Colors.white,
        );
        // Two pink lines
        canvas.drawRect(
          Rect.fromLTWH(-w * 0.26, -h * 0.055, 2.2, h * 0.11),
          Paint()..color = FloColors.primaryPink,
        );
        canvas.drawRect(
          Rect.fromLTWH(-w * 0.18, -h * 0.055, 2.2, h * 0.11),
          Paint()..color = FloColors.primaryPink,
        );
        canvas.restore();

      case FloGoalType.alreadyPregnant:
        // Soft fetus silhouette inside womb
        final p = Paint()..color = const Color(0xFFE7B8A8);
        canvas.drawCircle(Offset(w * 0.56, h * 0.34), w * 0.18, p);
        canvas.drawOval(
          Rect.fromCenter(
            center: Offset(w * 0.44, h * 0.60),
            width: w * 0.36,
            height: h * 0.46,
          ),
          p,
        );

      case FloGoalType.trackPeriod:
        // Cute calendar card with pink dot row
        final rect = RRect.fromRectAndRadius(
          Rect.fromLTWH(w * 0.06, h * 0.16, w * 0.88, h * 0.72),
          const Radius.circular(5),
        );
        canvas.drawRRect(rect, Paint()..color = Colors.white);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(w * 0.06, h * 0.16, w * 0.88, h * 0.24),
            const Radius.circular(5),
          ),
          Paint()..color = const Color(0xFF9ECAE8),
        );
        final dot = Paint()..color = FloColors.primaryPink;
        for (var i = 0; i < 4; i++) {
          canvas.drawCircle(
            Offset(w * (0.24 + i * 0.17), h * 0.62),
            w * 0.052,
            dot,
          );
        }

      case FloGoalType.manageWeight:
        // Teal bathroom scale
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(w * 0.12, h * 0.14, w * 0.76, h * 0.72),
            const Radius.circular(7),
          ),
          Paint()..color = const Color(0xFF4F8186),
        );
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(
              center: Offset(w * 0.5, h * 0.34),
              width: w * 0.40,
              height: h * 0.18,
            ),
            const Radius.circular(4),
          ),
          Paint()..color = Colors.white,
        );
        canvas.drawLine(
          Offset(w * 0.5, h * 0.38),
          Offset(w * 0.56, h * 0.28),
          Paint()
            ..color = const Color(0xFF2B4B4E)
            ..strokeWidth = 2,
        );

      case FloGoalType.enhanceSexLife:
        // Romantic silhouette / heart glow
        final heart = Path()
          ..moveTo(w * 0.5, h * 0.82)
          ..cubicTo(w * 0.06, h * 0.52, w * 0.10, h * 0.16, w * 0.36, h * 0.22)
          ..cubicTo(w * 0.46, h * 0.24, w * 0.5, h * 0.32, w * 0.5, h * 0.36)
          ..cubicTo(w * 0.5, h * 0.32, w * 0.54, h * 0.24, w * 0.64, h * 0.22)
          ..cubicTo(w * 0.90, h * 0.16, w * 0.94, h * 0.52, w * 0.5, h * 0.82)
          ..close();
        canvas.drawPath(heart, Paint()..color = const Color(0xFFC56C86));

      case FloGoalType.decodeDischarge:
        // Green briefs with white discharge droplet
        final brief = Path()
          ..moveTo(w * 0.14, h * 0.24)
          ..lineTo(w * 0.86, h * 0.24)
          ..lineTo(w * 0.62, h * 0.78)
          ..lineTo(w * 0.38, h * 0.78)
          ..close();
        canvas.drawPath(brief, Paint()..color = const Color(0xFF69A86D));
        canvas.drawCircle(
          Offset(w * 0.5, h * 0.52),
          w * 0.10,
          Paint()..color = Colors.white,
        );

      case FloGoalType.exploreContraception:
        // Diagonal blue pill blister pack
        canvas.save();
        canvas.translate(w * 0.5, h * 0.5);
        canvas.rotate(-0.35);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(center: Offset.zero, width: w * 0.82, height: h * 0.42),
            const Radius.circular(6),
          ),
          Paint()..color = const Color(0xFFA2C4E8),
        );
        final pill = Paint()..color = Colors.white;
        for (var row = 0; row < 2; row++) {
          for (var col = 0; col < 4; col++) {
            canvas.drawCircle(
              Offset(-w * 0.26 + col * w * 0.17, -h * 0.08 + row * h * 0.16),
              w * 0.055,
              pill,
            );
          }
        }
        canvas.restore();

      case FloGoalType.chargeWellBeing:
        break;
    }
  }

  @override
  bool shouldRepaint(covariant _GoalGlyphPainter oldDelegate) {
    return oldDelegate.type != type;
  }
}
