import 'package:flutter/material.dart';

import '../data/skill_repository.dart';
import '../navigation/app_navigator.dart';
import '../theme/app_theme.dart';
import '../widgets/add_skill_fab.dart';
import '../widgets/empty_state.dart';
import '../widgets/responsive_body.dart';
import '../widgets/skill_card.dart';

/// S2 Skill List: all posts from the database.
class SkillListScreen extends StatelessWidget {
  const SkillListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('All Skill Posts'),
        actions: [
          IconButton(
            tooltip: 'Search and filter',
            icon: const Icon(Icons.filter_list_rounded),
            onPressed: () => AppNavigator.goToTab(AppNavigator.searchTab),
          ),
        ],
      ),
      body: ResponsiveBody(
        // Rebuilds by itself whenever the database changes
        child: ValueListenableBuilder(
          valueListenable: SkillRepository.listenable,
          builder: (context, box, child) {
            final posts = SkillRepository.getAll();
            if (posts.isEmpty) {
              return const EmptyState(
                icon: Icons.swap_horiz_rounded,
                title: 'No skill posts yet',
                message: 'Tap the + button to add the first one.',
              );
            }
            return ListView.builder(
              padding: AppTheme.listPadding,
              itemCount: posts.length,
              itemBuilder: (context, index) {
                final post = posts[index];
                return SkillCard.fromPost(
                  post,
                  onTap: () => AppNavigator.openDetail(context, post),
                );
              },
            );
          },
        ),
      ),
      floatingActionButton: const AddSkillFab(),
    );
  }
}
