import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Pill-shaped category tag.
/// Without [onTap] it is a plain tag (cards, detail screen).
/// With [onTap] it is a filter chip (Search & Filter screen) with a
/// 48 dp touch area; [selected] fills it with the primary colour.
class CategoryTag extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback? onTap;

  const CategoryTag({
    super.key,
    required this.label,
    this.selected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final Widget chip = Container(
      constraints: const BoxConstraints(minHeight: 32),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: selected ? AppTheme.primaryColor : AppTheme.tagBackgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: AppTheme.captionStyle.copyWith(
              color: selected ? Colors.white : AppTheme.secondaryColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );

    if (onTap == null) return chip;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: chip,
      ),
    );
  }
}
