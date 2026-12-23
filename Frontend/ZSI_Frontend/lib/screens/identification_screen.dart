import 'dart:async';

import 'package:flutter/foundation.dart';
// ignore: deprecated_member_use, see analysis_options.yaml
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';

import '../core/config/error_handler.dart';
import '../core/services/archive_service.dart';
import '../core/services/identification_service.dart';
import '../core/services/location_service.dart';
import '../core/services/species_lookup_service.dart';
import '../core/theme/app_theme.dart';
import '../l10n/l10n.dart';
import '../shared/models/index.dart';
import '../widgets/wild_widgets.dart';
import 'metadata_form_screen.dart';
import 'species_detail_screen.dart';

/// Below this, the answer is shown as "Unsure" with the best guess.
const double kConfidentMatch = 0.5;

class IdentificationScreen extends StatefulWidget {
  const IdentificationScreen({
    super.key,
    required this.image,
    required this.source,
    this.existingRecord,
    @visibleForTesting this.identify,
    @visibleForTesting this.locate,
  });

  final XFile image;

  /// A gallery photo may have been taken somewhere else, long ago.
  final ImageSource source;

  /// A saved report with no species yet; retrying updates it in place instead
  /// of creating a second report.
  final UploadRecord? existingRecord;

  @visibleForTesting
  final Future<IdentificationOutcome> Function(XFile image)? identify;

  @visibleForTesting
  final Future<LocationData?> Function()? locate;

  /// Save a report without a species when identification fails for connection
  /// or server reasons, but never for an unreadable or too-large photo.
  @visibleForTesting
  static bool shouldSaveOnFailure(Object error) =>
      error is! ValidationException;

  @override
  State<IdentificationScreen> createState() => _IdentificationScreenState();
}

class _IdentificationScreenState extends State<IdentificationScreen> {
  Uint8List? _bytes;
  IdentificationOutcome? _outcome;
  Animal? _topAnimal;
  final Map<String, Animal?> _animals = {};
  String? _error;
  bool _working = true;
  UploadRecord? _record;
  bool _locating = false;
  bool _locationFailed = false;

  bool get _fromGallery => widget.source == ImageSource.gallery;

  @override
  void initState() {
    super.initState();
    _record = widget.existingRecord;
    widget.image.readAsBytes().then((b) {
      if (mounted) setState(() => _bytes = b);
    }).catchError((Object e) {
      debugPrint('Could not read photo bytes: $e');
    });
    _run();
  }

  Future<void> _run() async {
    setState(() {
      _working = true;
      _error = null;
    });
    final alreadySaved = _record != null;
    // Ask for location while the photo is being identified, but never hold
    // the answer back for it: a cold GPS at sea can take half a minute.
    final locationFuture = alreadySaved || _fromGallery
        ? null
        : (widget.locate ?? LocationService.currentLocation)();
    try {
      await SpeciesLookupService.loadSpecies();
      final identify = widget.identify ?? IdentificationService.identify;
      final outcome = await identify(widget.image);
      for (final r in outcome.results) {
        _animals[r.label] = SpeciesLookupService.lookupLoaded(r.label);
      }
      final top = outcome.top;
      final UploadRecord record;
      if (_record != null) {
        record =
            await ArchiveService.updateIdentification(
              _record!.id,
              identifiedSpecies: top?.label,
              confidence: top?.confidence,
            ) ??
            _record!;
      } else {
        record = await ArchiveService.archiveUpload(
          image: widget.image,
          identifiedSpecies: top?.label,
          confidence: top?.confidence,
          observationDateTime: _fromGallery ? null : DateTime.now(),
        );
        // Runs on even if the user leaves this screen.
        if (locationFuture != null) {
          unawaited(_attachLocation(record.id, locationFuture));
        }
      }
      if (!mounted) return;
      setState(() {
        _outcome = outcome;
        _topAnimal = top == null ? null : _animals[top.label];
        // The location may already have been attached.
        _record = ArchiveService.getById(record.id) ?? record;
        _working = false;
      });
    } catch (e) {
      debugPrint('Identification failed: $e');
      if (_record == null && IdentificationScreen.shouldSaveOnFailure(e)) {
        final saved = await ArchiveService.archiveUpload(
          image: widget.image,
          identifiedSpecies: null,
          confidence: null,
          observationDateTime: _fromGallery ? null : DateTime.now(),
        );
        _record = ArchiveService.getById(saved.id) ?? saved;
        if (locationFuture != null) {
          unawaited(_attachLocation(saved.id, locationFuture));
        }
      }
      if (!mounted) return;
      setState(() {
        _error = _errorMessage(context.l10n, e);
        _working = false;
      });
    }
  }

