import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Rounded search field. On Home it is read-only and opens the Search tab;
/// on the Search & Filter screen it is editable.
class SearchBarField extends StatelessWidget {
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final bool readOnly;
  final String hint;

  const SearchBarField({
    super.key,
    this.controller,
    this.onChanged,
    this.onTap,
    this.readOnly = false,
    this.hint = 'Search skills...',
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      onTap: onTap,
      readOnly: readOnly,
      textInputAction: TextInputAction.search,
      style: AppTheme.bodyStyle,
      decoration: AppTheme.fieldDecoration(
        hint: hint,
        radius: AppTheme.radiusPill,
        prefixIcon: const Icon(Icons.search_rounded, color: AppTheme.textColor),
      ),
    );
  }
}
