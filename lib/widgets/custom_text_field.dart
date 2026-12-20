import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Shared text input used on the Add and Edit forms.
/// Supports validation (form-error state), read-only picker fields and
/// a suffix icon.
class CustomTextField extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController? controller;
  final TextInputType keyboardType;
  final int maxLines;
  final int? maxLength;
  final String? Function(String?)? validator;
  final bool readOnly;
  final VoidCallback? onTap;
  final Widget? suffixIcon;
  final TextInputAction? textInputAction;

  const CustomTextField({
    super.key,
    required this.label,
    required this.hint,
    this.controller,
    this.keyboardType = TextInputType.text,
    this.maxLines = 1,
    this.maxLength,
    this.validator,
    this.readOnly = false,
    this.onTap,
    this.suffixIcon,
    this.textInputAction,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      maxLength: maxLength,
      validator: validator,
      readOnly: readOnly,
      onTap: onTap,
      textInputAction: textInputAction,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      style: AppTheme.bodyStyle,
      decoration: AppTheme.fieldDecoration(
        label: label,
        hint: hint,
        suffixIcon: suffixIcon,
      ),
    );
  }
}
