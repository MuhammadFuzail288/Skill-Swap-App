import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class SkillCard extends StatelessWidget {
  final String name;
  final String offered;
  final String wanted;
  final String category;
  final IconData icon;
  final VoidCallback? onTap;

  const SkillCard({
    super.key,
    required this.name,
    required this.offered,
    required this.wanted,
    required this.category,
    required this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: const Color(0xFFE5EEEE),
                    child: Icon(icon, color: AppTheme.primaryColor),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const Icon(Icons.arrow_forward_ios, size: 16),
                ],
              ),
              const SizedBox(height: 14),
              Text('Can teach: $offered'),
              const SizedBox(height: 5),
              Text('Wants to learn: $wanted'),
              const SizedBox(height: 10),
              Chip(
                label: Text(category),
                backgroundColor: const Color(0xFFE5EEEE),
                side: BorderSide.none,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
