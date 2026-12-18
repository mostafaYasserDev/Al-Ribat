import 'dart:io';

import 'package:al_ribat/core/theme/app_theme.dart';
import 'package:al_ribat/core/ui/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Both themes define soft secondaryContainer distinct from secondary',
      () {
    final light = AppTheme.lightTheme.colorScheme;
    final dark = AppTheme.darkTheme.colorScheme;

    expect(light.secondaryContainer, isNot(light.secondary));
    expect(dark.secondaryContainer, isNot(dark.secondary));
    expect(light.onSecondaryContainer, isNot(light.secondaryContainer));
    expect(dark.onSecondaryContainer, isNot(dark.secondaryContainer));
  });

  test(
      'Golden reference sheets avoid raw Material ChoiceChip/FilterChip/Checkbox',
      () {
    const guardedPaths = [
      'lib/features/projects/presentation/widgets/bulk_assign_tasks_sheet.dart',
      'lib/features/projects/presentation/widgets/project_templates_sheet.dart',
    ];
    const forbidden = [
      'ChoiceChip(',
      'FilterChip(',
      'CheckboxListTile(',
    ];

    for (final path in guardedPaths) {
      final content = File(path).readAsStringSync();
      for (final pattern in forbidden) {
        expect(
          content.contains(pattern),
          isFalse,
          reason: '$path should use design_system.dart instead of $pattern',
        );
      }
    }
  });

  testWidgets('Design system primitives render cleanly in RTL light and dark',
      (tester) async {
    for (final theme in [AppTheme.lightTheme, AppTheme.darkTheme]) {
      await tester.pumpWidget(
        MaterialApp(
          theme: theme,
          home: Directionality(
            textDirection: TextDirection.rtl,
            child: Scaffold(
              body: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const AppSheetHeader(
                    icon: Icons.auto_awesome_rounded,
                    title: 'عنوان تجريبي',
                    subtitle: 'وصف مختصر',
                  ),
                  EdgeFadeHorizontalList(
                    children: [
                      SelectablePill(
                        label: 'اختيار 1',
                        selected: true,
                        color: theme.colorScheme.primary,
                        icon: Icons.folder_rounded,
                        onTap: () {},
                      ),
                      SelectablePill(
                        label: 'اختيار 2',
                        selected: false,
                        color: theme.colorScheme.primary,
                        onTap: () {},
                      ),
                    ],
                  ),
                  InsetGroupedCard(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        children: [
                          CircularCheckToggle(
                            checked: true,
                            color: theme.colorScheme.primary,
                          ),
                          const SizedBox(width: 8),
                          SoftActionButton(
                            label: 'متابعة',
                            color: theme.colorScheme.primary,
                            onTap: () {},
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    }
  });
}
