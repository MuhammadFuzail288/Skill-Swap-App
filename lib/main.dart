import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'data/skill_repository.dart';
import 'screens/main_shell.dart';
import 'services/notification_service.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Open the local database before the first screen is built.
  await SkillRepository.init();

  // A notification problem must never stop the app from starting.
  try {
    await NotificationService.init();
  } catch (e) {
    debugPrint('Notifications could not start: $e');
  }

  runApp(const SkillSwapApp());
}

class SkillSwapApp extends StatelessWidget {
  const SkillSwapApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Skill Swap',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const MainShell(),
    );
  }
}
