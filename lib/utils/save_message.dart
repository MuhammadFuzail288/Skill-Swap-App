import '../models/skill_post.dart';
import 'date_format.dart';

/// Text shown in the snackbar after a post is saved.
String saveMessage(SkillPost post, {required bool reminderSet}) {
  final session = post.sessionDateTime;
  if (session == null) return 'Skill post saved';
  if (reminderSet) {
    return 'Skill post saved. Reminder set for ${formatDateTime(session)}';
  }
  return 'Saved, but the reminder could not be set. '
      'Check the notification permission.';
}
