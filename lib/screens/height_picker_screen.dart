import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';
import '../widgets/flori_sky_background.dart';

/// Matches Batch 4 Image 1, Screens 1 & 2:
/// "How tall are you?" with progress bar, Skip, highlight pill ("5 ft 2 in"),
/// two-column ft/in wheel picker (with cm option), and bottom pink "Next".
class HeightPickerScreen extends StatefulWidget {
  const HeightPickerScreen({
    super.key,
    required this.onNext,
    required this.onSkip,
  });

  final ValueChanged<String> onNext;
  final VoidCallback onSkip;

  @override
  State<HeightPickerScreen> createState() => _HeightPickerScreenState();
}

class _HeightPickerScreenState extends State<HeightPickerScreen> {
  static const List<int> _feetOptions = [3, 4, 5, 6, 7];
  static const List<int> _inchOptions = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11];
  static const List<int> _cmOptions = [
    120, 125, 130, 135, 140, 145, 150, 152, 155, 157, 160, 162, 165, 168,
    170, 173, 175, 178, 180, 183, 185, 190, 195, 200,
  ];

  bool _useCm = false;
  int _feetIndex = 2; // 5 ft
  int _inchIndex = 2; // 2 in
  int _cmIndex = 8; // 155 cm

  late final FixedExtentScrollController _feetController =
      FixedExtentScrollController(initialItem: _feetIndex);
  late final FixedExtentScrollController _inchController =
      FixedExtentScrollController(initialItem: _inchIndex);
  late final FixedExtentScrollController _cmController =
      FixedExtentScrollController(initialItem: _cmIndex);

  @override
  void dispose() {
    _feetController.dispose();
    _inchController.dispose();
    _cmController.dispose();
    super.dispose();
  }

  String get _displayValue => _useCm
      ? '${_cmOptions[_cmIndex]} cm'
      : '${_feetOptions[_feetIndex]} ft ${_inchOptions[_inchIndex]} in';

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: FloColors.white,
        body: Column(
          children: [
            // Upper lavender-pink section with title & highlight box
            Expanded(
              flex: 52,
              child: FloriSkyBackground(
                showSkyline: false,
                child: SafeArea(
                  bottom: false,
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(56, 12, 16, 0),
                        child: Row(
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(999),
                                child: const LinearProgressIndicator(
                                  value: 0.68,
                                  minHeight: 4,
                                  backgroundColor: FloColors.progressTrack,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    FloColors.primaryPink,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 14),
                            TextButton(
                              onPressed: widget.onSkip,
                              style: TextButton.styleFrom(
                                padding: EdgeInsets.zero,
                                minimumSize: const Size(38, 32),
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              ),
                              child: const Text(
                                'Skip',
                                style: TextStyle(
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFFAFA7B0),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 36),
                      const Text(
                        'How tall are you?',
                        style: TextStyle(
                          fontSize: 22.5,
                          fontWeight: FontWeight.w800,
                          color: FloColors.textPrimary,
                          letterSpacing: -0.4,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 34),
                        child: Text(
                          'Adding your height helps us improve your cycle\n'
                          'predictions.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 13.8,
                            color: FloColors.textMuted,
                            height: 1.38,
                          ),
                        ),
                      ),
                      const Spacer(),
                      // Highlighted current height pill box
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Container(
                          height: 54,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: const Color(0xFFEDE2EE),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          alignment: Alignment.center,
                          child: Text.rich(
                            _useCm
                                ? TextSpan(
                                    children: [
                                      TextSpan(
                                        text: '${_cmOptions[_cmIndex]} ',
                                        style: const TextStyle(
                                          fontSize: 24,
                                          fontWeight: FontWeight.w800,
                                          color: FloColors.textPrimary,
                                        ),
                                      ),
                                      const TextSpan(
                                        text: 'cm',
                                        style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w500,
                                          color: FloColors.textPrimary,
                                        ),
                                      ),
                                    ],
                                  )
                                : TextSpan(
                                    children: [
                                      TextSpan(
                                        text: '${_feetOptions[_feetIndex]} ',
                                        style: const TextStyle(
                                          fontSize: 24,
                                          fontWeight: FontWeight.w800,
                                          color: FloColors.textPrimary,
                                        ),
                                      ),
                                      const TextSpan(
                                        text: 'ft  ',
                                        style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w500,
                                          color: FloColors.textPrimary,
                                        ),
                                      ),
                                      TextSpan(
                                        text: '${_inchOptions[_inchIndex]} ',
                                        style: const TextStyle(
                                          fontSize: 24,
                                          fontWeight: FontWeight.w800,
                                          color: FloColors.textPrimary,
                                        ),
                                      ),
                                      const TextSpan(
                                        text: 'in',
                                        style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w500,
                                          color: FloColors.textPrimary,
                                        ),
                                      ),
                                    ],
                                  ),
                          ),
                        ),
                      ),
                      const Spacer(),
                    ],
                  ),
                ),
              ),
            ),

            // Bottom white wheel picker + full-width pink Next button
            Expanded(
              flex: 48,
              child: SafeArea(
                top: false,
                child: Column(
                  children: [
                    const Spacer(),
                    SizedBox(
                      height: 190,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          // Center rounded gray wheel band
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 18),
                            child: Container(
                              height: 36,
                              decoration: BoxDecoration(
                                color: const Color(0xFFEEEEF1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 24),
                            child: Row(
                              children: [
                                if (!_useCm) ...[
                                  Expanded(
                                    child: ListWheelScrollView.useDelegate(
                                      controller: _feetController,
                                      itemExtent: 34,
                                      physics:
                                          const FixedExtentScrollPhysics(),
                                      onSelectedItemChanged: (i) =>
                                          setState(() => _feetIndex = i),
                                      childDelegate:
                                          ListWheelChildBuilderDelegate(
                                        childCount: _feetOptions.length,
                                        builder: (context, i) => Center(
                                          child: Text(
                                            '${_feetOptions[i]}',
                                            style: TextStyle(
                                              fontSize:
                                                  i == _feetIndex ? 20 : 16,
                                              fontWeight: i == _feetIndex
                                                  ? FontWeight.w600
                                                  : FontWeight.w400,
                                              color: i == _feetIndex
                                                  ? FloColors.textPrimary
                                                  : const Color(0xFFA2A2A8),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 34,
                                    child: Text(
                                      'ft',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: ListWheelScrollView.useDelegate(
                                      controller: _inchController,
                                      itemExtent: 34,
                                      physics:
                                          const FixedExtentScrollPhysics(),
                                      onSelectedItemChanged: (i) =>
                                          setState(() => _inchIndex = i),
                                      childDelegate:
                                          ListWheelChildBuilderDelegate(
                                        childCount: _inchOptions.length,
                                        builder: (context, i) => Center(
                                          child: Text(
                                            '${_inchOptions[i]}',
                                            style: TextStyle(
                                              fontSize:
                                                  i == _inchIndex ? 20 : 16,
                                              fontWeight: i == _inchIndex
                                                  ? FontWeight.w600
                                                  : FontWeight.w400,
                                              color: i == _inchIndex
                                                  ? FloColors.textPrimary
                                                  : const Color(0xFFA2A2A8),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ] else
                                  Expanded(
                                    child: ListWheelScrollView.useDelegate(
                                      controller: _cmController,
                                      itemExtent: 34,
                                      physics:
                                          const FixedExtentScrollPhysics(),
                                      onSelectedItemChanged: (i) =>
                                          setState(() => _cmIndex = i),
                                      childDelegate:
                                          ListWheelChildBuilderDelegate(
                                        childCount: _cmOptions.length,
                                        builder: (context, i) => Center(
                                          child: Text(
                                            '${_cmOptions[i]}',
                                            style: TextStyle(
                                              fontSize: i == _cmIndex ? 20 : 16,
                                              fontWeight: i == _cmIndex
                                                  ? FontWeight.w600
                                                  : FontWeight.w400,
                                              color: i == _cmIndex
                                                  ? FloColors.textPrimary
                                                  : const Color(0xFFA2A2A8),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                // Toggleable unit column ("in" / "cm")
                                SizedBox(
                                  width: 48,
                                  child: GestureDetector(
                                    behavior: HitTestBehavior.opaque,
                                    onTap: () =>
                                        setState(() => _useCm = !_useCm),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          _useCm ? 'cm' : 'in',
                                          style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                            color: FloColors.textPrimary,
                                          ),
                                        ),
                                        const SizedBox(height: 10),
                                        Text(
                                          _useCm ? 'ft/in' : 'cm',
                                          style: const TextStyle(
                                            fontSize: 14,
                                            color: Color(0xFFA2A2A8),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                      child: SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () => widget.onNext(_displayValue),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: FloColors.primaryPink,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(999),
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
