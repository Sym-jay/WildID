// ignore: deprecated_member_use, see analysis_options.yaml
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import '../core/config/build_flags.dart';
import '../core/services/archive_service.dart';
import '../core/services/auth_service.dart';
import '../core/services/locale_service.dart';
import '../core/theme/app_theme.dart';
import '../dialogs/about_screen.dart';
import '../dialogs/help_center_screen.dart';
import '../l10n/l10n.dart';
import 'login_screen.dart';
import 'verification_queue_screen.dart';

/// Profile tab: account, expert tools, help and contact.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const _address =
      'Zoological Survey of India, M-Block, New Alipore, Kolkata 700053';
  static const _email = 'zsi@gov.in';
  static const _phone = '+91-33-2400-1893';

  void _showLanguages(BuildContext context) {
    final l = context.l10n;
    final current = LocaleService.locale.value?.languageCode;
    showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: RadioGroup<String?>(
          groupValue: current,
          onChanged: (code) {
            LocaleService.set(code);
            Navigator.pop(sheetContext);
          },
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                child: Text(
                  l.language,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              RadioListTile<String?>(value: null, title: Text(l.languagePhone)),
              for (final MapEntry(key: code, value: name)
                  in LocaleService.languages.entries)
                RadioListTile<String?>(value: code, title: Text(name)),
              if (l.localeName != 'en')
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
                  child: Text(
                    l.draftTranslation,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  void _showContact(BuildContext context) {
    final wild = WildColors.of(context);
    final l = context.l10n;
    showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l.contactZsi,
                style: GoogleFonts.anekLatin(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: wild.ink,
                ),
              ),
              const SizedBox(height: 12),
              for (final (icon, value) in const [
                (Icons.place_outlined, _address),
                (Icons.mail_outline, _email),
                (Icons.call_outlined, _phone),
              ])
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(icon),
                  title: SelectableText(
                    value,
                    style: GoogleFonts.anekLatin(fontSize: 16, color: wild.ink),
                  ),
                  trailing: IconButton(
                    tooltip: l.copy,
                    icon: const Icon(Icons.copy, size: 20),
                    onPressed: () {
                      Clipboard.setData(ClipboardData(text: value));
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text(l.copied)));
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _signOut(BuildContext context) async {
    final l = context.l10n;
    final ok = await showDialog<bool>(
      context: context,
      builder: (d) => AlertDialog(
        title: Text(l.signOutQuestion),
        content: Text(l.reportsStayOnPhone),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(d, false),
            child: Text(l.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(d, true),
            child: Text(l.signOut),
          ),
        ],
      ),
    );
    if (ok != true || !context.mounted) return;
    AuthService.logout();
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final wild = WildColors.of(context);
    final user = AuthService.currentUser;
    final phone = AuthService.currentUserPhone;
    final l = context.l10n;

    return Scaffold(
      appBar: AppBar(title: Text(l.profile)),
      body: ValueListenableBuilder<int>(
        valueListenable: ArchiveService.changes,
        builder: (context, _, _) {
          final stats = ArchiveService.getStatistics();
          final review = ArchiveService.getNeedsVerification().length;
          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: wild.shell,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 26,
                      backgroundColor: wild.accent,
                      foregroundColor: wild.onAccent,
                      child: Text(
                        (user ?? 'G').substring(0, 1).toUpperCase(),
                        style: GoogleFonts.anekLatin(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            user ?? l.guest,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.anekLatin(
                              fontSize: 19,
                              fontWeight: FontWeight.w700,
                              color: wild.onShell,
                            ),
                          ),
                          Text(
                            phone ??
                                (user == null
                                    ? l.signInToKeepReports
                                    : l.noPhoneNumber),
                            style: GoogleFonts.anekLatin(
                              fontSize: 15,
                              color: wild.shellMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _stat(wild, '${stats['total']}', l.statReports),
                  const SizedBox(width: 10),
                  _stat(wild, '${stats['verified']}', l.statVerified),
                  const SizedBox(width: 10),
                  _stat(wild, '$review', l.statNeedReview),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: wild.card,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    // Only in the expert build: see BuildFlags.expert.
                    if (BuildFlags.expert) ...[
                      _tile(
                        context,
                        Icons.fact_check_outlined,
                        l.expertQueue,
                        review == 0 ? l.nothingWaiting : l.nWaiting(review),
                        () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const VerificationQueueScreen(),
                          ),
                        ),
                      ),
                      const Divider(indent: 56),
                    ],
                    _tile(
                      context,
                      Icons.translate,
                      l.language,
                      LocaleService.languages[LocaleService
                              .locale
                              .value
                              ?.languageCode] ??
                          l.languagePhone,
                      () => _showLanguages(context),
                    ),
                    const Divider(indent: 56),
                    _tile(
                      context,
                      Icons.help_outline,
                      l.helpAndTips,
                      null,
                      () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const HelpCenterScreen(),
                        ),
                      ),
                    ),
                    const Divider(indent: 56),
                    _tile(
                      context,
                      Icons.support_agent_outlined,
                      l.contactZsi,
                      null,
                      () => _showContact(context),
                    ),
                    const Divider(indent: 56),
                    _tile(
                      context,
                      Icons.info_outline,
                      l.aboutWildid,
                      null,
                      () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const AboutScreen()),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              if (user == null)
                FilledButton(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                  ),
                  child: Text(l.signInOrCreate),
                )
              else
                OutlinedButton.icon(
                  onPressed: () => _signOut(context),
                  icon: const Icon(Icons.logout),
                  label: Text(l.signOut),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _stat(WildColors wild, String value, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: wild.card,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: GoogleFonts.anekLatin(
                fontSize: 26,
                fontWeight: FontWeight.w800,
                color: wild.ink,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
            // Shrinks to one line: long words must not split mid-word.
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                label,
                maxLines: 1,
                style: GoogleFonts.anekLatin(fontSize: 14, color: wild.muted),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tile(
    BuildContext context,
    IconData icon,
    String title,
    String? subtitle,
    VoidCallback onTap,
  ) {
    // Own ink surface: rows sit on a coloured card, which would hide the ripple.
    return Material(
      type: MaterialType.transparency,
      child: ListTile(
        minTileHeight: 56,
        leading: Icon(icon),
        title: Text(
          title,
          style: GoogleFonts.anekLatin(
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: subtitle == null ? null : Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
