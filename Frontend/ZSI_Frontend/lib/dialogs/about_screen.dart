// ignore: deprecated_member_use, see analysis_options.yaml
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/theme/app_theme.dart';
import '../l10n/l10n.dart';
import 'photo_credits_screen.dart';

/// Profile › About WildID: what the app does, its limits, and who made it.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  static final _zsiWebsite = Uri.parse('https://zsi.gov.in');

  Future<void> _openWebsite(BuildContext context) async {
    final message = context.l10n.aboutLinkFailed;
    final messenger = ScaffoldMessenger.of(context);
    final ok = await launchUrl(
      _zsiWebsite,
      mode: LaunchMode.externalApplication,
    );
    if (!ok) messenger.showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final wild = WildColors.of(context);
    final l = context.l10n;
    TextStyle body(Color color, {FontWeight? weight}) => GoogleFonts.anekLatin(
      fontSize: 17,
      height: 1.45,
      fontWeight: weight,
      color: color,
    ).copyWith(fontFamilyFallback: AppTheme.scriptFallback);

    return Scaffold(
      appBar: AppBar(title: Text(l.aboutWildid)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 32),
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  'assets/images/logo.jpg',
                  width: 64,
                  height: 64,
                  semanticLabel: l.zsiLogo,
                ),
              ),
              const SizedBox(width: 16),
              Text(
                'WildID',
                style: GoogleFonts.anekLatin(
                  fontSize: 34,
                  fontWeight: FontWeight.w800,
                  color: wild.ink,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(l.aboutWhat, style: body(wild.ink)),
          const SizedBox(height: 12),
          Text(l.aboutWhy, style: body(wild.ink)),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: wild.card,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.info_outline, color: wild.muted),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    l.aboutCaution,
                    style: body(wild.ink, weight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          Semantics(
            container: true,
            header: true,
            child: Text(l.aboutMadeBy, style: body(wild.muted)),
          ),
          const SizedBox(height: 4),
          Text(l.aboutZsi, style: body(wild.ink, weight: FontWeight.w700)),
          Text(l.aboutMinistry, style: body(wild.muted)),
          Text(l.aboutGovt, style: body(wild.muted)),
          const SizedBox(height: 20),
          OutlinedButton.icon(
            onPressed: () => _openWebsite(context),
            icon: const Icon(Icons.open_in_new),
            label: Text(l.aboutVisitZsi),
          ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const PhotoCreditsScreen()),
            ),
            child: Text(l.photoCredits),
          ),
        ],
      ),
    );
  }
}
