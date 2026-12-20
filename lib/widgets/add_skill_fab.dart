import 'package:flutter/material.dart';

import '../navigation/app_navigator.dart';

/// The + button that opens the Add Skill screen (Home and Skill List).
class AddSkillFab extends StatelessWidget {
  const AddSkillFab({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      tooltip: 'Add skill post',
      onPressed: () => AppNavigator.openAdd(context),
      child: const Icon(Icons.add_rounded),
    );
  }
}
