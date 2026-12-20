import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Friendly message shown when a list has nothing to show.
class EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;

  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppTheme.spaceLg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: const BoxDecoration(
              color: AppTheme.tagBackgroundColor,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 36, color: AppTheme.secondaryColor),
          ),
          const SizedBox(height: AppTheme.spaceMd),
          Text(
            title,
            style: AppTheme.subheadingStyle,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppTheme.spaceSm),
          Text(message, style: AppTheme.bodyStyle, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
