import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';
import '../widgets/flo_primary_button.dart';

/// Matches Batch 8 Images 1, 2, 3 & 5:
/// Full interactive "Today / Cycle day 19" logger with Search, quick feeling circles,
/// Menstrual flow, Sex & sex drive, Symptoms, Vaginal discharge, Pills, Water +/-,
/// Weight wheel sheet, Basal temperature wheel sheet, Notes editor, and sticky Apply button.
class DailyLogScreen extends StatefulWidget {
  const DailyLogScreen({super.key});

  @override
  State<DailyLogScreen> createState() => _DailyLogScreenState();
}

class _DailyLogScreenState extends State<DailyLogScreen> {
  final Set<String> _selected = {'Cramps', 'Fatigue'};
  String? _selectedFlow;
  int _waterOz = 8;
  double _weightLbs = 131.5;
  double _tempF = 97.52;
  String _notes = '';

  static const List<String> _flowOptions = [
    'Light',
    'Medium',
    'Heavy',
    'Blood Clots',
  ];
  static const List<String> _sexOptions = [
    "Didn't have sex",
    'Protected sex',
    'Unprotected sex',
    'Oral sex',
    'Sensual touch',
    'Sex toys',
    'Orgasm',
    'No orgasm',
  ];
  static const List<String> _symptomOptions = [
    'Everything is fine',
    'Cramps',
    'Tender breasts',
    'Headache',
    'Acne',
    'Backache',
    'Fatigue',
    'Cravings',
    'Insomnia',
    'Abdominal pain',
    'Vaginal itching',
    'Vaginal dryness',
    'Hot flashes',
    'Night sweats',
    'Joint pain',
    'Brain fog',
    'Dry skin',
    'Dry eyes',
  ];
  static const List<String> _dischargeOptions = [
    'No discharge',
    'Creamy',
    'Watery',
    'Sticky',
    'Egg white',
  ];
  static const List<String> _pillOptions = [
    'Taken on time',
    "Yesterday's pill",
  ];

  void _toggle(String item) {
    setState(() {
      if (_selected.contains(item)) {
        _selected.remove(item);
      } else {
        _selected.add(item);
      }
    });
  }

