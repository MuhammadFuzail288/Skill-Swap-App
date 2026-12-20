import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Bottom sheet with a list of options. Used for the category picker
/// (Add / Edit) and the sort picker (Search & Filter).
Future<T?> showOptionSheet<T>({
  required BuildContext context,
  required String title,
  required List<T> options,
  required String Function(T) labelOf,
  T? selected,
}) {
  return showModalBottomSheet<T>(
    context: context,
    backgroundColor: AppTheme.backgroundColor,
    showDragHandle: true,
    builder: (sheetContext) {
      return SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppTheme.spaceMd,
                0,
                AppTheme.spaceMd,
                AppTheme.spaceSm,
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(title, style: AppTheme.subheadingStyle),
              ),
            ),
            for (final option in options)
              ListTile(
                title: Text(labelOf(option), style: AppTheme.bodyStyle),
                trailing: option == selected
                    ? const Icon(
                        Icons.check_rounded,
                        color: AppTheme.primaryColor,
                      )
                    : null,
                onTap: () => Navigator.pop(sheetContext, option),
              ),
          ],
        ),
      );
    },
  );
}