  Future<void> _attachLocation(
    String recordId,
    Future<LocationData?> pending,
  ) async {
    _locating = true;
    final location = await pending;
    if (location != null) {
      await ArchiveService.attachLocation(recordId, location);
    }
    if (!mounted) return;
    setState(() {
      _locating = false;
      _locationFailed = location == null;
      if (_record?.id == recordId) {
        _record = ArchiveService.getById(recordId) ?? _record;
      }
    });
  }

  /// The person says they are still where they saw the animal.
  void _useCurrentLocation() {
    final record = _record;
    if (record == null) return;
    setState(() {
      unawaited(_attachLocation(record.id, LocationService.currentLocation()));
    });
  }

  Future<void> _setDate() async {
    final record = _record;
    if (record == null) return;
    final when = await pickSightingTime(context, null);
    if (when == null) return;
    // The location may have arrived while the pickers were open.
    final updated = (ArchiveService.getById(record.id) ?? record).copyWith(
      observationDateTime: when,
    );
    await ArchiveService.updateRecord(updated);
    if (mounted) setState(() => _record = updated);
  }

  /// The user's language, whatever the error's own (English) message says.
  static String _errorMessage(AppLocalizations l, Object e) => switch (e) {
    NotConfiguredError() => l.errorNotSetUp,
    NetworkException() => l.errorNoConnection,
    AuthException() => l.errorNotAuthorised,
    PhotoTooLargeError() => l.errorPhotoTooLarge,
    TooManyPhotosError() => l.errorTooManyPhotos,
    ValidationException() => l.errorPhotoUnreadable,
    AppError() => l.errorServer,
    _ => l.errorGeneric,
  };

  ProtectionStatus get _status {
    final top = _outcome?.top;
    if (top == null || top.confidence < kConfidentMatch || _topAnimal == null) {
      return ProtectionStatus.unsure;
    }
    return ProtectionStatusX.fromSchedule(_topAnimal!.schedule);
  }

