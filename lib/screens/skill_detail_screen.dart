import 'package:flutter/material.dart';

import '../data/skill_repository.dart';
import '../models/skill_post.dart';
import '../navigation/app_navigator.dart';
import '../services/notification_service.dart';
import '../theme/app_theme.dart';
import '../utils/date_format.dart';
import '../widgets/category_tag.dart';
import '../widgets/initial_avatar.dart';
import '../widgets/responsive_body.dart';

/// S5 Skill Detail: full information about one post, with Edit and Delete.
class SkillDetailScreen extends StatelessWidget {
  final SkillPost post;

  const SkillDetailScreen({super.key, required this.post});

  Future<void> _confirmDelete(BuildContext context) async {
    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);

    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppTheme.backgroundColor,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTheme.radiusCard),
        ),
        title: const Text(
          'Delete skill post?',
          style: AppTheme.subheadingStyle,
        ),
        content: Text(
          'The post by ${post.name} will be removed.',
          style: AppTheme.bodyStyle,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.errorColor,
            ),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      final int id = post.id;
      navigator.pop();
      // DELETE from the database and remove its reminder
      await NotificationService.cancelReminder(id);
      await SkillRepository.delete(id);
      AppNavigator.goToTab(AppNavigator.skillsTab);
      messenger.showSnackBar(
        const SnackBar(content: Text('Skill post deleted')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Always show the latest saved version (it changes after an edit).
    return ValueListenableBuilder(
      valueListenable: SkillRepository.listenable,
      builder: (context, box, child) {
        final SkillPost? current = SkillRepository.getById(post.id);
        if (current == null) {
          // The post was just deleted and this screen is closing.
          return const Scaffold(body: SizedBox.shrink());
        }
        return _buildScreen(context, current);
      },
    );
  }

  Widget _buildScreen(BuildContext context, SkillPost post) {
    final DateTime? session = post.sessionDateTime;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Skill Details'),
        actions: [
          IconButton(
            tooltip: 'Edit post',
            icon: const Icon(Icons.edit_rounded),
            onPressed: () => AppNavigator.openEdit(context, post),
          ),
          IconButton(
            tooltip: 'Delete post',
            icon: const Icon(Icons.delete_rounded),
            onPressed: () => _confirmDelete(context),
          ),
        ],
      ),
      body: ResponsiveBody(
        child: ListView(
          padding: AppTheme.screenPadding,
          children: [
            Row(
              children: [
                InitialAvatar(name: post.name, radius: 28),
                const SizedBox(width: AppTheme.spaceMd),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(post.name, style: AppTheme.headingStyle),
                      const SizedBox(height: 4),
                      CategoryTag(label: post.category),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppTheme.spaceLg),
            _InfoCard(title: 'Can teach', value: post.offeredSkill),
            const SizedBox(height: 12),
            _InfoCard(title: 'Wants to learn', value: post.wantedSkill),
            const SizedBox(height: 12),
            _InfoCard(
              title: 'Description',
              value: post.description.isEmpty
                  ? 'No description added.'
                  : post.description,
              large: false,
            ),
            const SizedBox(height: 12),
            _SessionCard(session: session),
            const SizedBox(height: AppTheme.spaceMd),
            Text(
              'Posted on ${formatDate(post.createdDate)}',
              style: AppTheme.captionStyle,
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String title;
  final String value;
  final bool large;

  const _InfoCard({
    required this.title,
    required this.value,
    this.large = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppTheme.spaceMd),
      decoration: BoxDecoration(
        color: AppTheme.backgroundColor,
        borderRadius: BorderRadius.circular(AppTheme.radiusCard),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTheme.captionStyle),
          const SizedBox(height: 4),
          Text(
            value,
            style: large ? AppTheme.subheadingStyle : AppTheme.bodyStyle,
          ),
        ],
      ),
    );
  }
}

class _SessionCard extends StatelessWidget {
  final DateTime? session;

  const _SessionCard({required this.session});

  @override
  Widget build(BuildContext context) {
    final bool hasSession = session != null;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppTheme.spaceMd),
      decoration: BoxDecoration(
        color: AppTheme.backgroundColor,
        borderRadius: BorderRadius.circular(AppTheme.radiusCard),
        border: Border.all(
          color: hasSession ? AppTheme.primaryColor : AppTheme.borderColor,
          width: hasSession ? 2 : 1,
        ),
      ),
      child: Row(
        children: [
          Icon(
            hasSession
                ? Icons.notifications_active_rounded
                : Icons.notifications_off_rounded,
            color: hasSession ? AppTheme.primaryColor : AppTheme.textColor,
          ),
          const SizedBox(width: AppTheme.spaceMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Session reminder', style: AppTheme.subheadingStyle),
                Text(
                  hasSession ? formatDateTime(session!) : 'No session planned',
                  style: AppTheme.bodyStyle,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
