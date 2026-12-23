import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';
import 'flori_chat_screen.dart';

/// Matches Batch 7 Image 3, Screen 4:
/// Low Well-Being Battery detail view ("41%"), energy line chart (49→47→45→41),
/// "Feeling tired? Your period symptoms may play a part", Today's symptoms & Sleep score.
class BatteryDetailScreen extends StatelessWidget {
  const BatteryDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: const Color(0xFFFCEEF2),
        body: SafeArea(
          child: Column(
            children: [
              // Top bar: Close + Chat/Battery toggle pill
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 6, 16, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.white.withValues(alpha: 0.75),
                      ),
                      icon: const Icon(
                        Icons.close_rounded,
                        color: FloColors.textPrimary,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const FloriChatScreen(),
                        ),
                      ),
                      style: TextButton.styleFrom(
                        backgroundColor: Colors.white.withValues(alpha: 0.85),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                      icon: const Icon(
                        Icons.chat_bubble_outline_rounded,
                        size: 16,
                        color: FloColors.primaryPink,
                      ),
                      label: const Text(
                        'Chat with Flori',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: FloColors.textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    children: [
                      const SizedBox(height: 12),
                      // 41% low battery mascot illustration
                      SizedBox(
                        height: 130,
                        child: CustomPaint(
                          size: const Size(120, 130),
                          painter: _LowBatteryPainter(),
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Mini energy trend line (49 -> 47 -> 45 -> 41)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: SizedBox(
                          height: 68,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: const [
                              _EnergyPoint('S', '19', '49'),
                              _EnergyPoint('S', '20', '47'),
                              _EnergyPoint('M', '21', '45'),
                              _EnergyPoint('TODAY', '22', '41', active: true),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      const Text(
                        'Cycle day 19 • Period',
                        style: TextStyle(
                          fontSize: 13,
                          color: FloColors.textMuted,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 26),
                        child: Text(
                          'Feeling tired? Your period\nsymptoms may play a part',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 21,
                            fontWeight: FontWeight.w800,
                            color: FloColors.textPrimary,
                            letterSpacing: -0.4,
                            height: 1.24,
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Today's symptoms card
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 16),
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: FloColors.white,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Row(
                              children: [
                                Icon(Icons.search_rounded, size: 18),
                                SizedBox(width: 6),
                                Expanded(
                                  child: Text(
                                    "Today's symptoms",
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: FloColors.textMuted,
                                    ),
                                  ),
                                ),
                                Icon(
                                  Icons.chevron_right_rounded,
                                  color: FloColors.textMuted,
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            Row(
                              children: const [
                                CircleAvatar(
                                  radius: 18,
                                  backgroundColor: Color(0xFFEEE0F2),
                                  child: Icon(Icons.bubble_chart_rounded,
                                      size: 18, color: Color(0xFF9B59B6)),
                                ),
                                SizedBox(width: 8),
                                CircleAvatar(
                                  radius: 18,
                                  backgroundColor: Color(0xFFF3E2F0),
                                  child: Icon(Icons.bolt_rounded,
                                      size: 18, color: Color(0xFFC25C8B)),
                                ),
                                SizedBox(width: 8),
                                CircleAvatar(
                                  radius: 18,
                                  backgroundColor: Color(0xFFF5E5F1),
                                  child: Icon(Icons.battery_2_bar_rounded,
                                      size: 18, color: Color(0xFFE05285)),
                                ),
                                SizedBox(width: 8),
                                CircleAvatar(
                                  radius: 18,
                                  backgroundColor: Color(0xFFE8E2F5),
                                  child: Icon(Icons.sentiment_dissatisfied,
                                      size: 18, color: Color(0xFF6B59C9)),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Sleep score card
                      Container(
                        margin: const EdgeInsets.fromLTRB(16, 0, 16, 28),
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: FloColors.white,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.bedtime_outlined, size: 18),
                                SizedBox(width: 6),
                                Text(
                                  'Sleep score',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: FloColors.textMuted,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 12),
                            Text(
                              'No data',
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                color: FloColors.textPrimary,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Enable tracking on your device',
                              style: TextStyle(
                                fontSize: 13,
                                color: FloColors.textMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EnergyPoint extends StatelessWidget {
  const _EnergyPoint(
    this.weekday,
    this.day,
    this.value, {
    this.active = false,
  });

  final String weekday;
  final String day;
  final String value;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: active ? Colors.white.withValues(alpha: 0.72) : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: active ? FloColors.primaryPink : FloColors.textMuted,
            ),
          ),
          const SizedBox(height: 4),
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: FloColors.primaryPink.withValues(alpha: active ? 1 : 0.45),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '$weekday $day',
            style: TextStyle(
              fontSize: 9.5,
              fontWeight: active ? FontWeight.w800 : FontWeight.w500,
              color: active ? FloColors.textPrimary : FloColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}

class _LowBatteryPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final bodyRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.22, h * 0.18, w * 0.56, h * 0.68),
      const Radius.circular(12),
    );

    // Cap
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(w * 0.5, h * 0.12), width: 26, height: 12),
        const Radius.circular(4),
      ),
      Paint()..color = const Color(0xFFC8C8CE),
    );

    // Gray empty body
    canvas.drawRRect(bodyRect, Paint()..color = const Color(0xFFE5E5EA));

    // 41% pink charge fill at bottom
    canvas.save();
    canvas.clipRRect(bodyRect);
    canvas.drawRect(
      Rect.fromLTWH(w * 0.22, h * 0.56, w * 0.56, h * 0.30),
      Paint()..color = FloColors.primaryPink,
    );
    canvas.restore();

    // 41% label
    final tp = TextPainter(
      text: const TextSpan(
        text: '41%',
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w800,
          color: Colors.white,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, Offset(w * 0.5 - tp.width / 2, h * 0.66));

    // Sleepy eyes
    final eye = Paint()..color = const Color(0xFF28282D);
    canvas.drawCircle(Offset(w * 0.40, h * 0.42), 4.2, eye);
    canvas.drawCircle(Offset(w * 0.60, h * 0.42), 4.2, eye);
  }

  @override
  bool shouldRepaint(covariant _LowBatteryPainter oldDelegate) => false;
}
