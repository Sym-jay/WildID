import 'package:flutter/widgets.dart';

import 'app_localizations.dart';

export 'app_localizations.dart';

extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

/// English, for code that runs without a widget tree (tests, defaults).
final AppLocalizations englishL10n = lookupAppLocalizations(const Locale('en'));

/// Places are stored in English (reports and CSV export stay comparable);
/// this shows them in the reader's language.
String placeName(AppLocalizations l, String stored) => switch (stored) {
  'At sea' => l.placeAtSea,
  'Beach or coast' => l.placeBeach,
  'Estuary or backwater' => l.placeEstuary,
  'Fish landing centre' => l.placeLandingCentre,
  'Fish market' => l.placeMarket,
  'River or lake' => l.placeRiver,
  'Other' => l.placeOther,
  _ => stored,
};

/// Conditions, also stored in English.
String conditionName(AppLocalizations l, String stored) => switch (stored) {
  'Alive' => l.conditionAlive,
  'Dead' => l.conditionDead,
  'Not sure' => l.conditionNotSure,
  _ => stored,
};
