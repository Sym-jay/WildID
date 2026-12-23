import 'dart:convert';

// ignore: deprecated_member_use, see analysis_options.yaml
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart' show ImageSource;
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';

import '../core/services/archive_service.dart';
import '../core/services/location_service.dart';
import '../core/services/species_lookup_service.dart';
import '../core/theme/app_theme.dart';
import '../l10n/l10n.dart';
import '../shared/models/index.dart';
import '../widgets/wild_widgets.dart';
import 'home_screen.dart'
    show ReportCard, speciesNameForRecord, statusForRecord;
import 'identification_screen.dart';
import 'metadata_form_screen.dart';
import 'species_detail_screen.dart';

enum _HistoryFilter { all, protected, review, verified }

/// History tab: every saved sighting.
class UploadHistoryScreen extends StatefulWidget {
  const UploadHistoryScreen({super.key});

  @override
  State<UploadHistoryScreen> createState() => _UploadHistoryScreenState();
}

class _UploadHistoryScreenState extends State<UploadHistoryScreen> {
  _HistoryFilter _filter = _HistoryFilter.all;

  @override
  void initState() {
    super.initState();
    SpeciesLookupService.loadSpecies().then((_) {
      if (mounted) setState(() {});
    });
  }

  bool _matches(UploadRecord r) => switch (_filter) {
    _HistoryFilter.all => true,
    _HistoryFilter.protected => switch (statusForRecord(r)) {
      ProtectionStatus.scheduleI || ProtectionStatus.scheduleII => true,
      _ => false,
    },
    _HistoryFilter.review => r.needsVerification && r.status == 'pending',
    _HistoryFilter.verified => r.status == 'verified',
  };

  Future<void> _export() async {
    final messenger = ScaffoldMessenger.of(context);
    final l = context.l10n;
    if (ArchiveService.getUploadHistory().isEmpty) {
      messenger.showSnackBar(SnackBar(content: Text(l.nothingToExport)));
      return;
    }
    try {
      final csv = await ArchiveService.exportToCSV();
      final stamp = DateTime.now().toIso8601String().substring(0, 10);
      await SharePlus.instance.share(
        ShareParams(
          files: [
            XFile.fromData(
              utf8.encode(csv),
              mimeType: 'text/csv',
              name: 'wildid-sightings-$stamp.csv',
            ),
          ],
          fileNameOverrides: ['wildid-sightings-$stamp.csv'],
          subject: 'WildID sightings $stamp',
        ),
      );
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(l.exportFailed)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final wild = WildColors.of(context);
    final l = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Text(l.historyTitle),
        actions: [
          IconButton(
            tooltip: l.exportCsv,
            onPressed: _export,
            icon: const Icon(Icons.ios_share),
          ),
        ],
      ),
      body: ValueListenableBuilder<int>(
        valueListenable: ArchiveService.changes,
        builder: (context, _, _) {
          final all = ArchiveService.getUploadHistory();
          final shown = all.where(_matches).toList();
          return CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
                sliver: SliverToBoxAdapter(
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final (f, label) in [
                        (_HistoryFilter.all, l.filterAll(all.length)),
                        (_HistoryFilter.protected, l.filterProtected),
                        (_HistoryFilter.review, l.filterNeedsReview),
                        (_HistoryFilter.verified, l.filterVerified),
                      ])
                        ChoiceChip(
                          label: Text(label),
                          selected: _filter == f,
                          onSelected: (_) => setState(() => _filter = f),
                        ),
                    ],
                  ),
                ),
              ),
              if (shown.isEmpty)
                SliverToBoxAdapter(
                  child: EmptyState(
                    icon: Icons.history,
                    title: all.isEmpty ? l.noReportsYet : l.nothingHere,
                    message: all.isEmpty ? l.noReportsYetBody : l.noFilterMatch,
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                  sliver: SliverList.list(
                    children: [
                      for (final (month, records) in _byMonth(shown, l)) ...[
                        Padding(
                          padding: const EdgeInsets.fromLTRB(4, 12, 4, 8),
                          child: Semantics(
                            header: true,
                            child: Text(
                              month,
                              style: GoogleFonts.anekLatin(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: wild.ink,
                              ),
                            ),
                          ),
                        ),
                        for (final r in records)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: ReportCard(
                              record: r,
                              status: statusForRecord(r),
                              open: false,
                              onTap: () => showSightingSheet(context, r.id),
                            ),
                          ),
                      ],
                    ],
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

/// Reports grouped by month, in the order given (newest first).
List<(String, List<UploadRecord>)> _byMonth(
  List<UploadRecord> records,
  AppLocalizations l,
) {
  final groups = <(String, List<UploadRecord>)>[];
  final format = DateFormat.yMMMM(l.localeName);
  for (final r in records) {
    // A report without a sighting date is listed when it was saved.
    final month = format.format(r.observationDateTime ?? r.timestamp);
    if (groups.isEmpty || groups.last.$1 != month) groups.add((month, []));
    groups.last.$2.add(r);
  }
  return groups;
}

/// Bottom sheet with one sighting's details and actions.
Future<void> showSightingSheet(BuildContext context, String recordId) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => _SightingSheet(recordId: recordId),
  );
}

