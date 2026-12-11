import 'package:flutter/material.dart';

import '../models/skill_post.dart';
import '../widgets/custom_button.dart';

class SkillDetailScreen extends StatelessWidget {
  final SkillPost skill;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const SkillDetailScreen({
    super.key,
    required this.skill,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Skill Details')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: CircleAvatar(
                radius: 45,
                backgroundColor: const Color(0xFFE5EEEE),
                child: const Icon(
                  Icons.person,
                  size: 45,
                  color: Color(0xFF3C6E71),
                ),
              ),
            ),

            const SizedBox(height: 15),

            Center(
              child: Text(
                skill.name,
                style: const TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 25),

            _detail('Skill Offered', skill.offered),
            _detail('Skill Wanted', skill.wanted),
            _detail('Category', skill.category),
            _detail('Description', skill.description),
            _detail('Session Date', skill.sessionDate),

            const SizedBox(height: 30),

            CustomButton(
              text: 'Edit Skill',
              icon: Icons.edit,
              onPressed: onEdit,
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (dialogContext) => AlertDialog(
                      title: const Text('Delete Skill'),
                      content: const Text(
                        'Are you sure you want to delete this skill?',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(dialogContext),
                          child: const Text('Cancel'),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pop(dialogContext);
                            onDelete();
                          },
                          child: const Text(
                            'Delete',
                            style: TextStyle(color: Colors.red),
                          ),
                        ),
                      ],
                    ),
                  );
                },
                icon: const Icon(Icons.delete_outline),
                label: const Text('Delete Skill'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _detail(String title, String value) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: Color(0xFF3C6E71),
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(value),
          ],
        ),
      ),
    );
  }
}
