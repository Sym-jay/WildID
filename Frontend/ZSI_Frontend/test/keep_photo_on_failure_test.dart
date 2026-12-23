import 'dart:typed_data';

import 'package:fish_id_india/core/config/error_handler.dart';
import 'package:fish_id_india/core/services/archive_service.dart';
import 'package:fish_id_india/core/services/identification_service.dart';
import 'package:fish_id_india/core/services/species_lookup_service.dart';
import 'package:fish_id_india/core/theme/app_theme.dart';
import 'package:fish_id_india/l10n/l10n.dart';
import 'package:fish_id_india/screens/identification_screen.dart';
import 'package:fish_id_india/screens/upload_history_screen.dart';
import 'package:fish_id_india/shared/models/index.dart';
// ignore: deprecated_member_use, see analysis_options.yaml
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';

final _pixelPng = Uint8List.fromList(const [
  0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A, 0x00, 0x00, 0x00, 0x0D,
  0x49, 0x48, 0x44, 0x52, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01,
  0x08, 0x06, 0x00, 0x00, 0x00, 0x1F, 0x15, 0xC4, 0x89, 0x00, 0x00, 0x00,
  0x0A, 0x49, 0x44, 0x41, 0x54, 0x78, 0x9C, 0x63, 0x00, 0x01, 0x00, 0x00,
  0x05, 0x00, 0x01, 0x0D, 0x0A, 0x2D, 0xB4, 0x00, 0x00, 0x00, 0x00, 0x49,
  0x45, 0x4E, 0x44, 0xAE, 0x42, 0x60, 0x82,
]);

Future<void> _show(WidgetTester tester, Widget child) {
  tester.view.physicalSize = const Size(1200, 4000);
  addTearDown(tester.view.reset);
  return tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.theme,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: child,
    ),
  );
}

Future<void> _flush(WidgetTester tester) async {
  await tester.runAsync(
    () => Future<void>.delayed(const Duration(milliseconds: 200)),
  );
  await tester.pump();
  await tester.runAsync(GoogleFonts.pendingFonts);
  await tester.pumpAndSettle();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  GoogleFonts.config.allowRuntimeFetching = false;

  final whaleShark = Animal(
    name: 'Whale Shark',
    scientificName: 'Rhincodon typus',
    description: 'Schedule I.',
    schedule: 1,
    iucnUrl: 'https://www.iucnredlist.org/',
    imageUrl: 'assets/species_images/whale_shark.jpg',
  );
  final kochi = LocationData(latitude: 9.96, longitude: 76.27, accuracy: 5);

  setUp(() {
    ArchiveService.resetForTest();
    SpeciesLookupService.useSpecies([whaleShark]);
  });

  tearDown(SpeciesLookupService.clearCache);

  test(
    'saves on connection/server errors, not on unreadable or oversized photos',
    () {
      expect(
        IdentificationScreen.shouldSaveOnFailure(NetworkException('offline')),
        isTrue,
      );
      expect(
        IdentificationScreen.shouldSaveOnFailure(ServerUnavailableError('500')),
        isTrue,
      );
      expect(
        IdentificationScreen.shouldSaveOnFailure(TooManyPhotosError('429')),
        isTrue,
      );
      expect(
        IdentificationScreen.shouldSaveOnFailure(ValidationException('bad')),
        isFalse,
      );
      expect(
        IdentificationScreen.shouldSaveOnFailure(PhotoTooLargeError('413')),
        isFalse,
      );
    },
  );

  testWidgets(
    'offline failure saves one report with location and Try again does not duplicate it',
    (tester) async {
      var attempts = 0;
      await _show(
        tester,
        IdentificationScreen(
          image: XFile.fromData(_pixelPng, name: 'photo.png'),
          source: ImageSource.camera,
          locate: () async => kochi,
          identify: (_) async {
            attempts++;
            throw NetworkException('No connection');
          },
        ),
      );
      await _flush(tester);

      expect(attempts, 1);
      expect(find.textContaining('saved to History'), findsOneWidget);
      var history = ArchiveService.getUploadHistory();
      expect(history, hasLength(1));
      expect(history.first.identifiedSpecies, isNull);
      expect(history.first.needsVerification, isTrue);
      expect(history.first.location?.latitude, 9.96);

      // Tapping Try again must keep the same report, not add a second one.
      await tester.tap(find.text('Try again'));
      await _flush(tester);

      expect(attempts, 2);
      history = ArchiveService.getUploadHistory();
      expect(history, hasLength(1));
    },
  );

  testWidgets('unreadable or too-large photos are not saved on failure', (
    tester,
  ) async {
    await _show(
      tester,
      IdentificationScreen(
        image: XFile.fromData(_pixelPng, name: 'photo.png'),
        source: ImageSource.camera,
        locate: () async => kochi,
        identify: (_) async => throw ValidationException('bad photo'),
      ),
    );
    await _flush(tester);

    expect(ArchiveService.getUploadHistory(), isEmpty);
    expect(find.textContaining('saved to History'), findsNothing);
  });

  testWidgets(
    'identifying a saved report later fills in the species on the same report',
    (tester) async {
      final saved = (await tester.runAsync(
        () => ArchiveService.archiveUpload(
          image: XFile.fromData(_pixelPng, name: 'photo.png'),
          identifiedSpecies: null,
          confidence: null,
          location: kochi,
        ),
      ))!;

      await _show(
        tester,
        IdentificationScreen(
          image: XFile.fromData(_pixelPng, name: 'photo.png'),
          source: ImageSource.gallery,
          existingRecord: saved,
          identify: (_) async => IdentificationOutcome(
            source: 'single',
            results: [
              IdentificationResult(label: 'Whale Shark', confidence: 0.92),
            ],
          ),
        ),
      );
      await _flush(tester);

      final history = ArchiveService.getUploadHistory();
      expect(history, hasLength(1));
      expect(history.first.id, saved.id);
      expect(history.first.identifiedSpecies, 'Whale Shark');
      expect(history.first.confidence, 0.92);
      expect(history.first.needsVerification, isFalse);
      expect(history.first.location?.latitude, 9.96);
    },
  );

  testWidgets(
    'sighting sheet shows Identify again for reports without a species',
    (tester) async {
      final unidentified = (await tester.runAsync(
        () => ArchiveService.archiveUpload(
          image: XFile.fromData(_pixelPng, name: 'a.png'),
          identifiedSpecies: null,
          confidence: null,
        ),
      ))!;

      await _show(
        tester,
        Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => showSightingSheet(context, unidentified.id),
              child: const Text('Open'),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      expect(find.text('Identify again'), findsOneWidget);
    },
  );
}
