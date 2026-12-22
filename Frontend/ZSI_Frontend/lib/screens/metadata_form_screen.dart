// ignore: deprecated_member_use, see analysis_options.yaml
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../core/services/archive_service.dart';
import '../core/theme/app_theme.dart';
import '../l10n/l10n.dart';
import '../shared/models/index.dart';

/// Asks for the date, then the time, an animal was seen. Null if cancelled.
Future<DateTime?> pickSightingTime(
  BuildContext context,
  DateTime? current,
) async {
  final initial = current ?? DateTime.now();
  final date = await showDatePicker(
    context: context,
    initialDate: initial,
    firstDate: DateTime(2000),
    lastDate: DateTime.now(),
  );
  if (date == null || !context.mounted) return null;
  final time = await showTimePicker(
    context: context,
    initialTime: TimeOfDay.fromDateTime(initial),
  );
  return DateTime(
    date.year,
    date.month,
    date.day,
    time?.hour ?? initial.hour,
    time?.minute ?? initial.minute,
  );
}

/// Adds field details to an existing sighting. Returns the updated record.
class MetadataFormScreen extends StatefulWidget {
  const MetadataFormScreen({super.key, required this.record});

  final UploadRecord record;

  // Stored in English; shown with placeName / conditionName.
  static const places = [
    'At sea',
    'Beach or coast',
    'Estuary or backwater',
    'Fish landing centre',
    'Fish market',
    'River or lake',
    'Other',
  ];
  static const conditions = ['Alive', 'Dead', 'Not sure'];

  @override
  State<MetadataFormScreen> createState() => _MetadataFormScreenState();
}

class _MetadataFormScreenState extends State<MetadataFormScreen> {

  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _depth;
  late final TextEditingController _notes;
  String? _place;
  String? _condition;
  DateTime? _when;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final r = widget.record;
    // A place that is no longer offered selects nothing, but is kept on saving.
    _place = r.habitatType;
    final parsed = _splitNotes(r.behaviors);
    _condition = parsed.$1;
    _notes = TextEditingController(text: parsed.$2);
    _depth = TextEditingController(
      text: r.waterDepth == null
          ? ''
          : '${r.waterDepth}'.replaceFirst(RegExp(r'\.0$'), ''),
    );
    _when = r.observationDateTime;
  }

  @override
  void dispose() {
    _depth.dispose();
    _notes.dispose();
    super.dispose();
  }

  /// Notes are stored as `Condition: Alive. <free text>`.
  static (String?, String) _splitNotes(String? stored) {
    if (stored == null) return (null, '');
    final match = RegExp(
      r'^Condition: (Alive|Dead|Not sure)\.\s*',
    ).firstMatch(stored);
    if (match == null) return (null, stored);
    return (match.group(1), stored.substring(match.end));
  }

  Future<void> _pickWhen() async {
    final when = await pickSightingTime(context, _when);
    if (when != null && mounted) setState(() => _when = when);
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    final notes = _notes.text.trim();
    final combined = [
      if (_condition != null) 'Condition: $_condition.',
      if (notes.isNotEmpty) notes,
    ].join(' ');
    // The location may have arrived while this form was open.
    final current =
        ArchiveService.getById(widget.record.id) ?? widget.record;
    final updated = current.copyWith(
      habitatType: () => _place,
      waterDepth: () => double.tryParse(_depth.text.trim()),
      behaviors: () => combined.isEmpty ? null : combined,
      observationDateTime: _when,
    );
    await ArchiveService.updateRecord(updated);
    if (mounted) Navigator.of(context).pop(updated);
  }

  @override
  Widget build(BuildContext context) {
    final wild = WildColors.of(context);
    final labelStyle = GoogleFonts.anekLatin(
      fontSize: 16,
      fontWeight: FontWeight.w700,
      color: wild.ink,
    );
    final loc = MaterialLocalizations.of(context);
    final l = context.l10n;
    final when = _when;

    return Scaffold(
      appBar: AppBar(title: Text(l.reportDetails)),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
          children: [
            Text(
              l.reportDetailsIntro,
              style: GoogleFonts.anekLatin(
                fontSize: 15,
                height: 1.4,
                color: wild.muted,
              ),
            ),
            const SizedBox(height: 22),
            Text(l.whereFound, style: labelStyle),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final p in MetadataFormScreen.places)
                  ChoiceChip(
                    label: Text(placeName(l, p)),
                    selected: _place == p,
                    onSelected: (on) => setState(() => _place = on ? p : null),
                  ),
              ],
            ),
            const SizedBox(height: 22),
            Text(l.wasAlive, style: labelStyle),
            const SizedBox(height: 10),
            SegmentedButton<String>(
              emptySelectionAllowed: true,
              showSelectedIcon: false,
              segments: [
                for (final c in MetadataFormScreen.conditions)
                  ButtonSegment(value: c, label: Text(conditionName(l, c))),
              ],
              selected: {?_condition},
              onSelectionChanged: (s) =>
                  setState(() => _condition = s.isEmpty ? null : s.first),
            ),
            const SizedBox(height: 22),
            Text(l.whenSeen, style: labelStyle),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: _pickWhen,
              icon: const Icon(Icons.event_outlined),
              label: Text(
                when == null
                    ? l.setDate
                    : '${loc.formatMediumDate(when)}, ${loc.formatTimeOfDay(TimeOfDay.fromDateTime(when))}',
              ),
            ),
            const SizedBox(height: 22),
            TextFormField(
              controller: _depth,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(labelText: l.depthLabel),
              validator: (v) {
                final text = v?.trim() ?? '';
                if (text.isEmpty) return null;
                final value = double.tryParse(text);
                if (value == null || value < 0 || value > 11000) {
                  return l.depthInvalid;
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _notes,
              maxLines: 4,
              maxLength: 500,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: l.notes,
                hintText: l.notesHint,
                alignLabelWithHint: true,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          child: FilledButton(
            onPressed: _saving ? null : _save,
            child: Text(_saving ? l.saving : l.saveDetails),
          ),
        ),
      ),
    );
  }
}