class _SightingSheet extends StatelessWidget {
  const _SightingSheet({required this.recordId});

  final String recordId;

  Future<void> _delete(BuildContext context) async {
    final l = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l.deleteReportQuestion),
        content: Text(l.deleteReportBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(dialogContext).colorScheme.error,
            ),
            child: Text(l.delete),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    Navigator.of(context).pop();
    await ArchiveService.deleteRecord(recordId);
    messenger.showSnackBar(SnackBar(content: Text(l.reportDeleted)));
  }

  @override
  Widget build(BuildContext context) {
    final wild = WildColors.of(context);
    return ValueListenableBuilder<int>(
      valueListenable: ArchiveService.changes,
      builder: (context, _, _) {
        final record = ArchiveService.getById(recordId);
        if (record == null) return const SizedBox(height: 120);
        final status = statusForRecord(record);
        final label = record.verifiedSpecies ?? record.identifiedSpecies;
        final animal = label == null
            ? null
            : SpeciesLookupService.lookupLoaded(label);
        final loc = MaterialLocalizations.of(context);
        final l = context.l10n;
        final when = record.observationDateTime;

        final facts = <(IconData, String)>[
          (
            Icons.schedule,
            when == null
                ? l.dateUnknown
                : '${loc.formatMediumDate(when)}, ${loc.formatTimeOfDay(TimeOfDay.fromDateTime(when))}',
          ),
          (
            Icons.place_outlined,
            record.location == null
                ? l.noLocationSaved
                : LocationService.format(record.location!),
          ),
          if (record.confidence != null)
            (
              Icons.analytics_outlined,
              l.matchShort((record.confidence! * 100).round()),
            ),
          if (record.habitatType != null)
            (Icons.water_outlined, placeName(l, record.habitatType!)),
          if (record.waterDepth != null)
            (Icons.straighten, l.depthMetres('${record.waterDepth}')),
          if (record.behaviors != null) (Icons.notes, record.behaviors!),
          (
            Icons.verified_outlined,
            switch (record.status) {
              'verified' =>
                record.adminNotes?.isNotEmpty == true
                    ? l.verifiedByExpertNotes(record.adminNotes!)
                    : l.verifiedByExpert,
              'rejected' => l.rejectedByExpert,
              _ =>
                record.needsVerification
                    ? l.waitingForReview
                    : l.notReviewedYet,
            },
          ),
        ];

        return ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
          children: [
            AspectRatio(
              aspectRatio: 4 / 3,
              child: WildImage(
                record.imagePath,
                fit: BoxFit.contain,
                radius: 14,
                background: wild.ground,
              ),
            ),
            const SizedBox(height: 14),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    speciesNameForRecord(record, l),
                    style: GoogleFonts.anekLatin(
                      fontSize: 26,
                      height: 1.1,
                      fontWeight: FontWeight.w800,
                      color: wild.ink,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: StatusTag(status),
                ),
              ],
            ),
            if (animal != null && animal.scientificName != animal.name)
              Text(
                animal.scientificName,
                style: GoogleFonts.anekLatin(
                  fontSize: 16,
                  fontStyle: FontStyle.italic,
                  color: wild.muted,
                ),
              ),
            const SizedBox(height: 14),
            for (final (icon, text) in facts)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 5),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(icon, size: 20, color: wild.muted),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        text,
                        style: GoogleFonts.anekLatin(
                          fontSize: 16,
                          color: wild.ink,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 16),
            if (label == null) ...[
              FilledButton.icon(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => IdentificationScreen(
                      image: XFile(record.imagePath),
                      source: ImageSource.gallery,
                      existingRecord: record,
                    ),
                  ),
                ),
                icon: const Icon(Icons.search),
                label: Text(l.identifyAgain),
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => MetadataFormScreen(record: record),
                  ),
                ),
                icon: const Icon(Icons.edit_note),
                label: Text(l.editDetails),
              ),
            ] else
              FilledButton.icon(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => MetadataFormScreen(record: record),
                  ),
                ),
                icon: const Icon(Icons.edit_note),
                label: Text(l.editDetails),
              ),
            if (animal != null) ...[
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => SpeciesDetailScreen(animal: animal),
                  ),
                ),
                child: Text(l.aboutSpeciesButton),
              ),
            ],
            const SizedBox(height: 8),
            TextButton.icon(
              onPressed: () => _delete(context),
              style: TextButton.styleFrom(
                foregroundColor: Theme.of(context).colorScheme.error,
              ),
              icon: const Icon(Icons.delete_outline),
              label: Text(l.deleteReport),
            ),
          ],
        );
      },
    );
  }
}
