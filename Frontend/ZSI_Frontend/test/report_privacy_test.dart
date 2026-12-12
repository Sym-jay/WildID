import 'package:fish_id_india/core/config/build_flags.dart';
import 'package:fish_id_india/core/services/archive_service.dart';
import 'package:fish_id_india/core/services/auth_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart';

// A phone may be shared, and reports hold the GPS position of protected
// animals, so an account's reports are not shown to anyone else.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(ArchiveService.resetForTest);
  tearDown(() {
    AuthService.debugSignIn(null);
    BuildFlags.debugExpert = null;
  });

  Future<void> report(String species) => ArchiveService.archiveUpload(
    image: XFile('photo.jpg'),
    identifiedSpecies: species,
    confidence: 0.9,
  );

  List<String?> seen() => ArchiveService.getUploadHistory()
      .map((r) => r.identifiedSpecies)
      .toList();

  test('each account sees only its own reports and guest reports', () async {
    await report('Guest Shark');
    AuthService.debugSignIn('asha@example.com');
    await report('Asha Ray');
    AuthService.debugSignIn('ravi@example.com');
    await report('Ravi Grouper');

    expect(seen(), unorderedEquals(['Ravi Grouper', 'Guest Shark']));
    AuthService.debugSignIn(null);
    expect(seen(), ['Guest Shark']);
    expect(ArchiveService.getStatistics()['total'], 1);
    expect(await ArchiveService.exportToCSV(), isNot(contains('Asha Ray')));
  });

  test('the expert build sees every report', () async {
    AuthService.debugSignIn('asha@example.com');
    await report('Asha Ray');
    AuthService.debugSignIn(null);
    BuildFlags.debugExpert = true;
    expect(seen(), ['Asha Ray']);
  });
}
