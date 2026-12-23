import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';
import '../widgets/flo_feather_logo.dart';
import '../widgets/flo_primary_button.dart';
import '../widgets/flori_sky_background.dart';

/// Matches Batch 5 Image 3, Screen 4:
/// "Peace of mind: Check!" with "Enable trial reminder" toggle switch,
/// vertical 3-step timeline, and gradient "Set reminder" button.
class TrialReminderScreen extends StatefulWidget {
  const TrialReminderScreen({
    super.key,
    required this.onSetReminder,
    required this.onClose,
  });

  final VoidCallback onSetReminder;
  final VoidCallback onClose;

  @override
  State<TrialReminderScreen> createState() => _TrialReminderScreenState();
}

class _TrialReminderScreenState extends State<TrialReminderScreen> {
  bool _reminderEnabled = true;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        body: FloriSkyBackground(
          showSkyline: false,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 6, 20, 22),
              child: Column(
                children: [
                  SizedBox(
                    height: 40,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Align(
                          alignment: Alignment.centerLeft,
                          child: IconButton(
                            onPressed: widget.onClose,
                            icon: const Icon(
                              Icons.close_rounded,
                              size: 26,
                              color: FloColors.textPrimary,
                            ),
                          ),
                        ),
                        const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            FloWordmark(width: 44, color: FloColors.primaryPink),
                            SizedBox(width: 2),
                            FloFeatherMark(
                              size: 24,
                              color: FloColors.primaryPink,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),
                  // Minimal phone & notification badge visual
                  SizedBox(
                    height: 132,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          width: 78,
                          height: 120,
                          decoration: BoxDecoration(
                            color: const Color(0xFF28282D),
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        Container(
                          width: 158,
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: FloColors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.08),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: const Row(
                            children: [
                              Icon(
                                Icons.mark_email_unread_rounded,
                                color: Color(0xFFDF8528),
                                size: 22,
                              ),
                              SizedBox(width: 8),
                              Expanded(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    ColoredBox(
                                      color: Color(0xFFDDDDDF),
                                      child: SizedBox(height: 6, width: 84),
                                    ),
                                    SizedBox(height: 4),
                                    ColoredBox(
                                      color: Color(0xFFEBEBEE),
                                      child: SizedBox(height: 5, width: 58),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  const Text(
                    'Peace of mind: Check!',
                    style: TextStyle(
                      fontSize: 22.5,
                      fontWeight: FontWeight.w800,
                      color: FloColors.textPrimary,
                      letterSpacing: -0.4,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Create an account to get reminded when your trial\n'
                    'is ending. Easy.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13.5,
                      color: FloColors.textBody,
                      height: 1.38,
                    ),
                  ),
                  const SizedBox(height: 22),

                  // Soft lavender reminder card + timeline
                  Container(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF3EBF8),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            const Expanded(
                              child: Text(
                                'Enable trial reminder',
                                style: TextStyle(
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w600,
                                  color: FloColors.textPrimary,
                                ),
                              ),
                            ),
                            Switch(
                              value: _reminderEnabled,
                              activeThumbColor: Colors.white,
                              activeTrackColor: const Color(0xFF9C35C6),
                              onChanged: (v) =>
                                  setState(() => _reminderEnabled = v),
                            ),
                          ],
                        ),
                        const Divider(height: 18, color: Color(0xFFE2D8EB)),
                        const _TimelineStep(
                          icon: Icons.lock_open_rounded,
                          color: Color(0xFF9B5ED6),
                          title: 'Today',
                          subtitle: "You've activated your free trial.",
                        ),
                        const SizedBox(height: 16),
                        const _TimelineStep(
                          icon: Icons.notifications_active_rounded,
                          color: FloColors.primaryPink,
                          title: '2 days before end of trial',
                          subtitle: "You'll get an email reminder.",
                        ),
                        const SizedBox(height: 16),
                        const _TimelineStep(
                          icon: Icons.auto_awesome_rounded,
                          color: Color(0xFFD071C8),
                          title: 'In 14 days',
                          subtitle:
                              "You'll continue on a regular payment plan.\nCancel anytime.",
                        ),
                      ],
                    ),
                  ),

                  const Spacer(),
                  FloGradientButton(
                    label: 'Set reminder',
                    onPressed: widget.onSetReminder,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TimelineStep extends StatelessWidget {
  const _TimelineStep({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 30,
          height: 30,
          margin: const EdgeInsets.only(right: 12),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color,
          ),
          child: Icon(icon, size: 16, color: Colors.white),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 13.8,
                  fontWeight: FontWeight.w700,
                  color: FloColors.textPrimary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 12,
                  color: FloColors.textMuted,
                  height: 1.32,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
