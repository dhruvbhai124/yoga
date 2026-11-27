import 'package:flutter/material.dart';

import '../data/yoga_poses_data.dart';
import '../models/yoga_pose.dart';
import '../theme/app_theme.dart';
import '../widgets/pose_card.dart';
import '../widgets/pose_image.dart';
import 'pose_detail_screen.dart';

/// Main catalog screen showing all yoga poses with search, category,
/// difficulty, and favorites filtering.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  String _searchQuery = '';
  YogaCategory? _selectedCategory;
  DifficultyLevel? _selectedDifficulty;
  bool _favoritesOnly = false;
  final Set<String> _favoriteIds = <String>{'tadasana', 'balasana'};

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _toggleFavorite(String poseId) {
    setState(() {
      if (_favoriteIds.contains(poseId)) {
        _favoriteIds.remove(poseId);
      } else {
        _favoriteIds.add(poseId);
      }
    });
  }

  List<YogaPose> get _filteredPoses {
    final query = _searchQuery.trim().toLowerCase();
    return kYogaPoses.where((pose) {
      if (_favoritesOnly && !_favoriteIds.contains(pose.id)) {
        return false;
      }
      if (_selectedCategory != null && pose.category != _selectedCategory) {
        return false;
      }
      if (_selectedDifficulty != null &&
          pose.difficulty != _selectedDifficulty) {
        return false;
      }
      if (query.isEmpty) return true;

      final searchableText = [
        pose.sanskritName,
        pose.englishName,
        pose.summary,
        pose.category.label,
        ...pose.targetAreas,
        ...pose.whyToDo,
        ...pose.whenToDo,
        ...pose.whenNotToDo,
      ].join(' ').toLowerCase();

      return searchableText.contains(query);
    }).toList();
  }

  void _openPoseDetail(YogaPose pose) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => PoseDetailScreen(
          pose: pose,
          isFavorite: _favoriteIds.contains(pose.id),
          onToggleFavorite: () => _toggleFavorite(pose.id),
        ),
      ),
    );
  }

  void _clearFilters() {
    _searchController.clear();
    setState(() {
      _searchQuery = '';
      _selectedCategory = null;
      _selectedDifficulty = null;
      _favoritesOnly = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final poses = _filteredPoses;
    final hasActiveFilters =
        _searchQuery.isNotEmpty ||
        _selectedCategory != null ||
        _selectedDifficulty != null ||
        _favoritesOnly;

    final featuredPose = kYogaPoses[DateTime.now().day % kYogaPoses.length];

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1180),
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 18, 16, 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildHeader(),
                        const SizedBox(height: 16),
                        _buildSearchBar(),
                        const SizedBox(height: 12),
                        _buildCategoryChips(),
                        const SizedBox(height: 10),
                        _buildDifficultyAndCountRow(
                          poses.length,
                          hasActiveFilters,
                        ),
                        if (!hasActiveFilters) ...[
                          const SizedBox(height: 16),
                          _FeaturedPoseBanner(
                            pose: featuredPose,
                            onTap: () => _openPoseDetail(featuredPose),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                if (poses.isEmpty)
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: _buildEmptyState(),
                  )
                else
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(16, 6, 16, 32),
                    sliver: SliverLayoutBuilder(
                      builder: (context, constraints) {
                        final width = constraints.crossAxisExtent;
                        final crossAxisCount = width >= 960
                            ? 3
                            : (width >= 600 ? 2 : 1);

                        return SliverGrid(
                          delegate: SliverChildBuilderDelegate(
                            (context, index) {
                              final pose = poses[index];
                              return PoseCard(
                                pose: pose,
                                isFavorite: _favoriteIds.contains(pose.id),
                                onTap: () => _openPoseDetail(pose),
                                onToggleFavorite: () =>
                                    _toggleFavorite(pose.id),
                              );
                            },
                            childCount: poses.length,
                          ),
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: crossAxisCount,
                                mainAxisSpacing: 14,
                                crossAxisSpacing: 14,
                                mainAxisExtent: 356,
                              ),
                        );
                      },
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: AppTheme.primarySage,
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Icon(
            Icons.self_improvement_rounded,
            color: Colors.white,
            size: 26,
          ),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'PranaFlow Yoga Guide',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.textPrimary,
                  letterSpacing: -0.4,
                ),
              ),
              Text(
                'Why, when, when not to do & how to practice every asana',
                style: TextStyle(
                  fontSize: 13,
                  color: AppTheme.textSecondary,
                ),
              ),
            ],
          ),
        ),
        FilterChip(
          avatar: Icon(
            _favoritesOnly
                ? Icons.favorite_rounded
                : Icons.favorite_border_rounded,
            size: 16,
            color: _favoritesOnly ? Colors.white : AppTheme.accentTerracotta,
          ),
          label: Text(
            'Saved (${_favoriteIds.length})',
            style: TextStyle(
              color: _favoritesOnly ? Colors.white : AppTheme.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
          selected: _favoritesOnly,
          selectedColor: AppTheme.accentTerracotta,
          checkmarkColor: Colors.white,
          showCheckmark: false,
          onSelected: (selected) {
            setState(() => _favoritesOnly = selected);
          },
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return TextField(
      controller: _searchController,
      onChanged: (value) => setState(() => _searchQuery = value),
      decoration: InputDecoration(
        hintText:
            'Search pose, benefit, body part, or caution (e.g. Cobra, back pain, morning)...',
        prefixIcon: const Icon(Icons.search_rounded, color: AppTheme.primarySage),
        suffixIcon: _searchQuery.isEmpty
            ? null
            : IconButton(
                tooltip: 'Clear search',
                icon: const Icon(Icons.close_rounded),
                onPressed: () {
                  _searchController.clear();
                  setState(() => _searchQuery = '');
                },
              ),
      ),
    );
  }

  Widget _buildCategoryChips() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          ChoiceChip(
            label: Text(
              'All (${kYogaPoses.length})',
              style: TextStyle(
                color: _selectedCategory == null
                    ? Colors.white
                    : AppTheme.textPrimary,
              ),
            ),
            selected: _selectedCategory == null,
            selectedColor: AppTheme.primarySage,
            showCheckmark: false,
            onSelected: (_) => setState(() => _selectedCategory = null),
          ),
          const SizedBox(width: 8),
          ...YogaCategory.values.map((category) {
            final isSelected = _selectedCategory == category;
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                avatar: Icon(
                  category.icon,
                  size: 16,
                  color: isSelected ? Colors.white : AppTheme.primarySage,
                ),
                label: Text(
                  category.label,
                  style: TextStyle(
                    color: isSelected ? Colors.white : AppTheme.textPrimary,
                  ),
                ),
                selected: isSelected,
                selectedColor: AppTheme.primarySage,
                showCheckmark: false,
                onSelected: (_) {
                  setState(() {
                    _selectedCategory = isSelected ? null : category;
                  });
                },
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildDifficultyAndCountRow(int count, bool hasActiveFilters) {
    return Row(
      children: [
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                const Text(
                  'Level:',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textSecondary,
                  ),
                ),
                const SizedBox(width: 8),
                ...DifficultyLevel.values.map((level) {
                  final isSelected = _selectedDifficulty == level;
                  return Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: ChoiceChip(
                      label: Text(
                        level.label,
                        style: TextStyle(
                          fontSize: 12,
                          color: isSelected ? Colors.white : level.color,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      selected: isSelected,
                      selectedColor: level.color,
                      showCheckmark: false,
                      visualDensity: VisualDensity.compact,
                      onSelected: (_) {
                        setState(() {
                          _selectedDifficulty = isSelected ? null : level;
                        });
                      },
                    ),
                  );
                }),
              ],
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          '$count ${count == 1 ? 'pose' : 'poses'}',
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppTheme.textSecondary,
          ),
        ),
        if (hasActiveFilters) ...[
          const SizedBox(width: 6),
          TextButton(
            onPressed: _clearFilters,
            child: const Text('Reset'),
          ),
        ],
      ],
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.spa_outlined,
              size: 52,
              color: AppTheme.primarySage,
            ),
            const SizedBox(height: 14),
            const Text(
              'No matching yoga poses found',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Try clearing your filters or searching by Sanskrit name, English name, or benefit.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppTheme.textSecondary),
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: _clearFilters,
              style: FilledButton.styleFrom(
                backgroundColor: AppTheme.primarySage,
              ),
              child: const Text('Show All Poses'),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeaturedPoseBanner extends StatelessWidget {
  const _FeaturedPoseBanner({
    required this.pose,
    required this.onTap,
  });

  final YogaPose pose;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.sandSurface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppTheme.borderSoft),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              SizedBox(
                width: 96,
                height: 96,
                child: PoseImage(
                  pose: pose,
                  borderRadius: 16,
                  useHero: false,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.primarySage,
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: const Text(
                        'DAILY FEATURED ASANA',
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.6,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${pose.sanskritName} · ${pose.englishName}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16.5,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      pose.whyToDo.first,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        height: 1.38,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
                color: AppTheme.primarySage,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
