import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';
import '../widgets/flo_feather_logo.dart';
import '../widgets/flori_mascot.dart';
import '../widgets/flori_sky_background.dart';
import 'battery_detail_screen.dart';
import 'cycle_detail_sheets.dart';
import 'daily_log_screen.dart';

/// Matches Batch 6 Image 2 Screen 4 & Image 3 Screens 1-4:
/// Full scrollable Flo "Today" Home Dashboard with:
/// - Avatar + energy streak pill & "December 22" pill
/// - Week strip calendar (20-26) with dotted predicted period days
/// - Flori winter hero + "Period in 3 days" (toggles to "Current cycle: Day 19")
/// - 4 quick actions: Log period, Symptoms (+ live Health Assistant popup), Sex, Check-in
/// - "My daily insights · Today" horizontal card carousel
/// - "Your pre-period days" dark-teal "Am I pregnant?" card
/// - "Based on your current cycle" video/article cards
/// - "Symptom Checker" PCOS self-assessment card
/// - Floating 5-tab bottom navigation bar
class HomeDashboardScreen extends StatefulWidget {
  const HomeDashboardScreen({
    super.key,
    required this.userName,
    required this.onRestartOnboarding,
  });

  final String userName;
  final VoidCallback onRestartOnboarding;

  @override
  State<HomeDashboardScreen> createState() => _HomeDashboardScreenState();
}

class _HomeDashboardScreenState extends State<HomeDashboardScreen> {
  int _activeTab = 0;
  bool _periodLogged = false;
  bool _showAssistantPopup = false;

