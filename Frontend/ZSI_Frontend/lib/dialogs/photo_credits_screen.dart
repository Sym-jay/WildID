// ignore: deprecated_member_use, see analysis_options.yaml
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/services/species_lookup_service.dart';
import '../core/theme/app_theme.dart';
import '../l10n/l10n.dart';
import '../shared/models/index.dart';
import '../widgets/wild_widgets.dart';

/// About › Photo credits: who took each species photo, and its licence.
/// Creative Commons photos may only be used with this credit.
class PhotoCreditsScreen extends StatefulWidget {
  const PhotoCreditsScreen({super.key});

  @override
  State<PhotoCreditsScreen> createState() => _PhotoCreditsScreenState();
}

class _PhotoCreditsScreenState extends State<PhotoCreditsScreen> {
  late final Future<List<Animal>> _species = SpeciesLookupService.loadSpecies();

  Future<void> _open(String url) async {
    final message = context.l10n.aboutLinkFailed;
    final messenger = ScaffoldMessenger.of(context);
    final ok = await launchUrl(
      Uri.parse(url),
      mode: LaunchMode.externalApplication,
    );
    if (!ok) messenger.showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final wild = WildColors.of(context);
    final l = context.l10n;
    TextStyle text(double size, Color color, {FontWeight? weight}) =>
        GoogleFonts.anekLatin(
          fontSize: size,
          height: 1.4,
          fontWeight: weight,
          color: color,
        ).copyWith(fontFamilyFallback: AppTheme.scriptFallback);

    return Scaffold(
      appBar: AppBar(title: Text(l.photoCredits)),
      body: FutureBuilder<List<Animal>>(
        future: _species,
        builder: (context, snapshot) {
          final credited = [
            for (final a in snapshot.data ?? const <Animal>[])
              if (a.imageCredit != null) a,
          ]..sort((a, b) => a.name.compareTo(b.name));
          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 32),
            children: [
              Text(l.photoCreditsIntro, style: text(17, wild.ink)),
              const SizedBox(height: 20),
              for (final a in credited)
                Padding(
                  padding: const EdgeInsets.only(bottom: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // The name is right below; without this the photo absorbs the
                      // name and author into one image label.
                      ExcludeSemantics(
                        child: WildImage(
                          a.imageUrl,
                          width: double.infinity,
                          height: 150,
                          radius: 14,
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Read as text of its own, not as a label on the links.
                      Semantics(
                        container: true,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              a.name,
                              style: text(
                                18,
                                wild.ink,
                                weight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              a.imageCredit!.author,
                              style: text(16, wild.ink),
                            ),
                          ],
                        ),
                      ),
                      Wrap(
                        spacing: 16,
                        children: [
                          _link(
                            a.imageCredit!.license,
                            a.imageCredit!.licenseUrl,
                          ),
                          _link(l.photoOriginal, a.imageCredit!.source),
                        ],
                      ),
                    ],
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _link(String label, String url) => TextButton(
    onPressed: () => _open(url),
    style: TextButton.styleFrom(
      padding: EdgeInsets.zero,
      alignment: Alignment.centerLeft,
    ),
    child: Text(
      label,
      style: const TextStyle(decoration: TextDecoration.underline),
    ),
  );
}