  Future<void> _addDetails() async {
    final record = _record;
    if (record == null) return;
    final updated = await Navigator.of(context).push<UploadRecord>(
      MaterialPageRoute(builder: (_) => MetadataFormScreen(record: record)),
    );
    if (updated != null && mounted) {
      setState(() => _record = updated);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.detailsSaved)),
      );
    }
  }

  Future<void> _retake() async {
    XFile? image;
    try {
      image = await ImagePicker().pickImage(
        source: ImageSource.camera,
        imageQuality: 90,
        maxWidth: 2048,
        maxHeight: 2048,
      );
    } catch (e) {
      debugPrint('Camera unavailable: $e');
    }
    if (image == null || !mounted) return;
    await Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) =>
            IdentificationScreen(image: image!, source: ImageSource.camera),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final wild = WildColors.of(context);
    if (_working) return _loading(wild);
    if (_error != null) return _failure(wild);
    return _result(wild);
  }

  // ---------------------------------------------------------------- loading

  Widget _loading(WildColors wild) {
    return Scaffold(
      backgroundColor: wild.shell,
      appBar: AppBar(
        backgroundColor: wild.shell,
        foregroundColor: wild.onShell,
        title: Text(
          context.l10n.checkingPhoto,
          // The theme's title colour is for light backgrounds.
          style: TextStyle(color: wild.onShell),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: _photo(wild, fit: BoxFit.contain)),
              const SizedBox(height: 24),
              LinearProgressIndicator(
                minHeight: 6,
                borderRadius: BorderRadius.circular(3),
                color: wild.accent,
                backgroundColor: wild.shellRaised,
              ),
              const SizedBox(height: 14),
              Text(
                context.l10n.checkingAgainst,
                style: GoogleFonts.anekLatin(fontSize: 17, color: wild.onShell),
              ),
              const SizedBox(height: 4),
              Text(
                context.l10n.usuallySeconds,
                style: GoogleFonts.anekLatin(
                  fontSize: 15,
                  color: wild.shellMuted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _photo(
    WildColors wild, {
    BoxFit fit = BoxFit.cover,
    double? size,
    double radius = 14,
    Color? background,
  }) {
    final bytes = _bytes;
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: Container(
        width: size,
        height: size,
        color: background ?? wild.card,
        child: bytes == null
            ? const SizedBox.shrink()
            : Image.memory(
                bytes,
                fit: fit,
                gaplessPlayback: true,
                semanticLabel: context.l10n.yourPhoto,
              ),
      ),
    );
  }

  // ---------------------------------------------------------------- failure

  Widget _failure(WildColors wild) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.couldNotCheck)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            SizedBox(height: 220, child: _photo(wild, fit: BoxFit.contain)),
            const SizedBox(height: 24),
            Icon(Icons.cloud_off_outlined, size: 40, color: wild.muted),
            const SizedBox(height: 12),
            Text(
              _error!,
              textAlign: TextAlign.center,
              style: GoogleFonts.anekLatin(
                fontSize: 18,
                height: 1.4,
                color: wild.ink,
              ),
            ),
            if (_record != null) ...[
              const SizedBox(height: 16),
              _note(
                wild,
                Icons.bookmark_added_outlined,
                context.l10n.savedForLater,
              ),
            ],
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _run,
              icon: const Icon(Icons.refresh),
              label: Text(context.l10n.tryAgain),
            ),
            const SizedBox(height: 10),
            OutlinedButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(context.l10n.back),
            ),
          ],
        ),
      ),
    );
  }

  // ----------------------------------------------------------------- result

  Widget _result(WildColors wild) {
    final status = _status;
    final top = _outcome?.top;
    final alternatives = _outcome?.results.skip(1).toList() ?? const [];

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: Theme.of(context).brightness == Brightness.dark
          ? SystemUiOverlayStyle.light
          : SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: wild.ground,
        body: CustomScrollView(
          slivers: [
            SliverSafeArea(
              bottom: false,
              sliver: SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(8, 4, 16, 0),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: Icon(Icons.arrow_back, color: wild.ink),
                      tooltip: context.l10n.back,
                    ),
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
              sliver: SliverList.list(
                children: [
                  _reportCard(wild, status, top),
                  const SizedBox(height: 14),
                  _savedLine(wild),
                  const SizedBox(height: 16),
                  if (_outcome?.isOffline ?? false) ...[
                    _note(
                      wild,
                      Icons.signal_wifi_off,
                      context.l10n.offlineNote,
                    ),
                    const SizedBox(height: 12),
                  ],
                  if (_outcome?.isDemo ?? false) ...[
                    _note(
                      wild,
                      Icons.science_outlined,
                      context.l10n.demoNote,
                    ),
                    const SizedBox(height: 12),
                  ],
                  if (alternatives.isNotEmpty) ...[
                    _alternatives(wild, alternatives, status),
                  ],
                ],
              ),
            ),
          ],
        ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                FilledButton.icon(
                  onPressed: _addDetails,
                  icon: const Icon(Icons.edit_note),
                  label: Text(
                    (_record?.habitatType != null)
                        ? context.l10n.editReportDetails
                        : context.l10n.addDetailsForZsi,
                  ),
                ),
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  onPressed: _retake,
                  icon: const Icon(Icons.photo_camera_outlined),
                  label: Text(context.l10n.retakePhoto),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// The report as one card in its status colour: photo, verdict, species.
  Widget _reportCard(
    WildColors wild,
    ProtectionStatus status,
    IdentificationResult? top,
  ) {
    return Material(
      color: status.color,
      borderRadius: BorderRadius.circular(22),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(height: 220, child: _photo(wild, radius: 0, background: status.color)),
          _verdict(status),
          _matchInfo(status, top),
        ],
      ),
    );
  }

  Widget _verdict(ProtectionStatus status) {
    final fg = status.onColor;
    final l = context.l10n;
    final (eyebrow, headline, body) = switch (status) {
      ProtectionStatus.scheduleI => (
        l.schedIEyebrow,
        l.schedIHeadline,
        l.schedIBody,
      ),
      ProtectionStatus.scheduleII => (
        l.schedIIEyebrow,
        l.schedIIHeadline,
        l.schedIIBody,
      ),
      ProtectionStatus.unsure => (
        l.unsureEyebrow,
        l.unsureHeadline,
        l.unsureBody,
      ),
      ProtectionStatus.notListed => (
        l.notListedEyebrow,
        l.notListedHeadline,
        l.notListedBody,
      ),
    };
    final isSchedule =
        status == ProtectionStatus.scheduleI ||
        status == ProtectionStatus.scheduleII;

    return Padding(
      padding: const EdgeInsets.fromLTRB(6, 14, 18, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Read the verdict as one announcement.
          Semantics(
            container: true,
            liveRegion: true,
            header: true,
            label: '$eyebrow. ${headline.replaceAll('\n', ' ')} $body',
            excludeSemantics: true,
            child: Padding(
              padding: const EdgeInsets.only(left: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    eyebrow,
                    style: GoogleFonts.anekLatin(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.4,
                      color: fg,
                    ),
                  ),
                  const SizedBox(height: 4),
                  // Shrinks rather than breaking a long word mid-way.
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      headline,
                      style: AppTheme.display(36, fg, locale: l.localeName),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    body,
                    style: GoogleFonts.anekLatin(
                      fontSize: 17,
                      height: 1.4,
                      fontWeight: FontWeight.w500,
                      color: fg,
                    ),
                  ),
                  if (isSchedule) ...[
                    const SizedBox(height: 8),
                    Text(
                      l.listedUnderAct,
                      style: GoogleFonts.anekLatin(
                        fontSize: 14,
                        color: fg.withValues(alpha: 0.9),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _note(WildColors wild, IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: ProtectionStatus.unsure.color.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: wild.ink),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.anekLatin(fontSize: 15, color: wild.ink),
            ),
          ),
        ],
      ),
    );
  }

  Widget _matchInfo(ProtectionStatus status, IdentificationResult? top) {
    final fg = status.onColor;
    final l = context.l10n;
    final animal = _topAnimal;
    final name = animal?.name ?? top?.label ?? l.notRecognised;
    final confidence = top?.confidence ?? 0;
    final label = top == null
        ? l.noSpeciesMatched
        : confidence >= 0.8
        ? l.highConfidence
        : confidence >= kConfidentMatch
        ? l.likelyMatch
        : l.bestGuess;

    final percent = (confidence * 100).round();
    return Semantics(
      container: true,
      button: animal != null,
      label: [
        name,
        if (top != null) l.percentMatch(percent),
        label,
        if (animal != null) l.opensSpeciesDetails,
      ].join('. '),
      excludeSemantics: true,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: animal == null
              ? null
              : () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => SpeciesDetailScreen(animal: animal),
                  ),
                ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 16, 18, 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: GoogleFonts.anekLatin(
                    fontSize: 26,
                    height: 1.1,
                    fontWeight: FontWeight.w700,
                    color: fg,
                  ),
                ),
                if (animal != null && animal.scientificName != animal.name)
                  Text(
                    animal.scientificName,
                    style: GoogleFonts.anekLatin(
                      fontSize: 16,
                      fontStyle: FontStyle.italic,
                      color: fg,
                    ),
                  ),
                const SizedBox(height: 8),
                Text(
                  [if (top != null) l.percentMatch(percent), label].join(' · '),
                  style: GoogleFonts.anekLatin(
                    fontSize: 15,
                    color: fg,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
                if (animal != null)
                  Text(
                    l.aboutThisSpecies,
                    style: GoogleFonts.anekLatin(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      decoration: TextDecoration.underline,
                      decorationColor: fg,
                      color: fg,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _alternatives(
    WildColors wild,
    List<IdentificationResult> alternatives,
    ProtectionStatus topStatus,
  ) {
    final statuses = alternatives.map((r) {
      final a = _animals[r.label];
      return a == null
          ? ProtectionStatus.unsure
          : ProtectionStatusX.fromSchedule(a.schedule);
    }).toList();
    final sameAdvice =
        topStatus != ProtectionStatus.unsure &&
        statuses.every((s) => s == topStatus);

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      decoration: BoxDecoration(
        color: wild.card,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.l10n.alsoPossible,
            style: GoogleFonts.anekLatin(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              letterSpacing: 1,
              color: wild.muted,
            ),
          ),
          for (final (i, r) in alternatives.indexed)
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      _animals[r.label]?.name ?? r.label,
                      style: GoogleFonts.anekLatin(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: wild.ink,
                      ),
                    ),
                  ),
                  Text(
                    '${(r.confidence * 100).round()}%',
                    style: GoogleFonts.anekLatin(
                      fontSize: 15,
                      color: wild.muted,
                    ),
                  ),
                  const SizedBox(width: 8),
                  StatusTag(statuses[i], compact: true),
                ],
              ),
            ),
          if (sameAdvice) ...[
            const SizedBox(height: 10),
            Text(
              context.l10n.sameAdvice,
              style: GoogleFonts.anekLatin(fontSize: 14, color: wild.muted),
            ),
          ],
        ],
      ),
    );
  }

  Widget _savedLine(WildColors wild) {
    final l = context.l10n;
    final loc = MaterialLocalizations.of(context);
    final location = _record?.location;
    final seen = _record?.observationDateTime;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _factLine(
          wild,
          Icons.check_circle_outline,
          (_record?.needsVerification ?? false) ? l.savedForReview : l.saved,
          iconColor: Theme.of(context).colorScheme.primary,
          textColor: wild.ink,
        ),
        const SizedBox(height: 6),
        _factLine(
          wild,
          Icons.place_outlined,
          location != null
              ? LocationService.format(location)
              : _locating
              ? l.findingLocation
              : _fromGallery && !_locationFailed
              ? l.noLocationSaved
              : l.noLocation,
        ),
        if (_fromGallery) ...[
          const SizedBox(height: 6),
          _factLine(
            wild,
            Icons.schedule,
            seen == null
                ? l.dateUnknown
                : '${loc.formatMediumDate(seen)}, ${loc.formatTimeOfDay(TimeOfDay.fromDateTime(seen))}',
          ),
          if (location == null || seen == null) ...[
            const SizedBox(height: 12),
            Semantics(
              container: true,
              child: _note(wild, Icons.photo_library_outlined, l.galleryNote),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                if (location == null)
                  OutlinedButton.icon(
                    onPressed: _locating ? null : _useCurrentLocation,
                    icon: const Icon(Icons.my_location),
                    label: Text(l.stillThere),
                  ),
                if (seen == null)
                  OutlinedButton.icon(
                    onPressed: _setDate,
                    icon: const Icon(Icons.event_outlined),
                    label: Text(l.setDate),
                  ),
              ],
            ),
          ],
        ],
      ],
    );
  }

  Widget _factLine(
    WildColors wild,
    IconData icon,
    String text, {
    Color? iconColor,
    Color? textColor,
  }) {
    // Its own item for screen readers, not part of the buttons' group label.
    return Semantics(
      container: true,
      child: Row(
        children: [
          Icon(icon, size: 20, color: iconColor ?? wild.muted),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.anekLatin(
                fontSize: 15,
                color: textColor ?? wild.muted,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
