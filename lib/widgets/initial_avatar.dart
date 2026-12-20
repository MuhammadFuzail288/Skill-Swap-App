import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Round teal avatar showing the first letter of a name (or an icon).
class InitialAvatar extends StatelessWidget {
  final String name;
  final double radius;
  final IconData? icon;

  const InitialAvatar({
    super.key,
    required this.name,
    this.radius = 22,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final String initial = name.trim().isEmpty
        ? '?'
        : name.trim().substring(0, 1).toUpperCase();

    return CircleAvatar(
      radius: radius,
      backgroundColor: AppTheme.primaryColor,
      child: icon != null
          ? Icon(icon, color: Colors.white)
          : Text(
              initial,
              style: TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: radius * 0.9,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
    );
  }
}
