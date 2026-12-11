import 'package:flutter/material.dart';

import '../models/skill_post.dart';
import '../widgets/skill_card.dart';

class HomeScreen extends StatelessWidget {
  final List<SkillPost> skills;
  final VoidCallback onViewAll;
  final VoidCallback onAdd;
  final Function(SkillPost) onSkillTap;

  const HomeScreen({
    super.key,
    required this.skills,
    required this.onViewAll,
    required this.onAdd,
    required this.onSkillTap,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Skill Swap',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_outlined),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Hello, Student!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            const Text('Learn something new. Share what you know.'),
            const SizedBox(height: 22),

            TextField(
              readOnly: true,
              onTap: onViewAll,
              decoration: const InputDecoration(
                hintText: 'Search skills...',
                prefixIcon: Icon(Icons.search),
              ),
            ),

            const SizedBox(height: 25),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Recent Skill Posts',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                TextButton(onPressed: onViewAll, child: const Text('View All')),
              ],
            ),

            const SizedBox(height: 10),

            if (skills.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(30),
                  child: Text('No skill posts available yet.'),
                ),
              )
            else
              ...skills
                  .take(3)
                  .map(
                    (skill) => SkillCard(
                      name: skill.name,
                      offered: skill.offered,
                      wanted: skill.wanted,
                      category: skill.category,
                      icon: Icons.school_outlined,
                      onTap: () => onSkillTap(skill),
                    ),
                  ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: onAdd,
                icon: const Icon(Icons.add),
                label: const Text('Share Your Skill'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
