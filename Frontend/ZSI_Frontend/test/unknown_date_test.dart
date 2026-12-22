import 'package:fish_id_india/core/services/archive_service.dart';
import 'package:fish_id_india/core/theme/app_theme.dart';
import 'package:fish_id_india/l10n/l10n.dart';
import 'package:fish_id_india/screens/metadata_form_screen.dart';
import 'package:fish_id_india/screens/upload_history_screen.dart';
import 'package:fish_id_india/shared/models/index.dart';
// ignore: deprecated_member_use, see analysis_options.yaml
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart';

// A gallery photo may be old. Until someone says when the animal was seen, the
// report must not pass the upload time off as the sighting time.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(ArchiveService.resetForTest);

  Future<UploadRecord> save() => ArchiveService.archiveUpload(
    image: XFile('photo.jpg'),
    identifiedSpecies: 'Whale Shark',
    confidence: 0.9,
  );

  Future<void> show(WidgetTester tester, Widget screen) {
    tester.view.physicalSize = const Size(1200, 4000);
    addTearDown(tester.view.reset);
    return tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.theme,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: screen,
      ),
    );
  }

  testWidgets('saving other details does not invent a date', (tester) async {
    final record = (await tester.runAsync(save))!;
    expect(record.observationDateTime, isNull);
    await show(tester, MetadataFormScreen(record: record));
    expect(find.text('Set date'), findsOneWidget);
    await tester.tap(find.text('Alive'));
    await tester.tap(find.text('Save details'));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 200)),
    );
    await tester.pump();

    final saved = ArchiveService.getById(record.id)!;
    expect(saved.behaviors, startsWith('Condition: Alive.'));
    expect(saved.observationDateTime, isNull);
  });

  testWidgets('History says the date is not known', (tester) async {
    await tester.runAsync(save);
    await show(tester, const UploadHistoryScreen());
    await tester.pump();
    expect(find.textContaining('Date not known'), findsOneWidget);
  });
}
