import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Shared button: filled (primary), outlined (secondary) or destructive.
/// Used on Add, Edit and (through the form) on both form screens.
class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final IconData? icon;
  final bool outlined;
  final bool destructive;
  final bool expanded;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.icon,
    this.outlined = false,
    this.destructive = false,
    this.expanded = true,
  });

  @override
  Widget build(BuildContext context) {
    final Widget label = Text(text);
    final Widget? iconWidget = icon == null ? null : Icon(icon);
    final ButtonStyle? filledStyle = destructive
        ? ElevatedButton.styleFrom(backgroundColor: AppTheme.errorColor)
        : null;

    final Widget button;
    if (outlined) {
      button = iconWidget == null
          ? OutlinedButton(onPressed: onPressed, child: label)
          : OutlinedButton.icon(
              onPressed: onPressed,
              icon: iconWidget,
              label: label,
            );
    } else {
      button = iconWidget == null
          ? ElevatedButton(
              onPressed: onPressed,
              style: filledStyle,
              child: label,
            )
          : ElevatedButton.icon(
              onPressed: onPressed,
              style: filledStyle,
              icon: iconWidget,
              label: label,
            );
    }

    return expanded ? SizedBox(width: double.infinity, child: button) : button;
  }
}
