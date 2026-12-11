import 'package:flutter/material.dart';

import 'theme/app_theme.dart';
import 'screens/app_shell.dart';

void main() {
  runApp(const SkillSwapApp());
}

class SkillSwapApp extends StatelessWidget {
  const SkillSwapApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Skill Swap App',
      theme: AppTheme.lightTheme,
      home: const AppShell(),
    );
  }
}
