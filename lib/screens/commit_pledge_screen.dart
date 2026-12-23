import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';
import '../widgets/flo_feather_logo.dart';

/// Matches Batch 4 Image 3, Screen 4:
/// "I, <Name>, will use Flo to / improve my relationship with my period..."
/// with interactive press-and-hold glowing pink Flo fingerprint button.
class CommitPledgeScreen extends StatefulWidget {
  const CommitPledgeScreen({
    super.key,
    required this.userName,
    required this.onCommitted,
  });

  final String userName;
  final VoidCallback onCommitted;

  @override
  State<CommitPledgeScreen> createState() => _CommitPledgeScreenState();
}

class _CommitPledgeScreenState extends State<CommitPledgeScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _holdController;

  @override
  void initState() {
    super.initState();
    _holdController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          HapticFeedback.mediumImpact();
          widget.onCommitted();
        }
      });
  }

  @override
  void dispose() {
    _holdController.dispose();
    super.dispose();
  }

  void _startHold() {
    _holdController.forward();
  }

  void _cancelHold() {
    if (_holdController.status != AnimationStatus.completed) {
      _holdController.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    final displayName =
        widget.userName.trim().isEmpty ? 'friend' : widget.userName.trim();

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: const Color(0xFFFBF0EC),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: Column(
              children: [
                const Spacer(flex: 2),
                Text(
                  'I, $displayName, will use Flo to',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 22.5,
                    fontWeight: FontWeight.w800,
                    color: FloColors.textPrimary,
                    letterSpacing: -0.4,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'improve my relationship with my period, know my\n'
                  'body better and be ready for anything.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14.5,
                    color: FloColors.textBody,
                    height: 1.44,
                  ),
                ),
                const Spacer(flex: 3),

                // Press-and-hold glowing circular Flo fingerprint button
                Listener(
                  onPointerDown: (_) => _startHold(),
                  onPointerUp: (_) => _cancelHold(),
                  onPointerCancel: (_) => _cancelHold(),
                  child: AnimatedBuilder(
                    animation: _holdController,
                    builder: (context, child) {
                      final scale = 1.0 - (_holdController.value * 0.06);
                      return Transform.scale(
                        scale: scale,
                        child: SizedBox(
                          width: 148,
                          height: 148,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              // Outer soft pink glow
                              Container(
                                width: 132,
                                height: 132,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: FloColors.primaryPink.withOpacity(
                                        0.28 + _holdController.value * 0.30,
                                      ),
                                      blurRadius: 34,
                                      spreadRadius: 10,
                                    ),
                                  ],
                                ),
                              ),
                              // Progress ring
                              SizedBox(
                                width: 126,
                                height: 126,
                                child: CircularProgressIndicator(
                                  value: _holdController.value,
                                  strokeWidth: 5,
                                  backgroundColor:
                                      Colors.white.withOpacity(0.35),
                                  valueColor:
                                      const AlwaysStoppedAnimation<Color>(
                                    Colors.white,
                                  ),
                                ),
                              ),
                              // Solid pink inner circle
                              Container(
                                width: 108,
                                height: 108,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: FloColors.primaryPink,
                                ),
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    Icon(
                                      Icons.fingerprint_rounded,
                                      size: 74,
                                      color: Colors.white.withOpacity(0.68),
                                    ),
                                    const FloFeatherMark(
                                      size: 38,
                                      color: Colors.white,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 22),
                const Text(
                  'Tap and hold on the\nFlo logo to commit.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: FloColors.primaryPink,
                    height: 1.32,
                  ),
                ),
                const Spacer(flex: 3),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
