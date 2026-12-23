import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';
import '../widgets/flo_feather_logo.dart';
import '../widgets/flori_mascot.dart';

/// Matches Batch 8 Image 4 Screens 2-4 & Image 5 Screen 1:
/// Interactive Flori AI Chat ("Chat | Battery") with quick-reply prompts
/// and personalized charger/drainer replies.
class FloriChatScreen extends StatefulWidget {
  const FloriChatScreen({super.key});

  @override
  State<FloriChatScreen> createState() => _FloriChatScreenState();
}

class _FloriChatScreenState extends State<FloriChatScreen> {
  final List<(bool isUser, String text)> _messages = [
    (
      false,
      "Hey there!\nFirst things first: My name is Flori, and I'm your Well-Being Battery 👋\n\n"
          "It looks like a half-charged kind of day. Hopefully you feel ready to take on the day ahead 💪\n\n"
          'I can tell you about four key things:\n'
          '• Cycle phase\n• Symptoms\n• Sleep\n• Activity',
    ),
  ];

  void _ask(String prompt) {
    final String reply = switch (prompt) {
      'What boosts my battery most?' =>
        'Your clearest charger today is sleep: you got 8 hours, 7 minutes and '
            'your sleep score was good, close to your average of 8 hours, 12 minutes.\n\n'
            'Your happy mood is another bright spot, and your gym routine is part of '
            'your broader energy picture.',
      'Yeah, show me my drainers' =>
        'The main drain showing up today is fatigue, which can be common on period '
            'day 1 while estrogen and progesterone are low. Staying hydrated and taking '
            'light breaks can help.',
      _ =>
        "You're currently in your menstrual/follicular phase. Hormone levels are "
            'low right now and will start climbing steadily over the next few days.',
    };

    setState(() {
      _messages.add((true, prompt));
      _messages.add((false, reply));
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: FloColors.white,
        body: SafeArea(
          child: Column(
            children: [
              // Top header: close | Flo logo | Chat / Battery pill
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 6, 8, 6),
                child: Column(
                  children: [
                    const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        FloWordmark(width: 44, color: FloColors.primaryPink),
                        SizedBox(width: 2),
                        FloFeatherMark(size: 24, color: FloColors.primaryPink),
                      ],
                    ),
                    Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.of(context).pop(),
                          icon: const Icon(Icons.close_rounded, size: 26),
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            color: FloColors.inputFill,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: FloColors.white,
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: const Text(
                                  'Chat',
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              GestureDetector(
                                onTap: () => Navigator.of(context).pop(),
                                child: const Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 6,
                                  ),
                                  child: Text(
                                    'Battery',
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w500,
                                      color: FloColors.textMuted,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Spacer(),
                        const SizedBox(width: 48),
                      ],
                    ),
                  ],
                ),
              ),

              // Compact Flori header
              const FloriMascot(
                pose: FloriPose.curious,
                height: 92,
                showFeather: false,
              ),
              const Divider(height: 12, color: Color(0xFFEEEEF1)),

              // Chat messages list
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.fromLTRB(18, 10, 18, 12),
                  itemCount: _messages.length,
                  itemBuilder: (context, index) {
                    final (isUser, text) = _messages[index];
                    return Align(
                      alignment:
                          isUser ? Alignment.centerRight : Alignment.centerLeft,
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: EdgeInsets.symmetric(
                          horizontal: isUser ? 16 : 4,
                          vertical: isUser ? 11 : 6,
                        ),
                        decoration: isUser
                            ? BoxDecoration(
                                color: FloColors.primaryPink,
                                borderRadius: BorderRadius.circular(999),
                              )
                            : null,
                        child: Text(
                          text,
                          style: TextStyle(
                            fontSize: 14,
                            height: 1.44,
                            color: isUser ? Colors.white : FloColors.textBody,
                            fontWeight:
                                isUser ? FontWeight.w600 : FontWeight.w400,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              // Quick-reply prompt pills
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    _QuickPromptPill(
                      'Yeah, show me my drainers',
                      onTap: () => _ask('Yeah, show me my drainers'),
                    ),
                    const SizedBox(height: 8),
                    _QuickPromptPill(
                      "How's my cycle phase today?",
                      onTap: () => _ask("How's my cycle phase today?"),
                    ),
                    const SizedBox(height: 8),
                    _QuickPromptPill(
                      'What boosts my battery most?',
                      onTap: () => _ask('What boosts my battery most?'),
                    ),
                  ],
                ),
              ),

              const Padding(
                padding: EdgeInsets.only(bottom: 12),
                child: Text(
                  'Not medical advice. AI can make mistakes. Privacy Notice',
                  style: TextStyle(
                    fontSize: 10.5,
                    color: FloColors.textMuted,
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

class _QuickPromptPill extends StatelessWidget {
  const _QuickPromptPill(this.label, {required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFFF6F1F9),
      borderRadius: BorderRadius.circular(999),
      child: InkWell(
        borderRadius: BorderRadius.circular(999),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Color(0xFF9E3A85),
            ),
          ),
        ),
      ),
    );
  }
}
