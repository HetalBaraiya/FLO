import 'package:flutter/material.dart';
import '../theme/flo_theme.dart';

/// Full-pill primary action button used for "Next" and "Continue".
class FloPrimaryButton extends StatelessWidget {
  const FloPrimaryButton({
    super.key,
    required this.label,
    required this.enabled,
    required this.onPressed,
    this.width = 160,
    this.height = 52,
  });

  final String label;
  final bool enabled;
  final VoidCallback? onPressed;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: enabled ? FloColors.primaryPink : FloColors.disabledPink,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(999),
            onTap: enabled ? onPressed : null,
            child: Center(
              child: Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.1,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Full-pill peach-pink-purple gradient button used on Premium & Gift screens.
class FloGradientButton extends StatelessWidget {
  const FloGradientButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.subtitle,
    this.width = double.infinity,
    this.height = 52,
  });

  final String label;
  final String? subtitle;
  final VoidCallback onPressed;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [
              Color(0xFFF6A58A),
              Color(0xFFEC4A89),
              Color(0xFF9C35C6),
            ],
          ),
          borderRadius: BorderRadius.circular(999),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(999),
            onTap: onPressed,
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle!,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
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
