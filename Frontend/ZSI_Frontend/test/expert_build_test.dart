import 'package:fish_id_india/core/config/build_flags.dart';
import 'package:fish_id_india/core/services/archive_service.dart';
import 'package:fish_id_india/core/theme/app_theme.dart';
import 'package:fish_id_india/l10n/l10n.dart';
import 'package:fish_id_india/screens/profile_screen.dart';
import 'package:fish_id_india/screens/verification_queue_screen.dart';
// ignore: deprecated_member_use, see analysis_options.yaml
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

// Fishers must not be able to mark their own reports as verified by an
// expert, so only the expert build (ZSI_EXPERT=true) shows Expert review.
void main() {
  GoogleFonts.config.allowRuntimeFetching = false;
  setUp(ArchiveService.resetForTest);
  tearDown(() => BuildFlags.debugExpert = null);

  Future<void> openProfile(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1200, 3000);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.theme,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const ProfileScreen(),
      ),
    );
    // Bundled fonts finish loading after the first frame, in real time.
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 300)),
    );
    await tester.pumpAndSettle();
  }

  test('the normal build is not the expert build', () {
    expect(BuildFlags.expert, isFalse);
  });

  testWidgets('the normal build has no Expert review', (tester) async {
    BuildFlags.debugExpert = false;
    await openProfile(tester);
    expect(find.text('Help and photo tips'), findsOneWidget);
    expect(find.text('Expert review queue'), findsNothing);
  });

  testWidgets('the expert build opens Expert review', (tester) async {
    BuildFlags.debugExpert = true;
    await openProfile(tester);
    await tester.tap(find.text('Expert review queue'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.byType(VerificationQueueScreen), findsOneWidget);
  });
}