  @override
  Widget build(BuildContext context) {
    final displayName =
        widget.userName.trim().isEmpty ? 'PixlPin' : widget.userName.trim();

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: const Color(0xFFF6F5F8),
        body: Stack(
          children: [
            // Main scrollable dashboard
            SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.only(bottom: 108),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Pastel hero section: top bar, week strip, Flori & countdown
                  FloriSkyBackground(
                    showSkyline: true,
                    child: SafeArea(
                      bottom: false,
                      child: Column(
                        children: [
                          // Top floating pills (Avatar + ⚡1 | December 22 📅)
                          Padding(
                            padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                GestureDetector(
                                  onTap: widget.onRestartOnboarding,
                                  child: Container(
                                    padding: const EdgeInsets.fromLTRB(
                                        4, 4, 12, 4),
                                    decoration: BoxDecoration(
                                      color: FloColors.white,
                                      borderRadius: BorderRadius.circular(999),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black
                                              .withValues(alpha: 0.05),
                                          blurRadius: 8,
                                        ),
                                      ],
                                    ),
                                    child: const Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        CircleAvatar(
                                          radius: 15,
                                          backgroundColor: Color(0xFFE3F2FA),
                                          child: Icon(
                                            Icons.pets_rounded,
                                            size: 16,
                                            color: Color(0xFF1F9287),
                                          ),
                                        ),
                                        SizedBox(width: 6),
                                        Icon(
                                          Icons.bolt_rounded,
                                          size: 18,
                                          color: Color(0xFFFFB21A),
                                        ),
                                        Text(
                                          '1',
                                          style: TextStyle(
                                            fontSize: 13.5,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    color: FloColors.white,
                                    borderRadius: BorderRadius.circular(999),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black
                                            .withValues(alpha: 0.05),
                                        blurRadius: 8,
                                      ),
                                    ],
                                  ),
                                  child: const Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        'December 22',
                                        style: TextStyle(
                                          fontSize: 13.5,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      SizedBox(width: 6),
                                      Icon(
                                        Icons.calendar_today_rounded,
                                        size: 15,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // Compact week strip
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 14),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                const _WeekDay('S', '20'),
                                const _WeekDay('M', '21'),
                                _WeekDay(
                                  'TODAY',
                                  '22',
                                  isToday: true,
                                  selected: _periodLogged,
                                ),
                                const _WeekDay('W', '23'),
                                const _WeekDay('T', '24'),
                                const _WeekDay('F', '25', predicted: true),
                                const _WeekDay('S', '26', predicted: true),
                              ],
                            ),
                          ),

                          const SizedBox(height: 16),
                          // Flori mascot — tap to open Well-Being Battery detail (41%)
                          GestureDetector(
                            onTap: () => Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => const BatteryDetailScreen(),
                              ),
                            ),
                            child: Stack(
                              clipBehavior: Clip.none,
                              alignment: Alignment.center,
                              children: [
                                const FloriMascot(
                                  pose: FloriPose.waving,
                                  height: 148,
                                  showFeather: false,
                                ),
                                Positioned(
                                  right: -36,
                                  top: 46,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 5,
                                    ),
                                    decoration: BoxDecoration(
                                      color: FloColors.white,
                                      borderRadius: BorderRadius.circular(999),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black
                                              .withValues(alpha: 0.08),
                                          blurRadius: 8,
                                        ),
                                      ],
                                    ),
                                    child: const Text(
                                      'Tap me  >',
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w700,
                                        color: FloColors.textPrimary,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 8),

                          // Countdown headline
                          Text(
                            _periodLogged ? 'Current cycle:' : 'Period in',
                            style: const TextStyle(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w600,
                              color: FloColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            _periodLogged ? 'Day 19' : '3 days',
                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.w900,
                              color: _periodLogged
                                  ? FloColors.primaryPink
                                  : FloColors.textPrimary,
                              letterSpacing: -0.6,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            "Here's what signals your cycle is ending  >",
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w600,
                              color: FloColors.textBody,
                            ),
                          ),
                          const SizedBox(height: 18),

                          // 4 quick action circles
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 14),
                            child: Row(
                              children: [
                                Expanded(
                                  child: _QuickAction(
                                    icon: _periodLogged
                                        ? Icons.edit_rounded
                                        : Icons.water_drop_rounded,
                                    label: _periodLogged
                                        ? 'Edit period'
                                        : 'Log period',
                                    highlighted: true,
                                    onTap: () => setState(
                                      () => _periodLogged = !_periodLogged,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: _QuickAction(
                                    icon: Icons.add_rounded,
                                    label: 'Symptoms',
                                    onTap: () => setState(
                                      () => _showAssistantPopup = true,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: _QuickAction(
                                    icon: Icons.favorite_border_rounded,
                                    label: 'Sex',
                                    onTap: () => Navigator.of(context).push(
                                      MaterialPageRoute<void>(
                                        builder: (_) => const DailyLogScreen(),
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: _QuickAction(
                                    icon: Icons.fact_check_outlined,
                                    label: 'Check-in',
                                    onTap: () => Navigator.of(context).push(
                                      MaterialPageRoute<void>(
                                        builder: (_) => const DailyLogScreen(),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ),

                  // My daily insights · Today carousel
                  const Padding(
                    padding: EdgeInsets.fromLTRB(18, 18, 18, 12),
                    child: Text(
                      'My daily insights · Today',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: FloColors.textPrimary,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 146,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      children: [
                        const _InsightCard(
                          color: Color(0xFFFFD8A8),
                          title: "Today's\nchance of\npregnancy",
                          footer: 'See update',
                          footerColor: Color(0xFFB55C14),
                        ),
                        const _InsightCard(
                          color: Color(0xFFDCCDF7),
                          title: 'Cycle day',
                          bigNumber: '19',
                        ),
                        _InsightCard(
                          color: const Color(0xFF8BE245),
                          title:
                              "$displayName, we're\nlooking for\nsymptom\npatterns",
                        ),
                        const _InsightCard(
                          color: Color(0xFFFFC2CE),
                          title: 'Sex drive',
                          footer: 'Unlock',
                          footerColor: Color(0xFFD62B5A),
                        ),
                      ],
                    ),
                  ),

                  // Your pre-period days: "Am I pregnant?" card
                  const Padding(
                    padding: EdgeInsets.fromLTRB(18, 26, 18, 12),
                    child: Text(
                      'Your pre-period days',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: FloColors.textPrimary,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        gradient: const LinearGradient(
                          colors: [Color(0xFF3E6C60), Color(0xFF7CA79C)],
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Am I pregnant?',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            '•  8 early signs of pregnancy\n'
                            '•  Taking a pregnancy test\n'
                            "•  Other reasons you're late",
                            style: TextStyle(
                              fontSize: 13.5,
                              color: Colors.white,
                              height: 1.7,
                            ),
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF28473F),
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(999),
                              ),
                            ),
                            child: const Text(
                              'Stop guessing',
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Based on your current cycle
                  const Padding(
                    padding: EdgeInsets.fromLTRB(18, 26, 18, 12),
                    child: Text(
                      'Based on your current cycle',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: FloColors.textPrimary,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 166,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      children: const [
                        _ArticleCard(
                          color: Color(0xFFCBB6B8),
                          title: '3 discharge types to\nwatch out for',
                          meta: '1 min watch',
                        ),
                        _ArticleCard(
                          color: Color(0xFFE7C4A8),
                          title: '7 non-penetrative sex\nideas',
                          meta: '9 min read',
                        ),
                        _ArticleCard(
                          color: Color(0xFFAED7EB),
                          title: '4 ways to balance\nhormones',
                          meta: '6 min read',
                        ),
                      ],
                    ),
                  ),

                  // Symptom Checker: PCOS self-assessment card
                  const Padding(
                    padding: EdgeInsets.fromLTRB(18, 28, 18, 12),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Symptom Checker',
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                              color: FloColors.textPrimary,
                            ),
                          ),
                        ),
                        SizedBox(width: 8),
                        Text(
                          'See all >',
                          style: TextStyle(
                            fontSize: 13.5,
                            color: FloColors.textMuted,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: FloColors.white,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            '⚠️  Up to 70% of people with polycystic '
                            "ovary syndrome (PCOS) don't know for sure "
                            'that they have it',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: FloColors.textPrimary,
                              height: 1.38,
                            ),
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'Hormonal imbalances can sometimes point to '
                            'reproductive health conditions like PCOS. Check '
                            'which symptoms need your attention in 5 minutes.',
                            style: TextStyle(
                              fontSize: 13,
                              color: FloColors.textMuted,
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFAF3EE),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Column(
                              children: [
                                const Text(
                                  'PCOS self-assessment',
                                  style: TextStyle(
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                const Text(
                                  'Typically 5 min',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: FloColors.textMuted,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                SizedBox(
                                  width: double.infinity,
                                  height: 46,
                                  child: ElevatedButton(
                                    onPressed: () {},
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: FloColors.primaryPink,
                                      foregroundColor: Colors.white,
                                      elevation: 0,
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(999),
                                      ),
                                    ),
                                    child: const Text(
                                      'Check your symptoms',
                                      style: TextStyle(
                                        fontSize: 14.5,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // My cycles section (Batch 7 Image 2 Screen 1)
                  const Padding(
                    padding: EdgeInsets.fromLTRB(18, 26, 18, 12),
                    child: Text(
                      'My cycles',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: FloColors.textPrimary,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: FloColors.white,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const _CycleStatusRow(
                            title: 'Previous cycle length',
                            value: '19 days',
                            badge: 'ABNORMAL',
                            isNormal: false,
                          ),
                          const Divider(height: 22, color: Color(0xFFEEEEF1)),
                          const _CycleStatusRow(
                            title: 'Previous period length',
                            value: '6 days',
                            badge: 'NORMAL',
                            isNormal: true,
                          ),
                          const SizedBox(height: 16),
                          SizedBox(
                            width: double.infinity,
                            height: 44,
                            child: ElevatedButton(
                              onPressed: () => showModalBottomSheet<void>(
                                context: context,
                                isScrollControlled: true,
                                backgroundColor: FloColors.white,
                                shape: const RoundedRectangleBorder(
                                  borderRadius: BorderRadius.vertical(
                                    top: Radius.circular(24),
                                  ),
                                ),
                                builder: (_) => const PeriodDayDetailSheet(),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: FloColors.primaryPink,
                                foregroundColor: Colors.white,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(999),
                                ),
                              ),
                              child: const Text(
                                'See in detail',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Cycle history card
                  const Padding(
                    padding: EdgeInsets.fromLTRB(18, 22, 18, 12),
                    child: Text(
                      'Cycle history',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: FloColors.textPrimary,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: FloColors.white,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Column(
                        children: [
                          _HistoryRow('Current cycle: 28 days', 'Started Sep 9'),
                          Divider(height: 22, color: Color(0xFFEEEEF1)),
                          _HistoryRow('32 days', 'Aug 8 – Sep 8'),
                          Divider(height: 22, color: Color(0xFFEEEEF1)),
                          _HistoryRow('32 days', 'Jul 7 – Aug 7'),
                        ],
                      ),
                    ),
                  ),

                  // Deep purple Sleep score card
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2E1454),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Column(
                        children: [
                          const Text(
                            'Good',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Sleep score • 8h 7m asleep',
                            style: TextStyle(
                              fontSize: 13,
                              color: Color(0xFFD5CBE4),
                            ),
                          ),
                          const SizedBox(height: 14),
                          SizedBox(
                            width: double.infinity,
                            height: 42,
                            child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF472775),
                                foregroundColor: Colors.white,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(999),
                                ),
                              ),
                              child: const Text('Show me'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // My symptom patterns card (Batch 7 Image 1 Screen 1)
                  const Padding(
                    padding: EdgeInsets.fromLTRB(18, 22, 18, 12),
                    child: Text(
                      'My symptom patterns',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: FloColors.textPrimary,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Container(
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
                              CircleAvatar(
                                radius: 14,
                                backgroundColor: Color(0xFFF5E5F1),
                                child: Icon(
                                  Icons.battery_2_bar_rounded,
                                  size: 16,
                                  color: FloColors.primaryPink,
                                ),
                              ),
                              SizedBox(width: 8),
                              Text(
                                'Fatigue',
                                style: TextStyle(
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'You logged fatigue between your fertile window and '
                            'next period, just like 53% of Flo users.',
                            style: TextStyle(
                              fontSize: 13.5,
                              color: FloColors.textBody,
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 14),
                          SizedBox(
                            width: double.infinity,
                            height: 42,
                            child: TextButton(
                              onPressed: () {},
                              style: TextButton.styleFrom(
                                backgroundColor: FloColors.inputFill,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(999),
                                ),
                              ),
                              child: const Text(
                                "See doctor's comment",
                                style: TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w600,
                                  color: FloColors.textPrimary,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Live Flo Health Assistant cramps sheet (Batch 6 Image 3 Screen 1)
            if (_showAssistantPopup)
              Positioned(
                left: 16,
                right: 16,
                bottom: 92,
                child: Container(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                  decoration: BoxDecoration(
                    color: FloColors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.14),
                        blurRadius: 24,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          const Expanded(
                            child: Text(
                              'Flo Health Assistant',
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 12,
                                color: FloColors.textMuted,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: FloColors.primaryPink,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: const Text(
                              '0:08',
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          GestureDetector(
                            onTap: () =>
                                setState(() => _showAssistantPopup = false),
                            child: const Icon(
                              Icons.close_rounded,
                              size: 20,
                              color: FloColors.textMuted,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'You logged cramps',
                        style: TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Container(
                            width: 30,
                            height: 30,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: FloColors.primaryPink,
                            ),
                            alignment: Alignment.center,
                            child: const FloFeatherMark(
                              size: 16,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF0F0F3),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Text(
                                'Do your cramps come with other pains like headaches?',
                                style: TextStyle(fontSize: 12.5),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () =>
                                  setState(() => _showAssistantPopup = false),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: FloColors.primaryPink,
                                foregroundColor: Colors.white,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(999),
                                ),
                              ),
                              child: const Text('Just cramps'),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () =>
                                  setState(() => _showAssistantPopup = false),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: FloColors.primaryPink,
                                foregroundColor: Colors.white,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(999),
                                ),
                              ),
                              child: const Text('Other pain'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

            // Floating 5-tab bottom navigation bar
            Positioned(
              left: 14,
              right: 14,
              bottom: MediaQuery.of(context).padding.bottom + 10,
              child: Container(
                height: 62,
                decoration: BoxDecoration(
                  color: FloColors.white,
                  borderRadius: BorderRadius.circular(999),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),
                      blurRadius: 18,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: _NavTab(
                        icon: Icons.calendar_today_rounded,
                        label: 'Today',
                        active: _activeTab == 0,
                        onTap: () => setState(() => _activeTab = 0),
                      ),
                    ),
                    Expanded(
                      child: _NavTab(
                        icon: Icons.grid_view_rounded,
                        label: 'Insights',
                        active: _activeTab == 1,
                        onTap: () => setState(() => _activeTab = 1),
                      ),
                    ),
                    Expanded(
                      child: _NavTab(
                        icon: Icons.forum_outlined,
                        label: 'Chats',
                        active: _activeTab == 2,
                        onTap: () => setState(() => _activeTab = 2),
                      ),
                    ),
                    Expanded(
                      child: _NavTab(
                        icon: Icons.chat_bubble_outline_rounded,
                        label: 'Messages',
                        active: _activeTab == 3,
                        onTap: () => setState(() => _activeTab = 3),
                      ),
                    ),
                    Expanded(
                      child: _NavTab(
                        icon: Icons.people_outline_rounded,
                        label: 'Partner',
                        active: _activeTab == 4,
                        onTap: () => setState(() => _activeTab = 4),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WeekDay extends StatelessWidget {
  const _WeekDay(
    this.label,
    this.day, {
    this.isToday = false,
    this.selected = false,
    this.predicted = false,
  });

  final String label;
  final String day;
  final bool isToday;
  final bool selected;
  final bool predicted;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 8.5,
            fontWeight: isToday ? FontWeight.w800 : FontWeight.w600,
            color: isToday ? FloColors.textPrimary : FloColors.textMuted,
          ),
        ),
        const SizedBox(height: 4),
        Container(
          width: 30,
          height: 30,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: selected ? FloColors.primaryPink : Colors.transparent,
            border: predicted
                ? Border.all(
                    color: FloColors.primaryPink.withValues(alpha: 0.7),
                    width: 1.5,
                  )
                : null,
          ),
          child: Text(
            day,
            style: TextStyle(
              fontSize: 13.5,
              fontWeight:
                  isToday || selected ? FontWeight.w800 : FontWeight.w500,
              color: selected
                  ? Colors.white
                  : predicted
                      ? FloColors.primaryPink
                      : FloColors.textPrimary,
            ),
          ),
        ),
      ],
    );
  }
}

class _QuickAction extends StatelessWidget {
  const _QuickAction({
    required this.icon,
    required this.label,
    required this.onTap,
    this.highlighted = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: highlighted ? FloColors.primaryPink : FloColors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 8,
                ),
              ],
            ),
            child: Icon(
              icon,
              size: 24,
              color: highlighted ? Colors.white : FloColors.textPrimary,
            ),
          ),
          const SizedBox(height: 6),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              label,
              maxLines: 1,
              style: const TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
                color: FloColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InsightCard extends StatelessWidget {
  const _InsightCard({
    required this.color,
    required this.title,
    this.bigNumber,
    this.footer,
    this.footerColor,
  });

  final Color color;
  final String title;
  final String? bigNumber;
  final String? footer;
  final Color? footerColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 116,
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: FloColors.textPrimary,
              height: 1.25,
            ),
          ),
          const Spacer(),
          if (bigNumber != null)
            Center(
              child: Text(
                bigNumber!,
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                  color: FloColors.textPrimary,
                ),
              ),
            ),
          if (footer != null)
            Text(
              footer!,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: footerColor ?? FloColors.textPrimary,
              ),
            ),
        ],
      ),
    );
  }
}

class _ArticleCard extends StatelessWidget {
  const _ArticleCard({
    required this.color,
    required this.title,
    required this.meta,
  });

  final Color color;
  final String title;
  final String meta;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 152,
      margin: const EdgeInsets.only(right: 10),
      decoration: BoxDecoration(
        color: FloColors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 92,
            color: color,
            child: const Center(
              child: Icon(
                Icons.play_arrow_rounded,
                size: 32,
                color: Colors.white,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  meta,
                  style: const TextStyle(
                    fontSize: 10.5,
                    color: FloColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NavTab extends StatelessWidget {
  const _NavTab({
    required this.icon,
    required this.label,
    required this.active,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 20,
            color: active ? FloColors.textPrimary : FloColors.textMuted,
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 9.5,
              fontWeight: active ? FontWeight.w700 : FontWeight.w500,
              color: active ? FloColors.textPrimary : FloColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}

class _CycleStatusRow extends StatelessWidget {
  const _CycleStatusRow({
    required this.title,
    required this.value,
    required this.badge,
    required this.isNormal,
  });

  final String title;
  final String value;
  final String badge;
  final bool isNormal;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 12,
                  color: FloColors.textMuted,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: FloColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isNormal ? Icons.check_circle_rounded : Icons.warning_rounded,
              size: 16,
              color: isNormal
                  ? const Color(0xFF42A847)
                  : const Color(0xFFE6A21A),
            ),
            const SizedBox(width: 4),
            Text(
              badge,
              style: const TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                color: FloColors.textMuted,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _HistoryRow extends StatelessWidget {
  const _HistoryRow(this.title, this.subtitle);

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w700,
                  color: FloColors.textPrimary,
                ),
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              size: 18,
              color: FloColors.textMuted,
            ),
          ],
        ),
        const SizedBox(height: 2),
        Text(
          subtitle,
          style: const TextStyle(
            fontSize: 12,
            color: FloColors.textMuted,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: List.generate(
            18,
            (i) => Container(
              width: 7,
              height: 7,
              margin: const EdgeInsets.only(right: 4),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: i < 5
                    ? FloColors.primaryPink
                    : i < 11
                        ? const Color(0xFF4FA6A1)
                        : const Color(0xFFE1E1E6),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
