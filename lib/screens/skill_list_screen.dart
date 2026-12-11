import 'package:flutter/material.dart';

import '../models/skill_post.dart';
import '../widgets/skill_card.dart';

class SkillListScreen extends StatelessWidget {
  final List<SkillPost> skills;
  final Function(SkillPost) onSkillTap;
  final VoidCallback onAdd;

  const SkillListScreen({
    super.key,
    required this.skills,
    required this.onSkillTap,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('All Skills'),
        actions: [IconButton(onPressed: onAdd, icon: const Icon(Icons.add))],
      ),
      body: skills.isEmpty
          ? const Center(child: Text('No skills found. Add your first skill!'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: skills.length,
              itemBuilder: (context, index) {
                final skill = skills[index];

                return SkillCard(
                  name: skill.name,
                  offered: skill.offered,
                  wanted: skill.wanted,
                  category: skill.category,
                  icon: Icons.school_outlined,
                  onTap: () => onSkillTap(skill),
                );
              },
            ),
    );
  }
}
