import 'dart:io';

import 'package:flutter/foundation.dart';
// ignore: deprecated_member_use, see analysis_options.yaml
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../core/theme/app_theme.dart';
import '../l10n/l10n.dart';

/// Small coloured block naming a protection status ("SCH. I").
class StatusTag extends StatelessWidget {
  const StatusTag(this.status, {super.key, this.compact = false});

  final ProtectionStatus status;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Semantics(
      label: switch (status) {
        ProtectionStatus.scheduleI => l.statusSchedI,
        ProtectionStatus.scheduleII => l.statusSchedII,
        ProtectionStatus.unsure => l.statusUnsure,
        ProtectionStatus.notListed => l.statusNotListed,
      },
      excludeSemantics: true,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: compact ? 6 : 8,
          vertical: compact ? 4 : 6,
        ),
        decoration: BoxDecoration(
          color: status.color,
          borderRadius: BorderRadius.circular(compact ? 5 : 6),
        ),
        child: Text(
          status.tag(l),
          style: GoogleFonts.anekLatin(
            fontSize: compact ? 11 : 12,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.5,
            color: status.onColor,
          ),
        ),
      ),
    );
  }
}

/// The four-colour key under the home header.
class StatusKey extends StatelessWidget {
  const StatusKey({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final items = [
      (ProtectionStatus.scheduleI, l.tagSchedI, l.keyRelease),
      (ProtectionStatus.scheduleII, l.tagSchedII, l.keyProtected),
      (ProtectionStatus.unsure, l.tagUnsure, l.keyRetake),
      (ProtectionStatus.notListed, l.tagNotListed, l.keyLocalRules),
    ];
    // Same height for all four, even when a long word is scaled down.
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (status, title, hint) in items)
            Expanded(
              child: Container(
                color: status.color,
                // Read outdoors in sunlight: the action word is the large part.
                padding: const EdgeInsets.fromLTRB(10, 9, 6, 11),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _OneLine(
                      title,
                      style: GoogleFonts.anekLatin(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.6,
                        color: status.onColor,
                      ),
                    ),
                    const SizedBox(height: 1),
                    _OneLine(
                      hint,
                      style: GoogleFonts.anekLatin(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: status.onColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Shows a species asset, a saved sighting photo, or a network image, with a
/// quiet placeholder if it cannot load.
class WildImage extends StatelessWidget {
  const WildImage(
    this.path, {
    super.key,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.radius = 10,
    this.background,
  });

  final String path;
  final double? width;
  final double? height;
  final BoxFit fit;
  final double radius;
  final Color? background;

  @override
  Widget build(BuildContext context) {
    final wild = WildColors.of(context);
    Widget fallback(BuildContext _, Object _, StackTrace? _) => Container(
      width: width,
      height: height,
      color: wild.line,
      alignment: Alignment.center,
      child: Icon(Icons.image_not_supported_outlined, color: wild.muted),
    );

    final cacheWidth = width != null && width!.isFinite
        ? (width! * MediaQuery.devicePixelRatioOf(context)).round()
        : null;

    Widget image;
    if (path.isEmpty) {
      image = fallback(context, 'empty', null);
    } else if (path.startsWith('assets/')) {
      image = Image.asset(
        path,
        width: width,
        height: height,
        fit: fit,
        cacheWidth: cacheWidth,
        errorBuilder: fallback,
      );
    } else if (kIsWeb || path.startsWith('http') || path.startsWith('blob:')) {
      image = Image.network(
        path,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: fallback,
      );
    } else {
      image = Image.file(
        File(path),
        width: width,
        height: height,
        fit: fit,
        cacheWidth: cacheWidth,
        errorBuilder: fallback,
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: Container(
        color: background ?? wild.line.withValues(alpha: 0.4),
        width: width,
        height: height,
        child: image,
      ),
    );
  }
}

/// Section heading with an optional trailing action.
class SectionHeader extends StatelessWidget {
  const SectionHeader(this.title, {super.key, this.action, this.onAction});

  final String title;
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontSize: 20),
          ),
        ),
        if (action != null)
          TextButton(onPressed: onAction, child: Text(action!)),
      ],
    );
  }
}

/// A friendly empty state: icon, one line of title, one line of help.
class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.action,
  });

  final IconData icon;
  final String title;
  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final wild = WildColors.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 40),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 44, color: wild.muted),
          const SizedBox(height: 14),
          Text(
            title,
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontSize: 18),
          ),
          const SizedBox(height: 6),
          Text(
            message,
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: wild.muted),
          ),
          if (action != null) ...[const SizedBox(height: 18), action!],
        ],
      ),
    );
  }
}

/// One line of text that shrinks to fit instead of being cut off.
class _OneLine extends StatelessWidget {
  const _OneLine(this.text, {required this.style});

  final String text;
  final TextStyle style;

  @override
  Widget build(BuildContext context) => FittedBox(
    fit: BoxFit.scaleDown,
    alignment: Alignment.centerLeft,
    child: Text(text, maxLines: 1, style: style),
  );
}

/// Relative date like "2 h ago", "Yesterday", "12 Nov".
String friendlyTime(DateTime time, {DateTime? now, AppLocalizations? l10n}) {
  final l = l10n ?? englishL10n;
  final current = now ?? DateTime.now();
  final diff = current.difference(time);
  if (diff.inMinutes < 1) return l.justNow;
  if (diff.inMinutes < 60) return l.minutesAgo(diff.inMinutes);
  if (diff.inHours < 24 && current.day == time.day) {
    return l.hoursAgo(diff.inHours);
  }
  final yesterday = DateTime(current.year, current.month, current.day - 1);
  if (time.year == yesterday.year &&
      time.month == yesterday.month &&
      time.day == yesterday.day) {
    return l.yesterday;
  }
  final pattern = time.year == current.year ? 'd MMM' : 'd MMM y';
  return DateFormat(pattern, l.localeName).format(time);
}
