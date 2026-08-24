import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class AnimatedBackButton extends StatefulWidget {
  final VoidCallback onTap;

  const AnimatedBackButton({super.key, required this.onTap});

  @override
  State<AnimatedBackButton> createState() => _AnimatedBackButtonState();
}

class _AnimatedBackButtonState extends State<AnimatedBackButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) {
        setState(() => _isPressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _isPressed = false),
      child: AnimatedScale(
        scale: _isPressed ? 0.8 : 1.0,
        duration: const Duration(milliseconds: 100),
        child: const Icon(Icons.arrow_back_ios, size: 20, color: AppColors.textPrimary),
      ),
    );
  }
}