  void _showWeightSheet() {
    int whole = _weightLbs.floor();
    int dec = ((_weightLbs - whole) * 10).round().clamp(0, 9);
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: FloColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.of(sheetCtx).pop(),
                          icon: const Icon(Icons.close_rounded),
                        ),
                        const Expanded(
                          child: Text(
                            'Log your weight',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(width: 48),
                      ],
                    ),
                    SizedBox(
                      height: 150,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: 72,
                            child: ListWheelScrollView.useDelegate(
                              itemExtent: 34,
                              physics: const FixedExtentScrollPhysics(),
                              controller: FixedExtentScrollController(
                                initialItem: whole - 90,
                              ),
                              onSelectedItemChanged: (i) =>
                                  setSheetState(() => whole = 90 + i),
                              childDelegate: ListWheelChildBuilderDelegate(
                                childCount: 160,
                                builder: (_, i) => Center(
                                  child: Text(
                                    '${90 + i}',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: 90 + i == whole
                                          ? FontWeight.w700
                                          : FontWeight.w400,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const Text(
                            '.',
                            style: TextStyle(
                                fontSize: 22, fontWeight: FontWeight.w700),
                          ),
                          SizedBox(
                            width: 48,
                            child: ListWheelScrollView.useDelegate(
                              itemExtent: 34,
                              physics: const FixedExtentScrollPhysics(),
                              controller: FixedExtentScrollController(
                                initialItem: dec,
                              ),
                              onSelectedItemChanged: (i) =>
                                  setSheetState(() => dec = i),
                              childDelegate: ListWheelChildBuilderDelegate(
                                childCount: 10,
                                builder: (_, i) => Center(
                                  child: Text(
                                    '$i',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: i == dec
                                          ? FontWeight.w700
                                          : FontWeight.w400,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          const Text(
                            'lbs.',
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    FloPrimaryButton(
                      label: 'Done',
                      enabled: true,
                      width: double.infinity,
                      height: 48,
                      onPressed: () {
                        setState(() => _weightLbs = whole + dec / 10);
                        Navigator.of(sheetCtx).pop();
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showTempSheet() {
    int whole = _tempF.floor();
    int dec = ((_tempF - whole) * 100).round().clamp(0, 99);
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: FloColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.of(sheetCtx).pop(),
                          icon: const Icon(Icons.close_rounded),
                        ),
                        const Expanded(
                          child: Text(
                            'Log basal temperature',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(width: 48),
                      ],
                    ),
                    SizedBox(
                      height: 150,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: 60,
                            child: ListWheelScrollView.useDelegate(
                              itemExtent: 34,
                              physics: const FixedExtentScrollPhysics(),
                              controller: FixedExtentScrollController(
                                initialItem: whole - 95,
                              ),
                              onSelectedItemChanged: (i) =>
                                  setSheetState(() => whole = 95 + i),
                              childDelegate: ListWheelChildBuilderDelegate(
                                childCount: 8,
                                builder: (_, i) => Center(
                                  child: Text(
                                    '${95 + i}',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: 95 + i == whole
                                          ? FontWeight.w700
                                          : FontWeight.w400,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const Text(
                            '.',
                            style: TextStyle(
                                fontSize: 22, fontWeight: FontWeight.w700),
                          ),
                          SizedBox(
                            width: 56,
                            child: ListWheelScrollView.useDelegate(
                              itemExtent: 34,
                              physics: const FixedExtentScrollPhysics(),
                              controller: FixedExtentScrollController(
                                initialItem: dec,
                              ),
                              onSelectedItemChanged: (i) =>
                                  setSheetState(() => dec = i),
                              childDelegate: ListWheelChildBuilderDelegate(
                                childCount: 100,
                                builder: (_, i) => Center(
                                  child: Text(
                                    i.toString().padLeft(2, '0'),
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: i == dec
                                          ? FontWeight.w700
                                          : FontWeight.w400,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Text(
                            '°F',
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    FloPrimaryButton(
                      label: 'Done',
                      enabled: true,
                      width: double.infinity,
                      height: 48,
                      onPressed: () {
                        setState(() => _tempF = whole + dec / 100);
                        Navigator.of(sheetCtx).pop();
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _openNotesEditor() {
    final controller = TextEditingController(text: _notes);
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: FloColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) {
        return Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            16,
            20,
            MediaQuery.of(sheetCtx).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () => Navigator.of(sheetCtx).pop(),
                    icon: const Icon(Icons.close_rounded),
                  ),
                  TextButton(
                    onPressed: controller.clear,
                    child: const Text(
                      'Clear',
                      style: TextStyle(color: FloColors.primaryPink),
                    ),
                  ),
                ],
              ),
              const Text(
                'My notes',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: controller,
                maxLines: 5,
                autofocus: true,
                decoration: const InputDecoration(
                  hintText:
                      "Add notes, any extra symptoms, or how you've been feeling.",
                  border: InputBorder.none,
                ),
              ),
              const SizedBox(height: 16),
              FloPrimaryButton(
                label: 'Done',
                enabled: true,
                width: double.infinity,
                height: 48,
                onPressed: () {
                  setState(() => _notes = controller.text.trim());
                  Navigator.of(sheetCtx).pop();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F4F8),
        body: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 6, 8, 6),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.chevron_left_rounded, size: 30),
                    ),
                    const Column(
                      children: [
                        Text(
                          'Today',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          'Cycle day 19',
                          style: TextStyle(
                            fontSize: 11.5,
                            color: FloColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 48),
                  ],
                ),
              ),

              // Search bar
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
                child: Container(
                  height: 40,
                  decoration: BoxDecoration(
                    color: const Color(0xFFEBEAEF),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: const Row(
                    children: [
                      Icon(Icons.search_rounded,
                          size: 18, color: FloColors.textMuted),
                      SizedBox(width: 8),
                      Text(
                        'Search',
                        style: TextStyle(
                          fontSize: 14,
                          color: FloColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(14, 0, 14, 24),
                  child: Column(
                    children: [
                      _SectionCard(
                        title: 'Menstrual flow',
                        subtitle: 'Estimate your average daily flow',
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: _flowOptions
                              .map(
                                (o) => _LogChip(
                                  label: o,
                                  color: const Color(0xFFFDE6EE),
                                  borderColor: FloColors.primaryPink,
                                  selected: _selectedFlow == o,
                                  onTap: () =>
                                      setState(() => _selectedFlow = o),
                                ),
                              )
                              .toList(),
                        ),
                      ),
                      const SizedBox(height: 12),

                      _SectionCard(
                        title: 'Sex and sex drive',
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: _sexOptions
                              .map(
                                (o) => _LogChip(
                                  label: o,
                                  color: const Color(0xFFFCE8EE),
                                  borderColor: const Color(0xFFD63B59),
                                  selected: _selected.contains(o),
                                  onTap: () => _toggle(o),
                                ),
                              )
                              .toList(),
                        ),
                      ),
                      const SizedBox(height: 12),

                      _SectionCard(
                        title: 'Symptoms',
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: _symptomOptions
                              .map(
                                (o) => _LogChip(
                                  label: o,
                                  color: const Color(0xFFF5E6F3),
                                  borderColor: const Color(0xFF8B2E7A),
                                  selected: _selected.contains(o),
                                  onTap: () => _toggle(o),
                                ),
                              )
                              .toList(),
                        ),
                      ),
                      const SizedBox(height: 12),

                      _SectionCard(
                        title: 'Vaginal discharge',
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: _dischargeOptions
                              .map(
                                (o) => _LogChip(
                                  label: o,
                                  color: const Color(0xFFEEE8F8),
                                  borderColor: const Color(0xFF7B4EC9),
                                  selected: _selected.contains(o),
                                  onTap: () => _toggle(o),
                                ),
                              )
                              .toList(),
                        ),
                      ),
                      const SizedBox(height: 12),

                      _SectionCard(
                        title: 'Oral contraceptives (OC)',
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: _pillOptions
                              .map(
                                (o) => _LogChip(
                                  label: o,
                                  color: const Color(0xFFE3F2FA),
                                  borderColor: const Color(0xFF1E88C9),
                                  selected: _selected.contains(o),
                                  onTap: () => _toggle(o),
                                ),
                              )
                              .toList(),
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Water tracker
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: FloColors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Row(
                                    children: [
                                      Icon(Icons.water_drop_rounded,
                                          size: 18, color: Color(0xFF2896D6)),
                                      SizedBox(width: 6),
                                      Text(
                                        'Water',
                                        style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Text.rich(
                                    TextSpan(
                                      children: [
                                        TextSpan(
                                          text: '$_waterOz',
                                          style: const TextStyle(
                                            fontSize: 22,
                                            fontWeight: FontWeight.w800,
                                          ),
                                        ),
                                        const TextSpan(
                                          text: ' / 72 fl. oz.',
                                          style: TextStyle(
                                            fontSize: 13.5,
                                            color: FloColors.textMuted,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton.filledTonal(
                              onPressed: () => setState(
                                () => _waterOz = (_waterOz - 8).clamp(0, 72),
                              ),
                              icon: const Icon(Icons.remove_rounded),
                            ),
                            const SizedBox(width: 6),
                            IconButton.filledTonal(
                              onPressed: () => setState(
                                () => _waterOz = (_waterOz + 8).clamp(0, 72),
                              ),
                              icon: const Icon(Icons.add_rounded),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Weight card
                      _MetricEditCard(
                        icon: Icons.monitor_weight_outlined,
                        title: 'Weight',
                        value: '${_weightLbs.toStringAsFixed(1)} lbs.',
                        onEdit: _showWeightSheet,
                      ),
                      const SizedBox(height: 12),

                      // Basal temperature card
                      _MetricEditCard(
                        icon: Icons.thermostat_rounded,
                        title: 'Basal temperature',
                        value: '${_tempF.toStringAsFixed(2)} °F',
                        onEdit: _showTempSheet,
                      ),
                      const SizedBox(height: 12),

                      // Notes card
                      _MetricEditCard(
                        icon: Icons.sticky_note_2_outlined,
                        title: 'Notes',
                        value: _notes.isEmpty
                            ? "Add notes, any extra symptoms, or how you've been feeling."
                            : _notes,
                        muted: _notes.isEmpty,
                        onEdit: _openNotesEditor,
                      ),
                    ],
                  ),
                ),
              ),

              // Sticky bottom Apply pill
              Container(
                color: FloColors.white,
                padding: const EdgeInsets.fromLTRB(18, 10, 18, 16),
                child: FloPrimaryButton(
                  label: 'Apply',
                  enabled: true,
                  width: double.infinity,
                  height: 50,
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.title,
    required this.child,
    this.subtitle,
  });

  final String title;
  final String? subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: FloColors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 15.5,
              fontWeight: FontWeight.w700,
              color: FloColors.textPrimary,
            ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 2),
            Text(
              subtitle!,
              style: const TextStyle(
                fontSize: 12,
                color: FloColors.textMuted,
              ),
            ),
          ],
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}

class _LogChip extends StatelessWidget {
  const _LogChip({
    required this.label,
    required this.color,
    required this.borderColor,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final Color color;
  final Color borderColor;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: selected ? borderColor : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w500,
                color: FloColors.textPrimary,
              ),
            ),
            if (selected) ...[
              const SizedBox(width: 5),
              Icon(Icons.check_circle_rounded, size: 14, color: borderColor),
            ],
          ],
        ),
      ),
    );
  }
}

class _MetricEditCard extends StatelessWidget {
  const _MetricEditCard({
    required this.icon,
    required this.title,
    required this.value,
    required this.onEdit,
    this.muted = false,
  });

  final IconData icon;
  final String title;
  final String value;
  final VoidCallback onEdit;
  final bool muted;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: FloColors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: FloColors.textPrimary),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              IconButton(
                onPressed: onEdit,
                style: IconButton.styleFrom(
                  backgroundColor: FloColors.inputFill,
                  minimumSize: const Size(34, 34),
                ),
                icon: const Icon(Icons.edit_rounded, size: 16),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              fontSize: muted ? 13 : 20,
              fontWeight: muted ? FontWeight.w400 : FontWeight.w800,
              color: muted ? FloColors.textMuted : FloColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
