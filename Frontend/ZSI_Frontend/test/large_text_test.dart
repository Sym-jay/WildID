import 'dart:io';

import 'package:fish_id_india/core/services/archive_service.dart';
import 'package:fish_id_india/core/services/species_lookup_service.dart';
import 'package:fish_id_india/core/theme/app_theme.dart';
import 'package:fish_id_india/dialogs/photo_credits_screen.dart';
import 'package:fish_id_india/l10n/l10n.dart';
import 'package:fish_id_india/screens/browse_species_screen.dart';
import 'package:fish_id_india/screens/home_screen.dart';
import 'package:fish_id_india/screens/login_screen.dart';
import 'package:fish_id_india/screens/metadata_form_screen.dart';
import 'package:fish_id_india/screens/profile_screen.dart';
import 'package:fish_id_india/screens/register_screen.dart';
import 'package:fish_id_india/screens/species_detail_screen.dart';
import 'package:fish_id_india/screens/upload_history_screen.dart';
// ignore: deprecated_member_use, see analysis_options.yaml
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';

// Many fishers turn the phone's text size up, and low-cost phones are often
// 320 points wide. Every screen must lay out at twice the normal text size on
// such a phone, in English and in Malayalam (the longest words), with nothing
// overflowing. A RenderFlex overflow fails the test.
void main() {
  GoogleFonts.config.allowRuntimeFetching = false;

  setUpAll(() {
    SpeciesLookupService.useSpecies(
      SpeciesLookupService.parse(
        File('assets/species_data.json').readAsStringSync(),
      ),
    );
  });

  setUp(() async {
    ArchiveService.resetForTest();
    for (final name in ['Reef Manta Ray', 'Great Hammerhead Shark']) {
      await ArchiveService.archiveUpload(
        image: XFile('photo.jpg'),
        identifiedSpecies: name,
        confidence: 0.9,
      );
    }
  });

  final screens = <String, Widget Function()>{
    'Home': () => const HomeScreen(),
    'History': () => const UploadHistoryScreen(),
    'Species': () => const BrowseSpeciesScreen(),
    'Species detail': () => SpeciesDetailScreen(
      animal: SpeciesLookupService.lookupLoaded('Reef Manta Ray')!,
    ),
    'Report details': () =>
        MetadataFormScreen(record: ArchiveService.getUploadHistory().first),
    'Profile': () => const ProfileScreen(),
    'Sign in': () => const LoginScreen(),
    'Register': () => const RegisterScreen(),
    'Photo credits': () => const PhotoCreditsScreen(),
  };

  for (final locale in const [Locale('en'), Locale('ml')]) {
    for (final scale in const [1.3, 2.0]) {
      for (final entry in screens.entries) {
        testWidgets(
          '${entry.key} fits at ${scale}x text, 320 wide, ${locale.languageCode}',
          (tester) async {
            tester.view.physicalSize = const Size(320, 640);
            tester.view.devicePixelRatio = 1;
            addTearDown(tester.view.reset);
            await tester.pumpWidget(
              MaterialApp(
                theme: AppTheme.theme,
                locale: locale,
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                supportedLocales: AppLocalizations.supportedLocales,
                builder: (context, child) => MediaQuery(
                  data: MediaQuery.of(
                    context,
                  ).copyWith(textScaler: TextScaler.linear(scale)),
                  child: child!,
                ),
                home: entry.value(),
              ),
            );
            await tester.runAsync(
              () => Future<void>.delayed(const Duration(milliseconds: 300)),
            );
            await tester.pumpAndSettle();
            expect(tester.takeException(), isNull);
          },
        );
      }
    }
  }
}
