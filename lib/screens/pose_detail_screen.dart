import 'package:flutter/material.dart';

import '../models/yoga_pose.dart';
import '../theme/app_theme.dart';
import '../widgets/pose_image.dart';
import '../widgets/practice_timer_sheet.dart';

/// Detailed guide view for a single yoga pose showing image, why to do,
/// when to do, when NOT to do, and step-by-step how to do instructions.
class PoseDetailScreen extends StatefulWidget {
  const PoseDetailScreen({
    super.key,
    required this.pose,
    required this.isFavorite,
    required this.onToggleFavorite,
  });

  final YogaPose pose;
  final bool isFavorite;
  final VoidCallback onToggleFavorite;

  @override
  State<PoseDetailScreen> createState() => _PoseDetailScreenState();
}

class _PoseDetailScreenState extends State<PoseDetailScreen> {
  final _whyKey = GlobalKey();
  final _whenKey = GlobalKey();
  final _avoidKey = GlobalKey();
  final _howKey = GlobalKey();

  late bool _isFavorite;

  @override
  void initState() {
    super.initState();
    _isFavorite = widget.isFavorite;
  }

  void _scrollToSection(GlobalKey key) {
    final targetContext = key.currentContext;
    if (targetContext == null) return;
    Scrollable.ensureVisible(
      targetContext,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOutCubic,
      alignment: 0.05,
    );
  }

  void _openTimerSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppTheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => PracticeTimerSheet(pose: widget.pose),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pose = widget.pose;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          pose.sanskritName,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        actions: [
          IconButton(
            tooltip: _isFavorite ? 'Remove favorite' : 'Save favorite',
            onPressed: () {
              setState(() => _isFavorite = !_isFavorite);
              widget.onToggleFavorite();
            },
            icon: Icon(
              _isFavorite
                  ? Icons.favorite_rounded
                  : Icons.favorite_border_rounded,
              color: _isFavorite
                  ? AppTheme.accentTerracotta
                  : AppTheme.textPrimary,
            ),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 880),
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeroCard(pose),
                const SizedBox(height: 16),
                _buildQuickJumpBar(),
                const SizedBox(height: 18),
                _GuidanceSectionCard(
                  key: _whyKey,
                  title: 'Why to Do',
                  subtitle: 'Physical & mental benefits',
                  icon: Icons.check_circle_outline_rounded,
                  accentColor: AppTheme.whyAccent,
                  bgColor: AppTheme.whyBg,
                  items: pose.whyToDo,
                ),
                const SizedBox(height: 16),
                _GuidanceSectionCard(
                  key: _whenKey,
                  title: 'When to Do',
                  subtitle: 'Best timing & ideal readiness',
                  icon: Icons.wb_twilight_rounded,
                  accentColor: AppTheme.whenAccent,
                  bgColor: AppTheme.whenBg,
                  items: pose.whenToDo,
                ),
                const SizedBox(height: 16),
                _GuidanceSectionCard(
                  key: _avoidKey,
                  title: 'When NOT to Do',
                  subtitle: 'Contraindications & safety cautions',
                  icon: Icons.warning_amber_rounded,
                  accentColor: AppTheme.avoidAccent,
                  bgColor: AppTheme.avoidBg,
                  items: pose.whenNotToDo,
                ),
                const SizedBox(height: 16),
                _HowToDoCard(
                  key: _howKey,
                  steps: pose.howToDo,
                  breathingTip: pose.breathingTip,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeroCard(YogaPose pose) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 640;

        final imageWidget = SizedBox(
          width: isWide ? 280 : double.infinity,
          height: isWide ? 280 : 250,
          child: PoseImage(
            pose: pose,
            borderRadius: 18,
            fit: BoxFit.contain,
          ),
        );

        final infoWidget = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _PillTag(
                  icon: pose.category.icon,
                  label: pose.category.label,
                  color: AppTheme.primarySage,
                  bgColor: AppTheme.sandSurface,
                ),
                _PillTag(
                  icon: Icons.signal_cellular_alt_rounded,
                  label: pose.difficulty.label,
                  color: pose.difficulty.color,
                  bgColor: pose.difficulty.color.withValues(alpha: 0.12),
                ),
                _PillTag(
                  icon: Icons.timer_outlined,
                  label: pose.duration,
                  color: AppTheme.textPrimary,
                  bgColor: AppTheme.sandSurface,
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              pose.sanskritName,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w800,
                color: AppTheme.textPrimary,
                letterSpacing: -0.4,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              pose.englishName,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppTheme.accentTerracotta,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              pose.summary,
              style: const TextStyle(
                fontSize: 14.5,
                height: 1.5,
                color: AppTheme.textSecondary,
              ),
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: pose.targetAreas
                  .map(
                    (area) => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.background,
                        borderRadius: BorderRadius.circular(100),
                        border: Border.all(color: AppTheme.borderSoft),
                      ),
                      child: Text(
                        area,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: isWide ? null : double.infinity,
              child: FilledButton.icon(
                onPressed: _openTimerSheet,
                icon: const Icon(Icons.play_circle_outline_rounded),
                label: Text(
                  'Start Guided Timer (${pose.recommendedHoldSeconds}s)',
                ),
                style: FilledButton.styleFrom(
                  backgroundColor: AppTheme.primarySage,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 13,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
          ],
        );

        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: isWide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      imageWidget,
                      const SizedBox(width: 22),
                      Expanded(child: infoWidget),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      imageWidget,
                      const SizedBox(height: 16),
                      infoWidget,
                    ],
                  ),
          ),
        );
      },
    );
  }

  Widget _buildQuickJumpBar() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _JumpButton(
            label: 'Why to Do',
            color: AppTheme.whyAccent,
            bgColor: AppTheme.whyBg,
            icon: Icons.check_circle_outline_rounded,
            onTap: () => _scrollToSection(_whyKey),
          ),
          const SizedBox(width: 8),
          _JumpButton(
            label: 'When to Do',
            color: AppTheme.whenAccent,
            bgColor: AppTheme.whenBg,
            icon: Icons.wb_twilight_rounded,
            onTap: () => _scrollToSection(_whenKey),
          ),
          const SizedBox(width: 8),
          _JumpButton(
            label: 'When NOT to Do',
            color: AppTheme.avoidAccent,
            bgColor: AppTheme.avoidBg,
            icon: Icons.warning_amber_rounded,
            onTap: () => _scrollToSection(_avoidKey),
          ),
          const SizedBox(width: 8),
          _JumpButton(
            label: 'How to Do',
            color: AppTheme.howAccent,
            bgColor: AppTheme.howBg,
            icon: Icons.format_list_numbered_rounded,
            onTap: () => _scrollToSection(_howKey),
          ),
        ],
      ),
    );
  }
}

