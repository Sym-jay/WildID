import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../shared/models/index.dart';
import '../config/build_flags.dart';
import 'auth_service.dart';
import 'database_service.dart';

/// Single source of truth for the user's sightings.
///
/// Records live in memory for fast, synchronous reads by the UI and are
/// persisted to the on-device SQLite database (not on web), so history
/// survives restarts. Every change goes through this class so the list, the
/// database and listeners stay in step.
class ArchiveService {
  ArchiveService._();

  static final List<UploadRecord> _records = [];
  static bool _loaded = false;

  /// Bumps on every change; screens listen to rebuild.
  static final ValueNotifier<int> changes = ValueNotifier<int>(0);

  static bool get _persist => !kIsWeb;

  /// Load saved sightings. Safe to call more than once.
  static Future<void> initialize() async {
    if (_loaded) return;
    _loaded = true;
    if (!_persist) return;
    try {
      final saved = await DatabaseService.getAllSightings();
      _records
        ..clear()
        ..addAll(saved)
        ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
      changes.value++;
    } catch (e) {
      debugPrint('Could not load saved sightings: $e');
    }
  }

  /// Copy the picked photo into app storage so it outlives the picker cache.
  static Future<String> _keepImage(XFile image, String recordId) async {
    if (kIsWeb) return image.path;
    try {
      final dir = await getApplicationDocumentsDirectory();
      final folder = Directory(p.join(dir.path, 'sightings'));
      if (!await folder.exists()) await folder.create(recursive: true);
      final ext = p.extension(image.path).isEmpty ? '.jpg' : p.extension(image.path);
      final target = p.join(folder.path, '$recordId$ext');
      await image.saveTo(target);
      return target;
    } catch (e) {
      debugPrint('Could not copy photo, keeping original path: $e');
      return image.path;
    }
  }

  static void _notify() => changes.value++;

  static Future<void> _save(UploadRecord record) async {
    if (!_persist) return;
    try {
      await DatabaseService.saveSighting(record);
    } catch (e) {
      debugPrint('Could not save sighting ${record.id}: $e');
    }
  }

  /// Create a sighting for a photo that was just identified. Leave
  /// [observationDateTime] out when it is not known when the animal was seen.
  static Future<UploadRecord> archiveUpload({
    required XFile image,
    required String? identifiedSpecies,
    required double? confidence,
    LocationData? location,
    DateTime? observationDateTime,
  }) async {
    final recordId = DateTime.now().microsecondsSinceEpoch.toString();
    final imagePath = await _keepImage(image, recordId);
    final record = UploadRecord(
      id: recordId,
      imagePath: imagePath,
      timestamp: DateTime.now(),
      identifiedSpecies: identifiedSpecies,
      confidence: confidence,
      userEmail: AuthService.currentUser,
      userPhone: AuthService.currentUserPhone,
      needsVerification:
          identifiedSpecies == null || (confidence != null && confidence < 0.6),
      location: location,
      status: 'pending',
      observationDateTime: observationDateTime,
    );
    _records.insert(0, record);
    _notify();
    await _save(record);
    return record;
  }

  static UploadRecord? getById(String id) {
    for (final r in _records) {
      if (r.id == id) return r;
    }
    return null;
  }

  /// Replace a record (e.g. after adding details or verifying it).
  static Future<void> updateRecord(UploadRecord record) async {
    final index = _records.indexWhere((r) => r.id == record.id);
    if (index == -1) return;
    _records[index] = record;
    _notify();
    await _save(record);
  }

  /// Add a location that arrived after the sighting was saved.
  static Future<void> attachLocation(String id, LocationData location) async {
    final record = getById(id);
    if (record == null) return;
    await updateRecord(record.copyWith(location: location));
  }

  /// Fill in the species and confidence on a report that was saved without one
  /// (for instance when identification failed without a signal and was retried
  /// later). Leaves the report's id, photo, location and details intact.
  static Future<UploadRecord?> updateIdentification(
    String id, {
    required String? identifiedSpecies,
    required double? confidence,
  }) async {
    final record = getById(id);
    if (record == null) return null;
    final updated = record.copyWith(
      identifiedSpecies: identifiedSpecies,
      confidence: confidence,
      needsVerification:
          identifiedSpecies == null || (confidence != null && confidence < 0.6),
    );
    await updateRecord(updated);
    return updated;
  }

  static Future<void> deleteRecord(String id) async {
    final index = _records.indexWhere((r) => r.id == id);
    if (index == -1) return;
    final removed = _records.removeAt(index);
    _notify();
    if (_persist) {
      try {
        await DatabaseService.deleteSighting(id);
        final file = File(removed.imagePath);
        if (await file.exists()) await file.delete();
      } catch (e) {
        debugPrint('Could not delete sighting $id: $e');
      }
    }
  }

