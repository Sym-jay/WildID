// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get navIdentify => 'Identify';

  @override
  String get navSpecies => 'Species';

  @override
  String get navHistory => 'History';

  @override
  String get navProfile => 'Profile';

  @override
  String get homeHeadline => 'IS IT\nPROTECTED?';

  @override
  String get homeIntro =>
      'Photograph the animal. You get its protection status in seconds.';

  @override
  String get takePhoto => 'Take photo';

  @override
  String get chooseFromGallery => 'Choose from gallery';

  @override
  String get zsiLogo => 'ZSI logo';

  @override
  String get zsiName => 'ZOOLOGICAL SURVEY OF INDIA';

  @override
  String get splashTagline => 'Protected marine species of India';

  @override
  String get demoMode => 'Demo mode';

  @override
  String get recentReports => 'Your recent reports';

  @override
  String get seeAll => 'See all';

  @override
  String get noReportsTitle => 'No reports yet';

  @override
  String get noReportsBody =>
      'Your identified animals appear here, with their protection status.';

  @override
  String get locationSaved => 'Location saved';

  @override
  String get verified => 'Verified';

  @override
  String get notRecognised => 'Not recognised';

  @override
  String get cameraDenied =>
      'WildID needs access to your camera. Allow it in your phone settings.';

  @override
  String get photosDenied =>
      'WildID needs access to your photos. Allow it in your phone settings.';

  @override
  String get cameraFailed => 'Could not open the camera. Try again.';

  @override
  String get photosFailed => 'Could not open the photos. Try again.';

  @override
  String get checkingPhoto => 'Checking photo';

  @override
  String get checkingAgainst => 'Checking against India\'s protected species…';

  @override
  String get usuallySeconds => 'This usually takes a few seconds.';

  @override
  String get yourPhoto => 'Your photo';

  @override
  String get couldNotCheck => 'Could not check photo';

  @override
  String get tryAgain => 'Try again';

  @override
  String get back => 'Back';

  @override
  String get offlineNote => 'No connection: identified on this phone.';

  @override
  String get demoNote => 'Demo result: this build does not contact the server.';

  @override
  String get editReportDetails => 'Edit report details';

  @override
  String get addDetailsForZsi => 'Add details for ZSI';

  @override
  String get retakePhoto => 'Retake photo';

  @override
  String get detailsSaved => 'Details saved to this report';

  @override
  String get schedIEyebrow => 'SCHEDULE I';

  @override
  String get schedIHeadline => 'PROTECTED.\nDO NOT KEEP.';

  @override
  String get schedIBody =>
      'Release it alive if you can. Catching, keeping or selling this species is an offence.';

  @override
  String get schedIIEyebrow => 'SCHEDULE II';

  @override
  String get schedIIHeadline => 'PROTECTED.\nRELEASE IT.';

  @override
  String get schedIIBody =>
      'Catching or trading this species is controlled by law. Release it alive if you can.';

  @override
  String get unsureEyebrow => 'UNSURE';

  @override
  String get unsureHeadline => 'CAN\'T TELL.\nRETAKE.';

  @override
  String get unsureBody =>
      'The match is not strong enough. Photograph the whole animal in daylight, from the side or top.';

  @override
  String get notListedEyebrow => 'NOT LISTED';

  @override
  String get notListedHeadline => 'NOT ON THE\nPROTECTED LIST.';

  @override
  String get notListedBody =>
      'This species is not in WildID\'s protected list. Local fishing rules still apply.';

  @override
  String get listedUnderAct =>
      'Listed under India\'s Wildlife (Protection) Act, 1972.';

  @override
  String get noSpeciesMatched => 'No species matched';

  @override
  String get highConfidence => 'High confidence match';

  @override
  String get likelyMatch => 'Likely match, check the details';

  @override
  String get bestGuess => 'Best guess only';

  @override
  String percentMatch(int percent) {
    return '$percent percent match';
  }

  @override
  String get opensSpeciesDetails => 'Opens species details';

  @override
  String get aboutThisSpecies => 'About this species ›';

  @override
  String get alsoPossible => 'ALSO POSSIBLE';

  @override
  String get sameAdvice =>
      'These are also protected, so the advice stays the same.';

  @override
  String get savedForReview =>
      'Saved to your reports and marked for expert review';

  @override
  String get saved => 'Saved to your reports';

  @override
  String get findingLocation => 'Finding location…';

  @override
  String get noLocation => 'No location (turn on GPS to add it)';

  @override
  String get errorGeneric =>
      'Something went wrong while checking the photo. Try again.';

  @override
  String get errorNoConnection =>
      'Could not reach the server. Check your signal and try again.';

  @override
  String get errorNotAuthorised =>
      'This app version is not authorised to use the server.';

  @override
  String get errorPhotoTooLarge =>
      'The photo is too large. Try again with a smaller one.';

  @override
  String get errorPhotoUnreadable =>
      'The photo could not be read. Use a JPG or PNG.';

  @override
  String get errorServer => 'The server had a problem. Try again later.';

  @override
  String get errorNotSetUp => 'Identification is not set up in this build.';

  @override
  String get reportDetails => 'Report details';

  @override
  String get reportDetailsIntro =>
      'These details help ZSI researchers map where protected species are found. Everything is optional.';

  @override
  String get whereFound => 'Where was it found?';

  @override
  String get wasAlive => 'Was the animal alive?';

  @override
  String get whenSeen => 'When did you see it?';

  @override
  String get depthLabel => 'Water depth in metres (if known)';

  @override
  String get depthInvalid => 'Enter a depth in metres, like 12';

  @override
  String get notes => 'Notes';

  @override
  String get notesHint =>
      'Size, number of animals, gear used, anything unusual';

  @override
  String get saving => 'Saving…';

  @override
  String get saveDetails => 'Save details';

  @override
  String get placeAtSea => 'At sea';

  @override
  String get placeBeach => 'Beach or coast';

  @override
  String get placeEstuary => 'Estuary or backwater';

  @override
  String get placeLandingCentre => 'Fish landing centre';

  @override
  String get placeMarket => 'Fish market';

  @override
  String get placeRiver => 'River or lake';

  @override
  String get placeOther => 'Other';

  @override
  String get conditionAlive => 'Alive';

  @override
  String get conditionDead => 'Dead';

  @override
  String get conditionNotSure => 'Not sure';

  @override
  String get tagSchedI => 'SCH. I';

  @override
  String get tagSchedII => 'SCH. II';

  @override
  String get tagUnsure => 'UNSURE';

  @override
  String get tagNotListed => 'NOT LISTED';

  @override
  String get statusSchedI => 'Schedule I, protected';

  @override
  String get statusSchedII => 'Schedule II, protected';

  @override
  String get statusUnsure => 'Unsure';

  @override
  String get statusNotListed => 'Not listed';

  @override
  String get keyRelease => 'Release';

  @override
  String get keyProtected => 'Protected';

  @override
  String get keyRetake => 'Retake';

  @override
  String get keyLocalRules => 'Local rules';

  @override
  String get justNow => 'Just now';

  @override
  String minutesAgo(int n) {
    return '$n min ago';
  }

  @override
  String hoursAgo(int n) {
    return '$n h ago';
  }

  @override
  String get yesterday => 'Yesterday';

  @override
  String get signIn => 'Sign in';

  @override
  String get signInIntro =>
      'Sign in to keep your reports and get SMS alerts. You can also continue as a guest.';

  @override
  String get email => 'Email';

  @override
  String get enterEmail => 'Enter your email';

  @override
  String get enterValidEmail => 'Enter a valid email, like name@example.com';

  @override
  String get password => 'Password';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get enterPassword => 'Enter your password';

  @override
  String get wrongEmailPassword => 'That email and password do not match.';

  @override
  String get signingIn => 'Signing in…';

  @override
  String get signInWithSms => 'Sign in with a code by SMS';

  @override
  String get newToWildid => 'New to WildID?';

  @override
  String get createAccount => 'Create account';

  @override
  String get continueAsGuest => 'Continue as guest';

  @override
  String get profile => 'Profile';

  @override
  String get guest => 'Guest';

  @override
  String get signInForSms => 'Sign in to get SMS alerts';

  @override
  String get noPhoneNumber => 'No phone number';

  @override
  String get statReports => 'Reports';

  @override
  String get statVerified => 'Verified';

  @override
  String get statNeedReview => 'Need review';

  @override
  String get expertQueue => 'Expert review queue';

  @override
  String get nothingWaiting => 'Nothing waiting';

  @override
  String nWaiting(int n) {
    return '$n waiting';
  }

  @override
  String get helpAndTips => 'Help and photo tips';

  @override
  String get contactZsi => 'Contact ZSI';

  @override
  String get aboutWildid => 'About WildID';

  @override
  String get signInOrCreate => 'Sign in or create account';

  @override
  String get signOut => 'Sign out';

  @override
  String get signOutQuestion => 'Sign out?';

  @override
  String get reportsStayOnPhone => 'Your reports stay on this phone.';

  @override
  String get cancel => 'Cancel';

  @override
  String get copy => 'Copy';

  @override
  String get copied => 'Copied';

  @override
  String get language => 'Language';

  @override
  String get languagePhone => 'Phone\'s language';

  @override
  String get draftTranslation =>
      'This translation is still being checked. If in doubt, read the English.';
}
