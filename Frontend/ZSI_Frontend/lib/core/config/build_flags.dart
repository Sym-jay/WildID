import 'package:flutter/foundation.dart';

/// Switches chosen when the app is built, with `--dart-define=NAME=true`.
abstract final class BuildFlags {
  static const bool _expert = bool.fromEnvironment('ZSI_EXPERT');

  /// Tests set this to try both builds; leave it null otherwise.
  @visibleForTesting
  static bool? debugExpert;

  /// The expert build, for ZSI staff, includes Expert review. The build for
  /// fishers leaves it out, so nobody can mark their own report as verified.
  static bool get expert => debugExpert ?? _expert;
}
