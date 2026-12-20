import 'package:flutter/material.dart';

import '../data/skill_repository.dart';
import '../models/skill_post.dart';
import '../services/notification_service.dart';
import '../utils/save_message.dart';
import '../widgets/skill_form.dart';

/// S4 Edit Skill: the same form, pre-filled. Saves changes to the database
/// and updates the reminder.
class EditSkillScreen extends StatelessWidget {
  final SkillPost post;

  const EditSkillScreen({super.key, required this.post});

  Future<void> _save(BuildContext context, SkillPost updated) async {
    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);

    // UPDATE in the database, then replace the reminder
    await SkillRepository.update(updated);
    final bool reminderSet = await NotificationService.scheduleReminder(
      updated,
    );

    messenger.showSnackBar(
      SnackBar(
        content: Text(
          updated.sessionDateTime == null
              ? 'Changes saved'
              : saveMessage(updated, reminderSet: reminderSet),
        ),
      ),
    );
    navigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Skill Post')),
      body: SkillForm(
        initialPost: post,
        submitLabel: 'Save changes',
        onSubmit: (updated) => _save(context, updated),
        onCancel: () => Navigator.of(context).pop(),
      ),
    );
  }
}
