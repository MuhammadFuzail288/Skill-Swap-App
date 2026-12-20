import 'package:flutter/material.dart';

import '../data/skill_repository.dart';
import '../models/skill_post.dart';
import '../navigation/app_navigator.dart';
import '../services/notification_service.dart';
import '../utils/save_message.dart';
import '../widgets/skill_form.dart';

/// S3 Add Skill: saves a new post in the database and sets the reminder.
class AddSkillScreen extends StatelessWidget {
  const AddSkillScreen({super.key});

  Future<void> _save(BuildContext context, SkillPost post) async {
    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);

    // CREATE in the database, then set the reminder (if a session was chosen)
    final SkillPost saved = await SkillRepository.add(post);
    final bool reminderSet = await NotificationService.scheduleReminder(saved);

    messenger.showSnackBar(
      SnackBar(content: Text(saveMessage(saved, reminderSet: reminderSet))),
    );
    navigator.pop();
    AppNavigator.goToTab(AppNavigator.skillsTab);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Skill Post')),
      body: SkillForm(
        submitLabel: 'Save',
        onSubmit: (post) => _save(context, post),
      ),
    );
  }
}
