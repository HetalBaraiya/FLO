import 'package:flutter/material.dart';
import '../theme/flo_theme.dart';
import '../widgets/flo_feather_logo.dart';

/// Matches Batch 7 Image 1, Screen 2:
/// "Period Day 19" modal sheet with calendar badge & 5 action rows.
class PeriodDayDetailSheet extends StatelessWidget {
  const PeriodDayDetailSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(22, 16, 22, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(Icons.close_rounded, size: 26),
            ),
            const Center(
              child: Icon(
                Icons.calendar_month_rounded,
                size: 56,
                color: FloColors.primaryPink,
              ),
            ),
            const SizedBox(height: 12),
            const Center(
              child: Text(
                'Period Day 19',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: FloColors.textPrimary,
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              "If your period lasts 2–7 days, it's considered normal. You might "
              'have abdominal pain the first two days and the heaviest flow on '
              'the second day.\n\n'
              'Your sex hormones are at their lowest, which can make you feel '
              'tired and depressed.\n\n'
              'Tap on any of the options below to better understand what\'s '
              'happening in your body:',
              style: TextStyle(
                fontSize: 13.8,
                color: FloColors.textBody,
                height: 1.45,
              ),
            ),
            const SizedBox(height: 20),
            const _ActionTile(
              label: 'Explore every aspect of your period and get tips',
              color: FloColors.primaryPink,
            ),
            const _ActionTile(
              label: 'Discuss your cramps',
              color: FloColors.primaryPink,
            ),
            const _ActionTile(
              label: 'Learn why you may feel down or stressed',
              color: FloColors.primaryPink,
            ),
            const _ActionTile(
              label: 'Log symptoms or mood',
              color: Color(0xFF1F9287),
              icon: Icons.add_rounded,
            ),
            const _ActionTile(
              label: 'Log period intensity',
              color: FloColors.primaryPink,
              icon: Icons.water_drop_rounded,
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.label,
    required this.color,
    this.icon,
  });

  final String label;
  final Color color;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(shape: BoxShape.circle, color: color),
        alignment: Alignment.center,
        child: icon != null
            ? Icon(icon, size: 17, color: Colors.white)
            : const FloFeatherMark(size: 16, color: Colors.white),
      ),
      title: Text(
        label,
        style: const TextStyle(
          fontSize: 13.8,
          fontWeight: FontWeight.w500,
          color: FloColors.textPrimary,
        ),
      ),
      trailing: const Icon(
        Icons.chevron_right_rounded,
        color: FloColors.textMuted,
      ),
      onTap: () => Navigator.of(context).pop(),
    );
  }
}
