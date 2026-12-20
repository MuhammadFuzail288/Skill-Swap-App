import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Keeps screen content centred and no wider than [AppTheme.maxContentWidth],
/// so the UI looks right on small phones and on large screens or tablets.
class ResponsiveBody extends StatelessWidget {
  final Widget child;

  const ResponsiveBody({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
        child: child,
      ),
    );
  }
}
