// ignore: deprecated_member_use, see analysis_options.yaml
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import '../core/services/archive_service.dart';
import '../core/services/auth_service.dart';
import '../core/services/species_lookup_service.dart';
import '../core/theme/app_theme.dart';
import '../l10n/l10n.dart';
import 'home_screen.dart';
import 'login_screen.dart';

/// Loads species data and saved reports, then opens Home (signed in) or
/// Login. No artificial delay beyond a short brand moment.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _start();
  }

  Future<void> _start() async {
    await Future.wait([
      SpeciesLookupService.loadSpecies().then<void>(
        (_) {},
        onError: (Object _) {},
      ),
      ArchiveService.initialize(),
      Future<void>.delayed(const Duration(milliseconds: 600)),
    ]);
    if (!mounted) return;
    final shell = WildColors.of(context).shell;
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 400),
        pageBuilder: (_, _, _) =>
            AuthService.isLoggedIn ? const HomeScreen() : const LoginScreen(),
        // Fade through the brand colour, so the splash text never shows
        // through the next screen's fields.
        transitionsBuilder: (_, animation, _, child) => FadeTransition(
          opacity: CurvedAnimation(
            parent: animation,
            curve: const Interval(0, 0.4, curve: Curves.easeOut),
          ),
          child: ColoredBox(
            color: shell,
            child: FadeTransition(
              opacity: CurvedAnimation(
                parent: animation,
                curve: const Interval(0.4, 1, curve: Curves.easeIn),
              ),
              child: child,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final wild = WildColors.of(context);
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: wild.shell,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Spacer(),
                ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: Image.asset(
                    'assets/images/logo.jpg',
                    width: 72,
                    height: 72,
                    semanticLabel: context.l10n.zsiLogo,
                  ),
                ),
                const SizedBox(height: 24),
                Text('WILDID', style: AppTheme.display(56, wild.onShell)),
                const SizedBox(height: 6),
                Text(
                  context.l10n.splashTagline,
                  style: GoogleFonts.anekLatin(
                    fontSize: 18,
                    color: wild.shellMuted,
                  ),
                ),
                const Spacer(),
                Text(
                  context.l10n.zsiName,
                  style: GoogleFonts.anekLatin(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.4,
                    color: wild.shellMuted,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
