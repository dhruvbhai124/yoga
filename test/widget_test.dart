import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:yoga_asana_guide/data/yoga_poses_data.dart';
import 'package:yoga_asana_guide/main.dart';
import 'package:yoga_asana_guide/models/yoga_pose.dart';

void main() {
  test('All yoga poses include complete guidance and existing image assets', () {
    expect(kYogaPoses.length, 18);
    for (final pose in kYogaPoses) {
      expect(pose.sanskritName, isNotEmpty);
      expect(pose.englishName, isNotEmpty);
      expect(pose.whyToDo, isNotEmpty, reason: '${pose.id} missing whyToDo');
      expect(pose.whenToDo, isNotEmpty, reason: '${pose.id} missing whenToDo');
      expect(
        pose.whenNotToDo,
        isNotEmpty,
        reason: '${pose.id} missing whenNotToDo',
      );
      expect(pose.howToDo, isNotEmpty, reason: '${pose.id} missing howToDo');
      expect(
        File(pose.imageAsset).existsSync(),
        isTrue,
        reason: 'Missing bundled asset: ${pose.imageAsset}',
      );
    }
  });

  testWidgets('Home screen renders catalog, filters, and pose detail guidance', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const YogaAsanaApp());

    expect(find.text('PranaFlow Yoga Guide'), findsOneWidget);
    expect(find.text('Tadasana'), findsAtLeastNWidgets(1));

    // Filter by Backbends category
    await tester.tap(find.text(YogaCategory.backbends.label));
    await tester.pumpAndSettle();

    expect(find.text('Bhujangasana'), findsOneWidget);
    expect(find.text('Tadasana'), findsNothing);

    // Ensure card is visible before tapping and open Cobra Pose detail screen
    await tester.ensureVisible(find.text('Bhujangasana'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Bhujangasana'));
    await tester.pumpAndSettle();

    expect(find.text('Cobra Pose'), findsOneWidget);
    expect(find.text('Why to Do'), findsAtLeastNWidgets(1));
    expect(find.text('When to Do'), findsAtLeastNWidgets(1));
    expect(find.text('When NOT to Do'), findsAtLeastNWidgets(1));
    expect(find.text('How to Do'), findsAtLeastNWidgets(1));

    // Open guided timer sheet
    await tester.tap(find.textContaining('Start Guided Timer'));
    await tester.pumpAndSettle();

    expect(find.text('Start Hold'), findsOneWidget);
  });

  testWidgets('Search filters poses by English name and cautions', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1024, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const YogaAsanaApp());

    await tester.enterText(find.byType(EditableText), 'Tree Pose');
    await tester.pumpAndSettle();

    expect(find.text('Vrikshasana'), findsOneWidget);
    expect(find.text('Tree Pose'), findsOneWidget);
    expect(find.text('1 pose'), findsOneWidget);
  });
}
