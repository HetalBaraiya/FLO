import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';

/// Matches Batch 3 Image 3, Screens 1, 2 & 3:
/// - Initial state: "Tap on the day when your last period started" + TODAY badge + "I don't remember"
/// - Scrolled state: Floating "↓ Back to Today" pill button
/// - Selected state: "We started with a 5 day period / Adjust for smarter predictions"
///   highlighting 5 consecutive days with pink checkmarks + bottom pink "Confirm" button.
class PeriodCalendarScreen extends StatefulWidget {
  const PeriodCalendarScreen({
    super.key,
    required this.onConfirm,
    required this.onSkip,
    this.onBack,
  });

  final ValueChanged<DateTime?> onConfirm;
  final VoidCallback onSkip;
  final VoidCallback? onBack;

  @override
  State<PeriodCalendarScreen> createState() => _PeriodCalendarScreenState();
}

class _PeriodCalendarScreenState extends State<PeriodCalendarScreen> {
  final ScrollController _scrollController = ScrollController();

  // Reference "today" matching screenshot (Dec 22, 2026)
  final DateTime _today = DateTime(2026, 12, 22);
  late final List<DateTime> _months = [
    DateTime(2026, 10),
    DateTime(2026, 11),
    DateTime(2026, 12),
    DateTime(2027, 1),
  ];

  final Set<DateTime> _selectedDays = {};
  bool _showBackToToday = false;

