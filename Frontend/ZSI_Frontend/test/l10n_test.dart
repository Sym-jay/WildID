import 'dart:convert';
import 'dart:io';

import 'package:fish_id_india/core/config/error_handler.dart';
import 'package:fish_id_india/core/services/auth_service.dart';
import 'package:fish_id_india/l10n/l10n.dart';
import 'package:fish_id_india/screens/metadata_form_screen.dart';
import 'package:fish_id_india/widgets/wild_widgets.dart';
// ignore: deprecated_member_use, see analysis_options.yaml
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

Map<String, dynamic> _arb(String lang) =>
    jsonDecode(File('lib/l10n/app_$lang.arb').readAsStringSync())
        as Map<String, dynamic>;

Set<String> _placeholders(String text) =>
    RegExp(r'\{(\w+)\}').allMatches(text).map((m) => m[1]!).toSet();

void main() {
  final english = _arb('en');
  final keys = english.keys.where((k) => !k.startsWith('@')).toSet();

  for (final lang in ['ml', 'ta', 'hi']) {
    test('$lang has every string, with the same placeholders', () {
      final other = _arb(lang);
      final otherKeys = other.keys.where((k) => !k.startsWith('@')).toSet();
      expect(otherKeys, keys);
      for (final k in keys.difference({'@@locale'})) {
        expect(
          (other[k] as String).trim(),
          isNotEmpty,
          reason: '$lang: $k is empty',
        );
        expect(
          _placeholders(other[k] as String),
          _placeholders(english[k] as String),
          reason: '$lang: $k',
        );
      }
    });
  }

  test('every stored place and condition has a translation', () {
    for (final lang in AppLocalizations.supportedLocales) {
      final l = lookupAppLocalizations(lang);
      for (final p in MetadataFormScreen.places) {
        final shown = placeName(l, p);
        expect(shown, isNotEmpty);
        if (lang.languageCode != 'en') expect(shown, isNot(p), reason: '$lang $p');
      }
      for (final c in MetadataFormScreen.conditions) {
        if (lang.languageCode != 'en') {
          expect(conditionName(l, c), isNot(c), reason: '$lang $c');
        }
      }
    }
  });

  test('relative times follow the language', () async {
    // The app gets these from flutter_localizations; a unit test has none.
    await initializeDateFormatting();
    final now = DateTime(2026, 12, 5, 15);
    final ml = lookupAppLocalizations(const Locale('ml'));
    expect(
      friendlyTime(now.subtract(const Duration(minutes: 5)), now: now, l10n: ml),
      '5 മിനിറ്റ് മുമ്പ്',
    );
    expect(
      friendlyTime(DateTime(2026, 11, 12), now: now),
      '12 Nov',
      reason: 'English stays the default',
    );
  });

  test('sign-in errors are shown in the chosen language', () {
    final hi = lookupAppLocalizations(const Locale('hi'));
    for (final problem in AuthProblem.values) {
      final message = authErrorMessage(hi, AuthFailure(problem, 'English'));
      expect(message, isNot('English'), reason: '$problem');
      expect(message, isNot(englishL10n.authFailed), reason: '$problem');
    }
    expect(
      authErrorMessage(hi, NetworkException('offline')),
      hi.errorNoConnection,
    );
    // Messages from the server are English; the user gets their own language.
    expect(authErrorMessage(hi, AuthException('Bad key')), hi.errorServer);
  });
}