class _PillTag extends StatelessWidget {
  const _PillTag({
    required this.icon,
    required this.label,
    required this.color,
    required this.bgColor,
  });

  final IconData icon;
  final String label;
  final Color color;
  final Color bgColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class _JumpButton extends StatelessWidget {
  const _JumpButton({
    required this.label,
    required this.color,
    required this.bgColor,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final Color color;
  final Color bgColor;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      avatar: Icon(icon, size: 16, color: color),
      label: Text(
        label,
        style: TextStyle(color: color, fontWeight: FontWeight.w700),
      ),
      backgroundColor: bgColor,
      side: BorderSide(color: color.withValues(alpha: 0.25)),
      onPressed: onTap,
    );
  }
}

class _GuidanceSectionCard extends StatelessWidget {
  const _GuidanceSectionCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accentColor,
    required this.bgColor,
    required this.items,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color accentColor;
  final Color bgColor;
  final List<String> items;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: bgColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: accentColor, size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: accentColor,
                        ),
                      ),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            ...items.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(top: 6),
                      width: 7,
                      height: 7,
                      decoration: BoxDecoration(
                        color: accentColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        item,
                        style: const TextStyle(
                          fontSize: 14.5,
                          height: 1.48,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HowToDoCard extends StatelessWidget {
  const _HowToDoCard({
    super.key,
    required this.steps,
    required this.breathingTip,
  });

  final List<String> steps;
  final String breathingTip;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppTheme.howBg,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.format_list_numbered_rounded,
                    color: AppTheme.howAccent,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'How to Do',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: AppTheme.howAccent,
                        ),
                      ),
                      Text(
                        'Step-by-step alignment & breathing guide',
                        style: TextStyle(
                          fontSize: 12.5,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...List.generate(steps.length, (index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 26,
                      height: 26,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        color: AppTheme.howBg,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '${index + 1}',
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                          color: AppTheme.howAccent,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Text(
                          steps[index],
                          style: const TextStyle(
                            fontSize: 14.5,
                            height: 1.48,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
            const SizedBox(height: 6),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppTheme.whyBg,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.air_rounded,
                    size: 20,
                    color: AppTheme.whyAccent,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Breathing Cue',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.whyAccent,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          breathingTip,
                          style: const TextStyle(
                            fontSize: 13.5,
                            height: 1.42,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