  static const List<String> _weekdays = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];
  static const List<String> _monthNames = [
    '',
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  @override
  void initState() {
    super.initState();
    // Scroll to December (index 2) after first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.jumpTo(520);
      }
    });
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final shouldShow = _scrollController.hasClients &&
        (_scrollController.offset < 360 || _scrollController.offset > 680);
    if (shouldShow != _showBackToToday) {
      setState(() => _showBackToToday = shouldShow);
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToToday() {
    _scrollController.animateTo(
      520,
      duration: const Duration(milliseconds: 360),
      curve: Curves.easeOut,
    );
  }

  DateTime _norm(DateTime d) => DateTime(d.year, d.month, d.day);

  void _onDayTap(DateTime day) {
    final d = _norm(day);
    if (d.isAfter(_today)) return;

    setState(() {
      if (_selectedDays.isEmpty) {
        // Auto-select a 5-day period starting from tapped day
        for (var i = 0; i < 5; i++) {
          final next = DateTime(d.year, d.month, d.day + i);
          if (!next.isAfter(_today)) {
            _selectedDays.add(next);
          }
        }
      } else if (_selectedDays.contains(d)) {
        _selectedDays.remove(d);
      } else {
        _selectedDays.add(d);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final hasSelection = _selectedDays.isNotEmpty;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: FloColors.white,
        body: SafeArea(
          child: Column(
            children: [
              // Top bar: Back + Skip
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 4, 14, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    if (widget.onBack != null)
                      InkWell(
                        borderRadius: BorderRadius.circular(999),
                        onTap: widget.onBack,
                        child: Container(
                          width: 38,
                          height: 38,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xFFF2F2F4),
                          ),
                          child: const Icon(
                            Icons.chevron_left_rounded,
                            size: 24,
                            color: FloColors.textPrimary,
                          ),
                        ),
                      )
                    else
                      const SizedBox(width: 38),
                    TextButton(
                      onPressed: widget.onSkip,
                      child: const Text(
                        'Skip',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: FloColors.skipGray,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  hasSelection
                      ? 'We started with a 5 day period\nAdjust for smarter predictions'
                      : 'Tap on the day when your last\nperiod started',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 20.5,
                    fontWeight: FontWeight.w800,
                    color: FloColors.textPrimary,
                    letterSpacing: -0.4,
                    height: 1.25,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Weekday header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: _weekdays
                      .map(
                        (d) => SizedBox(
                          width: 40,
                          child: Text(
                            d,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w600,
                              color: FloColors.textMuted,
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
              const Divider(height: 14, color: Color(0xFFEEEEF1)),

              // Scrollable multi-month calendar with floating "Back to Today" pill
              Expanded(
                child: Stack(
                  alignment: Alignment.topCenter,
                  children: [
                    ListView.builder(
                      controller: _scrollController,
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      itemCount: _months.length,
                      itemBuilder: (context, mIdx) {
                        final month = _months[mIdx];
                        return _buildMonthSection(month);
                      },
                    ),
                    if (_showBackToToday)
                      Positioned(
                        top: 10,
                        child: Material(
                          color: FloColors.white,
                          elevation: 4,
                          shadowColor: Colors.black.withOpacity(0.14),
                          borderRadius: BorderRadius.circular(999),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(999),
                            onTap: _scrollToToday,
                            child: const Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.arrow_downward_rounded,
                                    size: 16,
                                    color: FloColors.textPrimary,
                                  ),
                                  SizedBox(width: 6),
                                  Text(
                                    'Back to Today',
                                    style: TextStyle(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w600,
                                      color: FloColors.textPrimary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),

              // Bottom CTA: "Confirm" when selected, or "I don't remember"
              Container(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 22),
                color: FloColors.white,
                child: hasSelection
                    ? SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          onPressed: () {
                            final sorted = _selectedDays.toList()..sort();
                            widget.onConfirm(
                              sorted.isNotEmpty ? sorted.first : null,
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: FloColors.primaryPink,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(999),
                            ),
                          ),
                          child: const Text(
                            'Confirm',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      )
                    : TextButton(
                        onPressed: widget.onSkip,
                        child: const Text(
                          "I don't remember",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: FloColors.primaryPink,
                          ),
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMonthSection(DateTime month) {
    final daysInMonth = DateTime(month.year, month.month + 1, 0).day;
    final startOffset = month.weekday % 7; // Sunday = 0
    final isFutureMonth =
        month.year > _today.year || (month.year == _today.year && month.month > _today.month);

    final cells = <Widget>[];
    for (var i = 0; i < startOffset; i++) {
      cells.add(const SizedBox.shrink());
    }

    for (var day = 1; day <= daysInMonth; day++) {
      final date = DateTime(month.year, month.month, day);
      final isFuture = date.isAfter(_today);
      final isToday = date == _today;
      final isSelected = _selectedDays.contains(date);

      cells.add(
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: isFuture ? null : () => _onDayTap(date),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '$day',
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight:
                      isToday || isSelected ? FontWeight.w700 : FontWeight.w500,
                  color: isSelected
                      ? FloColors.primaryPink
                      : isFuture
                          ? const Color(0xFFBDBDC4)
                          : FloColors.textPrimary,
                ),
              ),
              const SizedBox(height: 5),
              if (isFuture)
                const SizedBox(height: 24)
              else
                AnimatedContainer(
                  duration: const Duration(milliseconds: 160),
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isSelected
                        ? FloColors.primaryPink
                        : Colors.transparent,
                    border: Border.all(
                      color: isSelected
                          ? FloColors.primaryPink
                          : FloColors.radioBorder,
                      width: 1.5,
                    ),
                  ),
                  child: isSelected
                      ? const Icon(
                          Icons.check_rounded,
                          size: 14,
                          color: Colors.white,
                        )
                      : null,
                ),
              if (isToday)
                const Padding(
                  padding: EdgeInsets.only(top: 2),
                  child: Text(
                    'TODAY',
                    style: TextStyle(
                      fontSize: 7.2,
                      fontWeight: FontWeight.w800,
                      color: FloColors.textPrimary,
                    ),
                  ),
                ),
            ],
          ),
        ),
      );
    }

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 18, bottom: 12),
          child: Text(
            '${_monthNames[month.month]}${isFutureMonth ? ', ${month.year}' : ''}',
            style: const TextStyle(
              fontSize: 14.5,
              fontWeight: FontWeight.w600,
              color: FloColors.textPrimary,
            ),
          ),
        ),
        GridView.count(
          crossAxisCount: 7,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          childAspectRatio: 0.78,
          children: cells,
        ),
        const Divider(height: 16, color: Color(0xFFF0F0F3)),
      ],
    );
  }
}
