import 'dart:convert';
import 'dart:io';

import 'package:fish_id_india/core/services/species_lookup_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('every recorded photo credit is complete and reaches the app', () {
    final raw = File('assets/species_data.json').readAsStringSync();
    final withCredit = [
      for (final s in json.decode(raw) as List)
        if ((s as Map).containsKey('imageCredit')) s['name'],
    ];
    expect(withCredit, isNotEmpty);

    final animals = SpeciesLookupService.parse(raw);
    for (final name in withCredit) {
      // A missing field makes the parser drop the whole credit.
      final animal = animals.firstWhere((a) => a.name == name);
      final credit = animal.imageCredit;
      expect(credit, isNotNull, reason: '$name has an incomplete credit');
      expect(credit!.author, isNotEmpty, reason: name);
      expect(credit.license, isNotEmpty, reason: name);
      expect(Uri.parse(credit.licenseUrl).isScheme('https'), isTrue);
      expect(Uri.parse(credit.source).isScheme('https'), isTrue);
      expect(File(animal.imageUrl).existsSync(), isTrue, reason: name);
    }
  });
}