  /// Reports the person using the app may see. A phone can be shared, and
  /// reports hold the GPS position of protected animals, so a signed-in
  /// account's reports are hidden from guests and other accounts. Guest
  /// reports have no owner and stay visible. The expert build sees all.
  static List<UploadRecord> get _visible {
    if (BuildFlags.expert) return _records;
    final me = AuthService.currentUser;
    return _records
        .where((r) => r.userEmail == null || r.userEmail == me)
        .toList();
  }

  static List<UploadRecord> getUploadHistory() => List.unmodifiable(_visible);

  static List<UploadRecord> getNeedsVerification() => _visible
      .where((r) => r.needsVerification && r.status == 'pending')
      .toList();

  static List<UploadRecord> getVerifiedRecords() =>
      _visible.where((r) => r.status == 'verified').toList();

  static Future<bool> verifyUpload(
    String recordId,
    String verifiedSpecies,
    String adminNotes, {
    int? expertConfidence,
  }) async {
    final record = getById(recordId);
    if (record == null) return false;
    final updated = record.copyWith(
      status: 'verified',
      verifiedSpecies: verifiedSpecies,
      adminNotes: adminNotes,
      verifiedAt: DateTime.now(),
      expertConfidenceScore: expertConfidence,
      needsVerification: false,
    );
    await updateRecord(updated);
    return true;
  }

  static Future<void> rejectUpload(String recordId, String notes) async {
    final record = getById(recordId);
    if (record == null) return;
    await updateRecord(record.copyWith(status: 'rejected', adminNotes: notes));
  }

  static Map<String, dynamic> getStatistics() {
    final records = _visible;
    final total = records.length;
    final verified = records.where((r) => r.status == 'verified').length;
    final speciesCount = <String, int>{};
    for (final record in records) {
      final species = record.verifiedSpecies ?? record.identifiedSpecies;
      if (species != null) {
        speciesCount[species] = (speciesCount[species] ?? 0) + 1;
      }
    }
    return {
      'total': total,
      'pending': records.where((r) => r.status == 'pending').length,
      'verified': verified,
      'needsVerification': records.where((r) => r.needsVerification).length,
      'verifiedPercentage': total == 0 ? 0.0 : verified * 100 / total,
      'speciesDistribution': speciesCount,
    };
  }

  /// RFC 4180 field quoting. Text that a spreadsheet would run as a formula
  /// (starting with = + - @, tab or carriage return) gets a leading ' so a
  /// note like =HYPERLINK(...) shows as text when ZSI opens the file.
  @visibleForTesting
  static String csvField(Object? value) {
    var text = value?.toString() ?? '';
    if (value is! num && RegExp(r'^[=+\-@\t\r]').hasMatch(text)) {
      text = "'$text";
    }
    if (text.contains(RegExp(r'[",\r\n]'))) {
      return '"${text.replaceAll('"', '""')}"';
    }
    return text;
  }

  /// One row per report. New columns go at the end, so that spreadsheets
  /// built on the older ones keep working. `Timestamp` is when the report was
  /// saved; `SeenAt` is when the animal was seen, empty when nobody knows.
  static Future<String> exportToCSV() async {
    final buffer = StringBuffer()
      ..writeln(
        'ID,Timestamp,Species,Confidence,Status,Latitude,Longitude,Habitat,Notes,UserEmail,VerifiedAt,'
        'SeenAt,DepthMetres,AccuracyMetres,ExpertNotes,AppSpecies,ExpertSpecies',
      );
    for (final r in _visible) {
      buffer.writeln([
        r.id,
        r.timestamp.toIso8601String(),
        r.verifiedSpecies ?? r.identifiedSpecies ?? 'Unknown',
        r.confidence?.toStringAsFixed(2) ?? '',
        r.status,
        r.location?.latitude ?? '',
        r.location?.longitude ?? '',
        r.habitatType ?? '',
        r.behaviors ?? '',
        r.userEmail ?? 'Guest',
        r.verifiedAt?.toIso8601String() ?? '',
        r.observationDateTime?.toIso8601String() ?? '',
        r.waterDepth ?? '',
        r.location?.accuracy ?? '',
        r.adminNotes ?? '',
        r.identifiedSpecies ?? '',
        r.verifiedSpecies ?? '',
      ].map(csvField).join(','));
    }
    return buffer.toString();
  }

  /// Test hook: forget the in-memory list and read everything back from the
  /// database, as a cold app start would.
  @visibleForTesting
  static Future<void> reloadFromStorageForTest() async {
    _records.clear();
    _loaded = false;
    await initialize();
  }

  /// Test hook: clear all in-memory state.
  @visibleForTesting
  static void resetForTest() {
    _records.clear();
    _loaded = true;
  }
}
