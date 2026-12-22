import 'package:fish_id_india/core/services/archive_service.dart';
import 'package:fish_id_india/core/theme/app_theme.dart';
import 'package:fish_id_india/l10n/l10n.dart';
import 'package:fish_id_india/screens/metadata_form_screen.dart';
import 'package:fish_id_india/shared/models/index.dart';
// ignore: deprecated_member_use, see analysis_options.yaml
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart';

// The answer is shown before GPS has a fix, so the location is added to a
// report that is already saved, and may be open for editing.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(ArchiveService.resetForTest);

  final kochi = LocationData(latitude: 9.96, longitude: 76.27, accuracy: 5);

  Future<UploadRecord> save() => ArchiveService.archiveUpload(
    image: XFile('photo.jpg'),
    identifiedSpecies: 'Whale Shark',
    confidence: 0.9,
  );

  test('a late location is added without touching anything else', () async {
    final record = await save();
    await ArchiveService.updateRecord(record.copyWith(habitatType: () => 'At sea'));
    await ArchiveService.attachLocation(record.id, kochi);

    final saved = ArchiveService.getById(record.id)!;
    expect(saved.location?.latitude, 9.96);
    expect(saved.habitatType, 'At sea');
  });

  test('a location for a deleted report does not bring it back', () async {
    final record = await save();
    await ArchiveService.deleteRecord(record.id);
    await ArchiveService.attachLocation(record.id, kochi);
    expect(ArchiveService.getUploadHistory(), isEmpty);
  });

  testWidgets('a location arriving while the form is open survives saving', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 4000);
    addTearDown(tester.view.reset);
    final record = (await tester.runAsync(save))!;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.theme,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: MetadataFormScreen(record: record),
      ),
    );
    await tester.runAsync(() => ArchiveService.attachLocation(record.id, kochi));
    await tester.tap(find.text('Alive'));
    await tester.tap(find.text('Save details'));
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
    await tester.pump();

    final saved = ArchiveService.getById(record.id)!;
    expect(saved.behaviors, startsWith('Condition: Alive.'));
    expect(saved.location?.latitude, 9.96);
  });
}
