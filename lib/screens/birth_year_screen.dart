import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';
import '../widgets/flo_feather_logo.dart';

/// Matches Image B, Screen 4 ("Select" unselected) and Image C, Screen 1
/// ("1994" selected with full-width bottom pink "Next" button).
class BirthYearScreen extends StatefulWidget {
  const BirthYearScreen({
    super.key,
    required this.onNext,
    this.onBack,
  });

  final ValueChanged<int> onNext;
  final VoidCallback? onBack;

  @override
  State<BirthYearScreen> createState() => _BirthYearScreenState();
}

class _BirthYearScreenState extends State<BirthYearScreen> {
  static const int _minYear = 1950;
  static const int _maxYear = 2016;
  static const int _defaultScrollYear = 2004;

  // Index 0 represents the placeholder "Select" state matching Image B Screen 4
  late final FixedExtentScrollController _scrollController;
  int _selectedIndex = 0;

  // Ordered from newest to oldest around the middle? In screenshots:
  // 2002, 2003, 2004, [Select], 2005, 2006, 2007 (ascending downward)
  late final List<int> _years;

  @override
  void initState() {
    super.initState();
    _years = List<int>.generate(_maxYear - _minYear + 1, (i) => _minYear + i);
    final initialYearIdx = _years.indexOf(_defaultScrollYear);
    _selectedIndex = initialYearIdx;
    _scrollController = FixedExtentScrollController(initialItem: _selectedIndex);
    _hasExplicitSelection = false;
  }

  bool _hasExplicitSelection = false;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onSelectedItemChanged(int index) {
    setState(() {
      _selectedIndex = index;
      _hasExplicitSelection = true;
    });
  }

  int get _currentYear => _years[_selectedIndex.clamp(0, _years.length - 1)];

  @override
  Widget build(BuildContext context) {
    final totalItems = _years.length;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: FloColors.white,
        body: SafeArea(
          child: Column(
            children: [
              // Header with optional soft circular back button + centered Flo mark
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 6),
                child: SizedBox(
                  height: 44,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      if (_hasExplicitSelection && widget.onBack != null)
                        Align(
                          alignment: Alignment.centerLeft,
                          child: InkWell(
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
                          ),
                        ),
                      const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          FloWordmark(
                            width: 44,
                            color: FloColors.primaryPink,
                          ),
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
              ),

              const SizedBox(height: 16),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 28),
                child: Text(
                  'Log your year of birth to make\nthe predictions better',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w800,
                    color: FloColors.textPrimary,
                    letterSpacing: -0.4,
                    height: 1.25,
                  ),
                ),
              ),

              // Centered vertical year wheel with rounded gray selection bar
              Expanded(
                child: Center(
                  child: SizedBox(
                    height: 300,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // Center soft gray rounded highlight bar
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 22),
                          child: Container(
                            height: 52,
                            decoration: BoxDecoration(
                              color: FloColors.inputFill,
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                        ListWheelScrollView.useDelegate(
                          controller: _scrollController,
                          itemExtent: 46,
                          perspective: 0.002,
                          diameterRatio: 1.9,
                          physics: const FixedExtentScrollPhysics(),
                          onSelectedItemChanged: _onSelectedItemChanged,
                          childDelegate: ListWheelChildBuilderDelegate(
                            childCount: totalItems,
                            builder: (context, index) {
                              final year = _years[index];
                              final distance = (index - _selectedIndex).abs();
                              final isCenter = distance == 0;

                              final opacity = switch (distance) {
                                0 => 1.0,
                                1 => 0.36,
                                2 => 0.22,
                                3 => 0.12,
                                _ => 0.06,
                              };

                              final fontSize = switch (distance) {
                                0 => 26.0,
                                1 => 22.0,
                                2 => 18.0,
                                _ => 15.0,
                              };

                              final label = isCenter && !_hasExplicitSelection
                                  ? 'Select'
                                  : '$year';

                              return Center(
                                child: Text(
                                  label,
                                  style: TextStyle(
                                    fontSize: fontSize,
                                    fontWeight: isCenter
                                        ? FontWeight.w800
                                        : FontWeight.w700,
                                    color: FloColors.textPrimary
                                        .withOpacity(opacity),
                                    letterSpacing: -0.3,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Bottom full-width pink Next button (shown once a year is selected)
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                child: SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: AnimatedOpacity(
                    duration: const Duration(milliseconds: 220),
                    opacity: _hasExplicitSelection ? 1.0 : 0.0,
                    child: ElevatedButton(
                      onPressed: _hasExplicitSelection
                          ? () => widget.onNext(_currentYear)
                          : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: FloColors.primaryPink,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        'Next',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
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
}
