import 'package:fish_id_india/core/services/archive_service.dart';
import 'package:fish_id_india/core/theme/app_theme.dart';
import 'package:fish_id_india/l10n/l10n.dart';
import 'package:fish_id_india/screens/metadata_form_screen.dart';
import 'package:fish_id_india/shared/models/index.dart';
// ignore: deprecated_member_use, see analysis_options.yaml
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart';

// ZSI relies on these details, so a mistake must be possible to take back:
// what the form shows when it is saved is what the report holds.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(ArchiveService.resetForTest);

  /// Opens the form on a report that already has details.
  Future<UploadRecord> open(
    WidgetTester tester, {
    double depth = 12,
    String place = 'Fish landing centre',
  }) async {
    tester.view.physicalSize = const Size(1200, 4000);
    addTearDown(tester.view.reset);
    final record = (await tester.runAsync(() async {
      final saved = await ArchiveService.archiveUpload(
        image: XFile('photo.jpg'),
        identifiedSpecies: 'Whale Shark',
        confidence: 0.9,
      );
      final detailed = saved.copyWith(
        habitatType: () => place,
        waterDepth: () => depth,
        behaviors: () => 'Condition: Alive. Caught in a net',
      );
      await ArchiveService.updateRecord(detailed);
      return detailed;
    }))!;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.theme,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: MetadataFormScreen(record: record),
      ),
    );
    return record;
  }

  Future<UploadRecord> save(WidgetTester tester, String id) async {
    await tester.tap(find.text('Save details'));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 200)),
    );
    await tester.pump();
    return ArchiveService.getById(id)!;
  }

  testWidgets('details that are cleared are removed from the report', (
    tester,
  ) async {
    final record = await open(tester);
    await tester.tap(find.text('Fish landing centre'));
    await tester.tap(find.text('Alive'));
    await tester.enterText(find.byType(TextFormField).first, '');
    await tester.enterText(find.byType(TextFormField).last, '');
    await tester.pump();

    final saved = await save(tester, record.id);
    expect(saved.habitatType, isNull);
    expect(saved.waterDepth, isNull);
    expect(saved.behaviors, isNull);
    expect(saved.identifiedSpecies, 'Whale Shark');
  });

  testWidgets('saving without changes keeps every detail', (tester) async {
    final record = await open(tester, depth: 12.25);
    final saved = await save(tester, record.id);
    expect(saved.habitatType, 'Fish landing centre');
    expect(saved.waterDepth, 12.25);
    expect(saved.behaviors, 'Condition: Alive. Caught in a net');
  });

  testWidgets('a place the form does not offer survives saving', (
    tester,
  ) async {
    final record = await open(tester, place: 'Coral reef');
    final saved = await save(tester, record.id);
    expect(saved.habitatType, 'Coral reef');
  });
}
