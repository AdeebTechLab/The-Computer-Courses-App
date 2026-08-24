import 'package:flutter/material.dart';

enum ButtonVariant { filled, outlined }

class CustomButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final ButtonVariant variant;
  final IconData? icon;
  final bool expanded;
  final double? width;
  final double? height;

  const CustomButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = ButtonVariant.filled,
    this.icon,
    this.expanded = false,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    final child = Row(
      mainAxisSize: expanded ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(label),
        if (icon != null) ...[
          const SizedBox(width: 8),
          Icon(icon, size: 18),
        ],
      ],
    );

    final btnWidth = expanded ? double.infinity : width;

    if (variant == ButtonVariant.outlined) {
      return SizedBox(
        width: btnWidth,
        height: height ?? 48,
        child: OutlinedButton(
          onPressed: onPressed,
          child: child,
        ),
      );
    }

    return SizedBox(
      width: btnWidth,
      height: height ?? 48,
      child: ElevatedButton(
        onPressed: onPressed,
        child: child,
      ),
    );
  }
}
