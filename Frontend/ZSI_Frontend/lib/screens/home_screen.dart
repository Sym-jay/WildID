import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';

import '../core/services/archive_service.dart';
import '../core/services/identification_service.dart';
import '../core/services/species_lookup_service.dart';
import '../core/theme/app_theme.dart';
import '../l10n/l10n.dart';
import '../shared/models/index.dart';
import '../widgets/wild_widgets.dart';
import 'browse_species_screen.dart';
import 'identification_screen.dart';
import 'profile_screen.dart';
import 'upload_history_screen.dart' show UploadHistoryScreen, showSightingSheet;

/// Protection status of a saved sighting, from the species it was matched to.
ProtectionStatus statusForRecord(UploadRecord record) {
  final label = record.verifiedSpecies ?? record.identifiedSpecies;
  if (label == null) return ProtectionStatus.unsure;
  if ((record.confidence ?? 1) < 0.5 && record.verifiedSpecies == null) {
    return ProtectionStatus.unsure;
  }
  final animal = SpeciesLookupService.lookupLoaded(label);
  if (animal == null) return ProtectionStatus.unsure;
  return ProtectionStatusX.fromSchedule(animal.schedule);
}

/// Display name for a sighting's species (common name when we know it).
String speciesNameForRecord(UploadRecord record, [AppLocalizations? l]) {
  final label = record.verifiedSpecies ?? record.identifiedSpecies;
  if (label == null) return (l ?? englishL10n).notRecognised;
  return SpeciesLookupService.lookupLoaded(label)?.name ?? label;
}

/// App shell: Identify, Species, History, Profile.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, this.initialTab = 0});

  final int initialTab;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late int _tab = widget.initialTab;

  @override
  Widget build(BuildContext context) {
    final pages = [
      IdentifyTab(onSeeHistory: () => setState(() => _tab = 2)),
      const BrowseSpeciesScreen(),
      const UploadHistoryScreen(),
      const ProfileScreen(),
    ];
    final l = context.l10n;
    return Scaffold(
      body: IndexedStack(index: _tab, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.photo_camera_outlined),
            selectedIcon: const Icon(Icons.photo_camera),
            label: l.navIdentify,
          ),
          NavigationDestination(
            icon: const Icon(Icons.set_meal_outlined),
            selectedIcon: const Icon(Icons.set_meal),
            label: l.navSpecies,
          ),
          NavigationDestination(
            icon: const Icon(Icons.history),
            label: l.navHistory,
          ),
          NavigationDestination(
            icon: const Icon(Icons.person_outline),
            selectedIcon: const Icon(Icons.person),
            label: l.navProfile,
          ),
        ],
      ),
    );
  }
}

/// Start an identification from the camera or gallery.
Future<void> startIdentification(
  BuildContext context,
  ImageSource source,
) async {
  final messenger = ScaffoldMessenger.of(context);
  final l = context.l10n;
  final navigator = Navigator.of(context);
  try {
    final image = await ImagePicker().pickImage(
      source: source,
      imageQuality: 90,
      maxWidth: 2048,
      maxHeight: 2048,
    );
    if (image == null) return;
    await navigator.push(
      MaterialPageRoute(builder: (_) => IdentificationScreen(image: image)),
    );
  } on PlatformException catch (e) {
    final camera = source == ImageSource.camera;
    final denied = e.code.contains('denied');
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          switch ((camera, denied)) {
            (true, true) => l.cameraDenied,
            (true, false) => l.cameraFailed,
            (false, true) => l.photosDenied,
            (false, false) => l.photosFailed,
          },
        ),
      ),
    );
  }
}

class IdentifyTab extends StatefulWidget {
  const IdentifyTab({super.key, required this.onSeeHistory});

  final VoidCallback onSeeHistory;

  @override
  State<IdentifyTab> createState() => _IdentifyTabState();
}

