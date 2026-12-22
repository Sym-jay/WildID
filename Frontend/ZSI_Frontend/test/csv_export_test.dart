import 'package:fish_id_india/core/services/archive_service.dart';
import 'package:fish_id_india/shared/models/index.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart';

// ZSI works from this file, so it must hold everything a report holds.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(ArchiveService.resetForTest);

  const header =
      'ID,Timestamp,Species,Confidence,Status,Latitude,Longitude,Habitat,'
      'Notes,UserEmail,VerifiedAt,SeenAt,DepthMetres,AccuracyMetres,'
      'ExpertNotes,AppSpecies,ExpertSpecies';

  Future<String> saveBlank() async => (await ArchiveService.archiveUpload(
    image: XFile('photo.jpg'),
    identifiedSpecies: 'Whale Shark',
    confidence: 0.9,
  )).id;

  test('a report with every field set', () async {
    final id = await saveBlank();
    await ArchiveService.updateRecord(
      UploadRecord(
        id: id,
        imagePath: 'photo.jpg',
        timestamp: DateTime(2026, 3, 5, 18, 30),
        identifiedSpecies: 'Whale Shark',
        confidence: 0.914,
        status: 'verified',
        location: LocationData(
          latitude: 9.9312,
          longitude: -76.2673,
          accuracy: 14.5,
        ),
        habitatType: 'Fish landing centre',
        waterDepth: 12.25,
        behaviors: 'Alive, in a net',
        observationDateTime: DateTime(2026, 3, 2, 6, 15),
        adminNotes: '=Fins, "not" spots',
        verifiedSpecies: 'Tiger Shark',
        verifiedAt: DateTime(2026, 3, 7, 11),
      ),
    );

    expect(
      await ArchiveService.exportToCSV(),
      '$header\n'
      '$id,2026-03-05T18:30:00.000,Tiger Shark,0.91,verified,9.9312,-76.2673,'
      'Fish landing centre,"Alive, in a net",Guest,2026-03-07T11:00:00.000,'
      '2026-03-02T06:15:00.000,12.25,14.5,"\'=Fins, ""not"" spots",'
      'Whale Shark,Tiger Shark\n',
    );
  });

  test('what is not known stays empty, not guessed', () async {
    await saveBlank();
    final lines = (await ArchiveService.exportToCSV()).trim().split('\n');
    expect(lines.first, header);
    final row = lines.last.split(',');
    expect(row, hasLength(header.split(',').length));
    expect(row.sublist(11), ['', '', '', '', 'Whale Shark', '']);
  });
}
