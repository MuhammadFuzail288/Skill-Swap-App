import 'package:flutter/material.dart';

import '../models/skill_post.dart';
import '../widgets/skill_card.dart';

class SearchFilterScreen extends StatefulWidget {
  final List<SkillPost> skills;
  final Function(SkillPost) onSkillTap;

  const SearchFilterScreen({
    super.key,
    required this.skills,
    required this.onSkillTap,
  });

  @override
  State<SearchFilterScreen> createState() => _SearchFilterScreenState();
}

class _SearchFilterScreenState extends State<SearchFilterScreen> {
  String query = '';
  String selectedCategory = 'All';
  String sortBy = 'Name';

  final categories = [
    'All',
    'Programming',
    'Design',
    'Language Learning',
    'Business',
    'Other',
  ];

  @override
  Widget build(BuildContext context) {
    final filteredSkills = widget.skills.where((skill) {
      final search = query.toLowerCase();

      final matchesSearch =
          skill.name.toLowerCase().contains(search) ||
          skill.offered.toLowerCase().contains(search) ||
          skill.wanted.toLowerCase().contains(search) ||
          skill.category.toLowerCase().contains(search);

      final matchesCategory =
          selectedCategory == 'All' || skill.category == selectedCategory;

      return matchesSearch && matchesCategory;
    }).toList();

    if (sortBy == 'Name') {
      filteredSkills.sort((a, b) => a.name.compareTo(b.name));
    } else if (sortBy == 'Category') {
      filteredSkills.sort((a, b) => a.category.compareTo(b.category));
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Search & Filter')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              onChanged: (value) {
                setState(() => query = value);
              },
              decoration: InputDecoration(
                hintText: 'Search skills...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() => query = '');
                  },
                  icon: const Icon(Icons.clear),
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'Filter by Category',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),

            const SizedBox(height: 10),

            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: categories.map((item) {
                return ChoiceChip(
                  label: Text(item),
                  selected: selectedCategory == item,
                  onSelected: (selected) {
                    setState(() => selectedCategory = item);
                  },
                );
              }).toList(),
            ),

            const SizedBox(height: 15),

            Row(
              children: [
                const Text('Sort by:'),
                const SizedBox(width: 12),
                DropdownButton<String>(
                  value: sortBy,
                  items: const [
                    DropdownMenuItem(value: 'Name', child: Text('Name')),
                    DropdownMenuItem(
                      value: 'Category',
                      child: Text('Category'),
                    ),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => sortBy = value);
                    }
                  },
                ),
              ],
            ),

            const Divider(),

            Text(
              '${filteredSkills.length} results found',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Expanded(
              child: filteredSkills.isEmpty
                  ? const Center(child: Text('No matching skills found.'))
                  : ListView.builder(
                      itemCount: filteredSkills.length,
                      itemBuilder: (context, index) {
                        final skill = filteredSkills[index];

                        return SkillCard(
                          name: skill.name,
                          offered: skill.offered,
                          wanted: skill.wanted,
                          category: skill.category,
                          icon: Icons.school_outlined,
                          onTap: () => widget.onSkillTap(skill),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