class _IdentifyTabState extends State<IdentifyTab> {
  @override
  void initState() {
    super.initState();
    // Species names and schedules for the recent list.
    SpeciesLookupService.loadSpecies().then((_) {
      if (mounted) setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    final wild = WildColors.of(context);
    final l = context.l10n;
    final topInset = MediaQuery.paddingOf(context).top;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: Theme.of(context).brightness == Brightness.dark
          ? SystemUiOverlayStyle.light
          : SystemUiOverlayStyle.dark,
      child: ColoredBox(
        color: wild.ground,
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(20, topInset + 16, 20, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _brandRow(wild),
                    const SizedBox(height: 22),
                    Semantics(
                      header: true,
                      // Shrinks rather than breaking a long word mid-way.
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          l.homeHeadline,
                          style: AppTheme.display(
                            46,
                            wild.ink,
                            locale: l.localeName,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 320),
                      child: Text(
                        l.homeIntro,
                        style: GoogleFonts.anekLatin(
                          fontSize: 17,
                          height: 1.4,
                          color: wild.muted,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: FilledButton.icon(
                            onPressed: () => startIdentification(
                              context,
                              ImageSource.camera,
                            ),
                            style: FilledButton.styleFrom(
                              textStyle: GoogleFonts.anekLatin(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            icon: const Icon(Icons.photo_camera, size: 24),
                            label: Text(l.takePhoto),
                          ),
                        ),
                        const SizedBox(width: 10),
                        SizedBox(
                          width: 56,
                          height: 56,
                          child: FilledButton(
                            onPressed: () => startIdentification(
                              context,
                              ImageSource.gallery,
                            ),
                            style: FilledButton.styleFrom(
                              padding: EdgeInsets.zero,
                              backgroundColor: wild.line,
                              foregroundColor: wild.ink,
                              minimumSize: const Size(56, 56),
                            ),
                            child: Icon(
                              Icons.photo_library_outlined,
                              semanticLabel: l.chooseFromGallery,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SliverToBoxAdapter(child: StatusKey()),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
              sliver: SliverToBoxAdapter(
                child: ValueListenableBuilder<int>(
                  valueListenable: ArchiveService.changes,
                  builder: (context, _, __) => _recent(context, wild),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _brandRow(WildColors wild) {
    final l = context.l10n;
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.asset(
            'assets/images/logo.jpg',
            width: 38,
            height: 38,
            semanticLabel: l.zsiLogo,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'WildID',
                style: GoogleFonts.anekLatin(
                  fontSize: 21,
                  fontWeight: FontWeight.w800,
                  color: wild.ink,
                  height: 1,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                l.zsiName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.anekLatin(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.2,
                  color: wild.muted,
                ),
              ),
            ],
          ),
        ),
        if (IdentificationService.demoMode)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
            decoration: BoxDecoration(
              color: ProtectionStatus.unsure.color,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              l.demoMode,
              style: GoogleFonts.anekLatin(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: ProtectionStatus.unsure.onColor,
              ),
            ),
          ),
      ],
    );
  }

  Widget _recent(BuildContext context, WildColors wild) {
    final records = ArchiveService.getUploadHistory();
    final l = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(
          l.recentReports,
          action: records.length > 3 ? l.seeAll : null,
          onAction: widget.onSeeHistory,
        ),
        const SizedBox(height: 8),
        if (records.isEmpty)
          Container(
            decoration: BoxDecoration(
              color: wild.card,
              borderRadius: BorderRadius.circular(16),
            ),
            child: EmptyState(
              icon: Icons.photo_camera_outlined,
              title: l.noReportsTitle,
              message: l.noReportsBody,
            ),
          )
        else
          ReportCardStack(
            // Oldest at the back, newest in front and open.
            records: records.take(4).toList().reversed.toList(),
            onTap: (r) => showSightingSheet(context, r.id),
          ),
      ],
    );
  }
}

/// One sighting in a list: photo, species, place/time, status tag.
class SightingRow extends StatelessWidget {
  const SightingRow({super.key, required this.record, this.onTap});

  final UploadRecord record;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final wild = WildColors.of(context);
    final l = context.l10n;
    final status = statusForRecord(record);
    final habitat = record.habitatType;
    final place =
        record.location?.address ??
        (habitat == null ? null : placeName(l, habitat)) ??
        (record.location?.latitude != null ? l.locationSaved : null);
    final when = friendlyTime(
      record.observationDateTime ?? record.timestamp,
      l10n: l,
    );
    final subtitle = [
      if (record.status == 'verified') l.verified,
      if (place != null) place,
      when,
    ].join(' · ');

    // Own ink surface: rows sit on a coloured card, which would hide the ripple.
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              WildImage(record.imagePath, width: 52, height: 52),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      speciesNameForRecord(record, l),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.anekLatin(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: wild.ink,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.anekLatin(
                        fontSize: 14,
                        color: wild.muted,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              StatusTag(status),
            ],
          ),
        ),
      ),
    );
  }
}

/// Reports as a stack of cards coloured by legal status, newest in front.
/// Older cards show only their status and species; the last one is open.
class ReportCardStack extends StatelessWidget {
  const ReportCardStack({super.key, required this.records, this.onTap});

  /// Oldest first.
  final List<UploadRecord> records;
  final ValueChanged<UploadRecord>? onTap;

  @override
  Widget build(BuildContext context) {
    final statuses = records.map(statusForRecord).toList();
    // Cards further back are darker, so cards of the same status still read
    // as separate cards.
    final n = records.length;
    double shade(int i) => (0.12 * (n - 1 - i)).clamp(0.0, 0.36);
    Color colour(int i) =>
        Color.lerp(statuses[i].color, Colors.black, shade(i))!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (i, r) in records.indexed)
          // The card behind shows through this card's rounded top corners.
          ColoredBox(
            color: i == 0 ? Colors.transparent : colour(i - 1),
            child: ReportCard(
              record: r,
              status: statuses[i],
              color: colour(i),
              open: i == records.length - 1,
              onTap: onTap == null ? null : () => onTap!(r),
            ),
          ),
      ],
    );
  }
}

