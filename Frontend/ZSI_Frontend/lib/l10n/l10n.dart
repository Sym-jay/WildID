import 'package:flutter/widgets.dart';

import '../core/config/error_handler.dart';
import '../core/services/auth_service.dart';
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

/// Sign-in and sign-up errors in the user's language. Messages the server
/// sends are English, so they are replaced too.
String authErrorMessage(AppLocalizations l, Object e) => switch (e) {
  AuthFailure(problem: AuthProblem.emailTaken) => l.authEmailTaken,
  AuthFailure(problem: AuthProblem.lockedOut) => l.authLockedOut,
  AuthFailure(problem: AuthProblem.phoneNotRegistered) =>
    l.authPhoneNotRegistered,
  AuthFailure(problem: AuthProblem.requestNewCode) => l.authRequestNewCode,
  AuthFailure(problem: AuthProblem.smsNotSetUp) => l.authSmsNotSetUp,
  AuthFailure(problem: AuthProblem.failed) => l.authFailed,
  NetworkException() => l.errorNoConnection,
  AuthException() => l.errorServer,
  _ => l.authFailed,
};

/// Conditions, also stored in English.
String conditionName(AppLocalizations l, String stored) => switch (stored) {
  'Alive' => l.conditionAlive,
  'Dead' => l.conditionDead,
  'Not sure' => l.conditionNotSure,
  _ => stored,
};
