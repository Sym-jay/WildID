import 'dart:io';

import 'package:fish_id_india/core/services/archive_service.dart';
import 'package:fish_id_india/core/services/species_lookup_service.dart';
import 'package:fish_id_india/core/theme/app_theme.dart';
import 'package:fish_id_india/l10n/l10n.dart';
import 'package:fish_id_india/screens/home_screen.dart';
import 'package:fish_id_india/screens/identification_screen.dart';
import 'package:flutter/foundation.dart';
// ignore: deprecated_member_use, see analysis_options.yaml
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker_platform_interface/image_picker_platform_interface.dart';

class _FakeImagePickerPlatform extends ImagePickerPlatform {
  _FakeImagePickerPlatform(this.lostResponse);

  final LostDataResponse lostResponse;
  int getLostDataCalls = 0;

  @override
  Future<LostDataResponse> getLostData() async {
    getLostDataCalls++;
    return lostResponse;
  }
}

void main() {
  GoogleFonts.config.allowRuntimeFetching = false;
  late ImagePickerPlatform originalPlatform;

  setUpAll(() {
    SpeciesLookupService.useSpecies(
      SpeciesLookupService.parse(
        File('assets/species_data.json').readAsStringSync(),
      ),
    );
  });

  setUp(() {
    ArchiveService.resetForTest();
    originalPlatform = ImagePickerPlatform.instance;
  });

  tearDown(() {
    ImagePickerPlatform.instance = originalPlatform;
  });

  Widget buildApp() => MaterialApp(
    theme: AppTheme.theme,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: const HomeScreen(),
  );

  testWidgets('recovers lost camera photo on Android startup', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    try {
      final lostFile = XFile('assets/images/logo.jpg');
      final fake = _FakeImagePickerPlatform(
        LostDataResponse(file: lostFile, type: RetrieveType.image),
      );
      ImagePickerPlatform.instance = fake;

      await tester.pumpWidget(buildApp());
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 200)),
      );
      await tester.pumpAndSettle();

      expect(fake.getLostDataCalls, 1);
      final screenFinder = find.byType(IdentificationScreen);
      expect(screenFinder, findsOneWidget);
      final screen = tester.widget<IdentificationScreen>(screenFinder);
      expect(screen.image.path, 'assets/images/logo.jpg');
      expect(screen.source, ImageSource.camera);
    } finally {
      debugDefaultTargetPlatformOverride = null;
    }
  });

  testWidgets('stays on home screen when no photo was lost on Android', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    try {
      final fake = _FakeImagePickerPlatform(LostDataResponse.empty());
      ImagePickerPlatform.instance = fake;

      await tester.pumpWidget(buildApp());
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 200)),
      );
      await tester.pumpAndSettle();

      expect(fake.getLostDataCalls, 1);
      expect(find.byType(IdentificationScreen), findsNothing);
      expect(find.byType(HomeScreen), findsOneWidget);
    } finally {
      debugDefaultTargetPlatformOverride = null;
    }
  });

  testWidgets('skips retrieveLostData on non-Android platforms', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    try {
      final fake = _FakeImagePickerPlatform(
        LostDataResponse(
          file: XFile.fromData(Uint8List.fromList([1, 2, 3]), name: 'ios.jpg'),
          type: RetrieveType.image,
        ),
      );
      ImagePickerPlatform.instance = fake;

      await tester.pumpWidget(buildApp());
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 200)),
      );
      await tester.pumpAndSettle();

      expect(fake.getLostDataCalls, 0);
      expect(find.byType(IdentificationScreen), findsNothing);
    } finally {
      debugDefaultTargetPlatformOverride = null;
    }
  });
}
