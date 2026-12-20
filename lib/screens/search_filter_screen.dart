import 'package:flutter/material.dart';

import '../data/categories.dart';
import '../data/skill_repository.dart';
import '../models/skill_post.dart';
import '../navigation/app_navigator.dart';
import '../theme/app_theme.dart';
import '../widgets/category_tag.dart';
import '../widgets/empty_state.dart';
import '../widgets/option_sheet.dart';
import '../widgets/responsive_body.dart';
import '../widgets/search_bar_field.dart';
import '../widgets/skill_card.dart';

enum SortOption { newest, oldest, alphabetical }

extension SortOptionLabel on SortOption {
  String get label {
    switch (this) {
      case SortOption.newest:
        return 'Newest';
      case SortOption.oldest:
        return 'Oldest';
      case SortOption.alphabetical:
        return 'Alphabetical';
    }
  }
}

/// S6 Search & Filter: search by skill name, filter by category, sort.
/// Works on the saved posts, so the empty state shows when nothing matches.
class SearchFilterScreen extends StatefulWidget {
  const SearchFilterScreen({super.key});

  @override
  State<SearchFilterScreen> createState() => _SearchFilterScreenState();
}

class _SearchFilterScreenState extends State<SearchFilterScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  String? _selectedCategory; // null means "All"
  SortOption _sort = SortOption.newest;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<SkillPost> get _results {
    final String query = _query.trim().toLowerCase();

    final List<SkillPost> list = SkillRepository.getAll().where((post) {
      final bool matchesQuery =
          query.isEmpty ||
          post.offeredSkill.toLowerCase().contains(query) ||
          post.wantedSkill.toLowerCase().contains(query);
      final bool matchesCategory =
          _selectedCategory == null || post.category == _selectedCategory;
      return matchesQuery && matchesCategory;
    }).toList();

    switch (_sort) {
      case SortOption.newest:
        list.sort((a, b) => b.createdDate.compareTo(a.createdDate));
      case SortOption.oldest:
        list.sort((a, b) => a.createdDate.compareTo(b.createdDate));
      case SortOption.alphabetical:
        list.sort(
          (a, b) => a.offeredSkill.toLowerCase().compareTo(
            b.offeredSkill.toLowerCase(),
          ),
        );
    }
    return list;
  }

  Future<void> _pickSort() async {
    final SortOption? selected = await showOptionSheet<SortOption>(
      context: context,
      title: 'Sort by',
      options: SortOption.values,
      labelOf: (option) => option.label,
      selected: _sort,
    );
    if (selected == null || !mounted) return;
    setState(() => _sort = selected);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search & Filter')),
      body: ResponsiveBody(
        // Rebuilds when the database changes (for example after a delete)
        child: ValueListenableBuilder(
          valueListenable: SkillRepository.listenable,
          builder: (context, box, child) {
            final List<SkillPost> results = _results;
            return _buildContent(results);
          },
        ),
      ),
    );
  }

  Widget _buildContent(List<SkillPost> results) {
    return ListView(
      padding: AppTheme.screenPadding,
      children: [
        SearchBarField(
          controller: _searchController,
          hint: 'Search by skill name',
          onChanged: (value) => setState(() => _query = value),
        ),
        const SizedBox(height: AppTheme.spaceSm),

        // Category filter chips
        Wrap(
          spacing: AppTheme.spaceSm,
          children: [
            CategoryTag(
              label: 'All',
              selected: _selectedCategory == null,
              onTap: () => setState(() => _selectedCategory = null),
            ),
            for (final category in skillCategories)
              CategoryTag(
                label: category,
                selected: _selectedCategory == category,
                onTap: () => setState(() => _selectedCategory = category),
              ),
          ],
        ),

        // Result count and sort selector
        Row(
          children: [
            Expanded(
              child: Text(
                '${results.length} ${results.length == 1 ? 'result' : 'results'}',
                style: AppTheme.bodyStyle,
              ),
            ),
            InkWell(
              onTap: _pickSort,
              borderRadius: BorderRadius.circular(AppTheme.radiusButton),
              child: Container(
                height: 48,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  border: Border.all(color: AppTheme.borderColor),
                  borderRadius: BorderRadius.circular(AppTheme.radiusButton),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Sort: ${_sort.label}', style: AppTheme.bodyStyle),
                    const SizedBox(width: AppTheme.spaceSm),
                    const Icon(Icons.keyboard_arrow_down_rounded),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppTheme.spaceSm),

        if (results.isEmpty)
          const EmptyState(
            icon: Icons.search_off_rounded,
            title: 'No results found',
            message: 'Try a different skill name or choose another category.',
          )
        else
          for (final post in results)
            SkillCard.fromPost(
              post,
              onTap: () => AppNavigator.openDetail(context, post),
            ),
      ],
    );
  }
}
