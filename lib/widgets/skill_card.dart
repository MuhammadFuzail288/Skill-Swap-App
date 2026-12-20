import 'package:flutter/material.dart';

import '../models/skill_post.dart';
import '../theme/app_theme.dart';
import 'category_tag.dart';
import 'initial_avatar.dart';

/// Shared card that shows one skill post.
/// Used on Home, Skill List and Search & Filter.
class SkillCard extends StatelessWidget {
  final String name;
  final String offered;
  final String wanted;
  final String category;
  final IconData? icon;
  final VoidCallback? onTap;

  const SkillCard({
    super.key,
    required this.name,
    required this.offered,
    required this.wanted,
    required this.category,
    this.icon,
    this.onTap,
  });

  /// Builds the card straight from a [SkillPost].
  factory SkillCard.fromPost(SkillPost post, {VoidCallback? onTap}) {
    return SkillCard(
      name: post.name,
      offered: post.offeredSkill,
      wanted: post.wantedSkill,
      category: post.category,
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 0,
      color: AppTheme.backgroundColor,
      surfaceTintColor: Colors.transparent,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTheme.radiusCard),
        side: const BorderSide(color: AppTheme.borderColor),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppTheme.spaceMd),
          child: Row(
            children: [
              InitialAvatar(name: name, icon: icon),
              const SizedBox(width: AppTheme.spaceMd),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: AppTheme.subheadingStyle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Can teach: $offered',
                      style: AppTheme.bodyStyle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      'Wants to learn: $wanted',
                      style: AppTheme.bodyStyle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: AppTheme.spaceSm),
                    CategoryTag(label: category),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right_rounded,
                color: AppTheme.textColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
