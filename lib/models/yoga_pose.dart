import 'package:flutter/material.dart';

/// Categories of yoga asanas represented in the app.
enum YogaCategory {
  standing('Standing', Icons.accessibility_new_rounded),
  backbends('Backbends', Icons.wb_sunny_outlined),
  forwardAndInversions('Forward & Inversions', Icons.swap_vert_rounded),
  coreAndBalance('Core & Balance', Icons.balance_rounded),
  seatedAndTwists('Seated & Twists', Icons.self_improvement_rounded),
  restorative('Restorative', Icons.spa_outlined);

  const YogaCategory(this.label, this.icon);

  final String label;
  final IconData icon;
}

/// Skill / intensity level for a yoga pose.
enum DifficultyLevel {
  beginner('Beginner', Color(0xFF2D6A4F)),
  intermediate('Intermediate', Color(0xFFB57614)),
  advanced('Advanced', Color(0xFFB84A39));

  const DifficultyLevel(this.label, this.color);

  final String label;
  final Color color;
}

/// Immutable data model representing a single yoga pose with full guidance.
class YogaPose {
  const YogaPose({
    required this.id,
    required this.sanskritName,
    required this.englishName,
    required this.category,
    required this.difficulty,
    required this.duration,
    required this.recommendedHoldSeconds,
    required this.imageAsset,
    required this.summary,
    required this.whyToDo,
    required this.whenToDo,
    required this.whenNotToDo,
    required this.howToDo,
    required this.breathingTip,
    required this.targetAreas,
  });

  final String id;
  final String sanskritName;
  final String englishName;
  final YogaCategory category;
  final DifficultyLevel difficulty;
  final String duration;
  final int recommendedHoldSeconds;
  final String imageAsset;
  final String summary;

  /// Benefits and reasons to practice this pose.
  final List<String> whyToDo;

  /// Optimal timing, readiness, and conditions for practicing this pose.
  final List<String> whenToDo;

  /// Contraindications, injuries, and situations when the pose should be avoided or modified.
  final List<String> whenNotToDo;

  /// Ordered step-by-step alignment instructions.
  final List<String> howToDo;

  final String breathingTip;
  final List<String> targetAreas;
}
