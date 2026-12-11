import 'package:flutter/material.dart';

import '../models/skill_post.dart';
import '../data/dummy_data.dart';
import 'home_screen.dart';
import 'skill_list_screen.dart';
import 'search_filter_screen.dart';
import 'add_skill_screen.dart';
import 'edit_skill_screen.dart';
import 'skill_detail_screen.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int selectedIndex = 0;

  late List<SkillPost> skills;

  @override
  void initState() {
    super.initState();
    skills = dummySkills
        .map(
          (skill) => SkillPost(
            id: skill.id,
            name: skill.name,
            offered: skill.offered,
            wanted: skill.wanted,
            category: skill.category,
            description: skill.description,
            sessionDate: skill.sessionDate,
          ),
        )
        .toList();
  }

  void openDetails(SkillPost skill) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SkillDetailScreen(
          skill: skill,
          onEdit: () => editSkill(skill),
          onDelete: () => deleteSkill(skill),
        ),
      ),
    );
  }

  Future<void> addSkill() async {
    final result = await Navigator.push<SkillPost>(
      context,
      MaterialPageRoute(builder: (_) => const AddSkillScreen()),
    );

    if (result != null) {
      setState(() {
        skills.add(result);
      });
    }
  }

  Future<void> editSkill(SkillPost skill) async {
    final result = await Navigator.push<SkillPost>(
      context,
      MaterialPageRoute(builder: (_) => EditSkillScreen(skill: skill)),
    );

    if (result != null) {
      setState(() {
        skill.name = result.name;
        skill.offered = result.offered;
        skill.wanted = result.wanted;
        skill.category = result.category;
        skill.description = result.description;
        skill.sessionDate = result.sessionDate;
      });
    }
  }

  void deleteSkill(SkillPost skill) {
    setState(() {
      skills.removeWhere((item) => item.id == skill.id);
    });

    Navigator.pop(context);

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Skill deleted successfully')));
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(
        skills: skills,
        onViewAll: () => setState(() => selectedIndex = 1),
        onSkillTap: openDetails,
        onAdd: addSkill,
      ),
      SkillListScreen(skills: skills, onSkillTap: openDetails, onAdd: addSkill),
      SearchFilterScreen(skills: skills, onSkillTap: openDetails),
    ];

    return Scaffold(
      body: IndexedStack(index: selectedIndex, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.people_outline),
            selectedIcon: Icon(Icons.people),
            label: 'Skills',
          ),
          NavigationDestination(
            icon: Icon(Icons.search),
            selectedIcon: Icon(Icons.search),
            label: 'Search',
          ),
        ],
      ),
      floatingActionButton: selectedIndex == 2
          ? null
          : FloatingActionButton(
              onPressed: addSkill,
              backgroundColor: const Color(0xFF3C6E71),
              foregroundColor: Colors.white,
              child: const Icon(Icons.add),
            ),
    );
  }
}
