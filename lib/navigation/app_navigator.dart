import 'package:flutter/material.dart';

import '../models/skill_post.dart';
import '../screens/add_skill_screen.dart';
import '../screens/edit_skill_screen.dart';
import '../screens/skill_detail_screen.dart';

/// All navigation of the app in one place (matches the screen flow diagram).
class AppNavigator {
  AppNavigator._();

  static const int homeTab = 0;
  static const int skillsTab = 1;
  static const int searchTab = 2;

  /// The tab shown by the bottom navigation bar.
  static final ValueNotifier<int> currentTab = ValueNotifier<int>(homeTab);

  static void goToTab(int index) {
    currentTab.value = index;
  }

  static void openAdd(BuildContext context) {
    Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (_) => const AddSkillScreen()));
  }

  static void openDetail(BuildContext context, SkillPost post) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => SkillDetailScreen(post: post)),
    );
  }

  static void openEdit(BuildContext context, SkillPost post) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => EditSkillScreen(post: post)),
    );
  }
}
