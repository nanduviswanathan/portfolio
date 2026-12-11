import 'package:flutter/material.dart';

/// Accent-tinted rounded square holding an icon.
class IconBadge extends StatelessWidget {
  final IconData icon;
  final double size;

  const IconBadge({super.key, required this.icon, this.size = 40});

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: accent.withAlpha(28),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(icon, color: accent, size: size * 0.5),
    );
  }
}
