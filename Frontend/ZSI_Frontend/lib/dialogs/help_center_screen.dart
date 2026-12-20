// ignore: deprecated_member_use, see analysis_options.yaml
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../core/theme/app_theme.dart';
import '../l10n/l10n.dart';
import '../widgets/wild_widgets.dart';

/// Profile › Help and photo tips: how to get a good result and what it means.
class HelpCenterScreen extends StatelessWidget {
  const HelpCenterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final tips = [
      (Icons.crop_free, l.helpTipWhole),
      (Icons.wb_sunny_outlined, l.helpTipLight),
      (Icons.flip_outlined, l.helpTipAngle),
      (Icons.center_focus_strong_outlined, l.helpTipOne),
      (Icons.water_outlined, l.helpTipSafe),
    ];
    final results = [
      (ProtectionStatus.scheduleI, l.schedIBody),
      (ProtectionStatus.scheduleII, l.schedIIBody),
      (ProtectionStatus.unsure, l.unsureBody),
      (ProtectionStatus.notListed, l.notListedBody),
    ];

    return Scaffold(
      appBar: AppBar(title: Text(l.helpTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 32),
        children: [
          _Section(
            title: l.helpPhotoTitle,
            children: [
              for (final (icon, text) in tips)
                _Row(leading: Icon(icon, size: 24), text: text),
            ],
          ),
          _Section(
            title: l.helpResultTitle,
            children: [
              for (final (status, text) in results)
                _Row(
                  leading: SizedBox(
                    width: 84,
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: StatusTag(status),
                    ),
                  ),
                  text: text,
                ),
            ],
          ),
          _Section(
            title: l.helpReportsTitle,
            children: [
              _Row(
                leading: const Icon(Icons.history, size: 24),
                text: l.helpReportsBody,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final wild = WildColors.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            container: true,
            header: true,
            child: Text(
              title,
              style: GoogleFonts.anekLatin(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: wild.ink,
              ).copyWith(fontFamilyFallback: AppTheme.scriptFallback),
            ),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: wild.card,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(children: children),
          ),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.leading, required this.text});

  final Widget leading;
  final String text;

  @override
  Widget build(BuildContext context) {
    final wild = WildColors.of(context);
    // One screen-reader item per row, not one per card.
    return Semantics(
      container: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            IconTheme.merge(
              data: IconThemeData(color: wild.muted),
              child: leading,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                text,
                style: GoogleFonts.anekLatin(
                  fontSize: 16,
                  height: 1.4,
                  color: wild.ink,
                ).copyWith(fontFamilyFallback: AppTheme.scriptFallback),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
