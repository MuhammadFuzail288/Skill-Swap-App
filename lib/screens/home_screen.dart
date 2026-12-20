import 'package:flutter/material.dart';

import '../data/skill_repository.dart';
import '../navigation/app_navigator.dart';
import '../theme/app_theme.dart';
import '../widgets/add_skill_fab.dart';
import '../widgets/empty_state.dart';
import '../widgets/responsive_body.dart';
import '../widgets/search_bar_field.dart';
import '../widgets/skill_card.dart';

/// S1 Home (start screen): greeting, search bar and the three newest posts.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Skill Swap'),
        actions: [
          IconButton(
            tooltip: 'Reminders',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Add a session date to a post to get a reminder',
                  ),
                ),
              );
            },
            icon: const Icon(Icons.notifications_none_rounded),
          ),
        ],
      ),
      body: ResponsiveBody(
        child: ValueListenableBuilder(
          valueListenable: SkillRepository.listenable,
          builder: (context, box, child) {
            final recentPosts = SkillRepository.getAll().take(3).toList();

            return SingleChildScrollView(
              padding: AppTheme.listPadding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Hello, Student!', style: AppTheme.headingStyle),
                  const SizedBox(height: 6),
                  const Text(
                    'Learn something new. Share what you know.',
                    style: AppTheme.bodyStyle,
                  ),
                  const SizedBox(height: AppTheme.spaceLg),

                  // Search bar: opens the Search & Filter tab
                  SearchBarField(
                    readOnly: true,
                    hint: 'Search skills...',
                    onTap: () => AppNavigator.goToTab(AppNavigator.searchTab),
                  ),
                  const SizedBox(height: AppTheme.spaceLg),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Flexible(
                        child: Text(
                          'Recent Skill Posts',
                          style: AppTheme.subheadingStyle,
                        ),
                      ),
                      TextButton(
                        onPressed: () =>
                            AppNavigator.goToTab(AppNavigator.skillsTab),
                        child: const Text('View All'),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppTheme.spaceSm),

                  if (recentPosts.isEmpty)
                    const EmptyState(
                      icon: Icons.swap_horiz_rounded,
                      title: 'No skill posts yet',
                      message: 'Tap the + button to add your first post.',
                    )
                  else
                    for (final post in recentPosts)
                      SkillCard.fromPost(
                        post,
                        onTap: () => AppNavigator.openDetail(context, post),
                      ),
                ],
              ),
            );
          },
        ),
      ),
      floatingActionButton: const AddSkillFab(),
    );
  }
}