/// One report as a card in its status colour.
class ReportCard extends StatelessWidget {
  const ReportCard({
    super.key,
    required this.record,
    required this.status,
    this.color,
    this.open = true,
    this.onTap,
  });

  final UploadRecord record;
  final ProtectionStatus status;

  /// Card colour; defaults to the status colour.
  final Color? color;

  /// Open cards show the photo, place and time; closed ones only the header.
  final bool open;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final fg = status.onColor;
    final label = record.verifiedSpecies ?? record.identifiedSpecies;
    final animal = label == null ? null : SpeciesLookupService.lookupLoaded(label);
    final name = speciesNameForRecord(record, l);
    final habitat = record.habitatType;
    final place =
        record.location?.address ??
        (habitat == null ? null : placeName(l, habitat)) ??
        (record.location?.latitude != null ? l.locationSaved : null);
    final when = friendlyTime(
      record.observationDateTime ?? record.timestamp,
      l10n: l,
    );
    final radius = open
        ? BorderRadius.circular(20)
        : const BorderRadius.vertical(top: Radius.circular(20));

    final header = Padding(
      padding: EdgeInsets.fromLTRB(18, 14, 18, open ? 12 : 22),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  [
                    status.label(l),
                    if (record.status == 'verified') l.verified,
                  ].join(' · '),
                  style: GoogleFonts.anekLatin(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: fg,
                  ),
                ),
                Text(
                  name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.anekLatin(
                    fontSize: open ? 24 : 20,
                    height: 1.15,
                    fontWeight: FontWeight.w700,
                    color: fg,
                  ),
                ),
                if (open &&
                    animal != null &&
                    animal.scientificName != animal.name)
                  Text(
                    animal.scientificName,
                    style: GoogleFonts.anekLatin(
                      fontSize: 15,
                      fontStyle: FontStyle.italic,
                      color: fg,
                    ),
                  ),
              ],
            ),
          ),
          if (!open) ...[
            const SizedBox(width: 12),
            WildImage(record.imagePath, width: 48, height: 48),
          ],
        ],
      ),
    );

    return Semantics(
      button: onTap != null,
      label: [name, status.label(l), if (place != null) place, when].join(', '),
      excludeSemantics: true,
      child: Material(
        color: color ?? status.color,
        borderRadius: radius,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: open
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    header,
                    WildImage(
                      record.imagePath,
                      height: 200,
                      radius: 0,
                      background: color ?? status.color,
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(18, 12, 18, 14),
                      child: Text(
                        [if (place != null) place, when].join(' · '),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.anekLatin(fontSize: 15, color: fg),
                      ),
                    ),
                  ],
                )
              : header,
        ),
      ),
    );
  }
}
