// ignore_for_file: deprecated_member_use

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
  String get galleryNote =>
      'This photo is from your gallery. Add where and when you saw the animal.';

  @override
  String get stillThere => 'I am still there';

  @override
  String get dateUnknown => 'Date not known';

  @override
  String get setDate => 'Set date';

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
  String get errorTooManyPhotos =>
      'Too many photos were sent in a short time. Wait a minute and try again.';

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
      'Sign in to keep your reports under your own account. You can also continue as a guest.';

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
  String get signInToKeepReports => 'Sign in to keep your reports';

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

  @override
  String get historyTitle => 'Your reports';

  @override
  String get exportCsv => 'Export as CSV';

  @override
  String get nothingToExport => 'Nothing to export yet.';

  @override
  String get exportFailed => 'Could not export. Try again.';

  @override
  String filterAll(int count) {
    return 'All $count';
  }

  @override
  String get filterProtected => 'Protected';

  @override
  String get filterNeedsReview => 'Needs review';

  @override
  String get filterVerified => 'Verified';

  @override
  String get noReportsYet => 'No reports yet';

  @override
  String get noReportsYetBody =>
      'Take a photo on the Identify tab. Every check is saved here.';

  @override
  String get nothingHere => 'Nothing here';

  @override
  String get noFilterMatch => 'No reports match this filter.';

  @override
  String get deleteReportQuestion => 'Delete this report?';

  @override
  String get deleteReportBody =>
      'The photo and details are removed from this phone. This cannot be undone.';

  @override
  String get delete => 'Delete';

  @override
  String get reportDeleted => 'Report deleted';

  @override
  String get noLocationSaved => 'No location saved';

  @override
  String depthMetres(String depth) {
    return '$depth m deep';
  }

  @override
  String get verifiedByExpert => 'Verified by an expert';

  @override
  String verifiedByExpertNotes(String notes) {
    return 'Verified by an expert: $notes';
  }

  @override
  String get rejectedByExpert => 'Rejected by an expert';

  @override
  String get waitingForReview => 'Waiting for expert review';

  @override
  String get notReviewedYet => 'Not reviewed yet';

  @override
  String get editDetails => 'Edit details';

  @override
  String get aboutSpeciesButton => 'About this species';

  @override
  String get deleteReport => 'Delete report';

  @override
  String get registerIntro =>
      'Your phone number lets WildID text you when an expert checks your report.';

  @override
  String get accountCreated => 'Account created. Welcome to WildID.';

  @override
  String get mobileNumber => 'Mobile number';

  @override
  String get enterMobile => 'Enter your mobile number';

  @override
  String get enterIndianMobile => 'Enter a 10-digit Indian mobile number';

  @override
  String get passwordHelper => 'At least 8 characters';

  @override
  String get choosePassword => 'Choose a password';

  @override
  String get passwordTooShort => 'Use at least 8 characters';

  @override
  String get repeatPassword => 'Repeat password';

  @override
  String get passwordsDontMatch => 'The passwords do not match';

  @override
  String get creatingAccount => 'Creating account…';

  @override
  String get haveAccount => 'I already have an account';

  @override
  String get smsSignInTitle => 'Sign in by SMS';

  @override
  String get smsSignInIntro =>
      'Use the mobile number on your WildID account. We text you a one-time code.';

  @override
  String get codeSent =>
      'We sent a 6-digit code by SMS. It works for 5 minutes.';

  @override
  String testServerCode(String code) {
    return 'Test server code: $code';
  }

  @override
  String get codeNotSent => 'Could not send the code. Try again.';

  @override
  String get enterSixDigitCode => 'Enter the 6-digit code from the SMS.';

  @override
  String get wrongCode =>
      'That code is not right. Check the SMS and try again.';

  @override
  String get sixDigitCode => '6-digit code';

  @override
  String get pleaseWait => 'Please wait…';

  @override
  String get sendCode => 'Send code';

  @override
  String get differentNumber => 'Use a different number';

  @override
  String get authEmailTaken =>
      'An account with this email already exists. Sign in instead.';

  @override
  String get authLockedOut =>
      'Too many wrong tries. Wait 15 minutes, then try again.';

  @override
  String get authPhoneNotRegistered =>
      'No account on this phone uses that number. Create an account first.';

  @override
  String get authRequestNewCode => 'Send a new code first.';

  @override
  String get authSmsNotSetUp =>
      'SMS sign-in is not set up in this version of the app.';

  @override
  String get authFailed => 'That did not work. Try again.';

  @override
  String get expertReview => 'Expert review';

  @override
  String get reportRejected => 'Report rejected';

  @override
  String verifiedAs(String species) {
    return 'Verified as $species';
  }

  @override
  String get nothingToReview => 'Nothing to review';

  @override
  String get nothingToReviewBody =>
      'New reports appear here until an expert confirms or corrects them.';

  @override
  String aiPercent(int percent) {
    return 'AI $percent%';
  }

  @override
  String get uncertain => 'Uncertain';

  @override
  String get aiNotRecognised => 'The AI did not recognise this animal.';

  @override
  String aiSuggestion(String species, int percent) {
    return 'AI suggestion: $species ($percent%)';
  }

  @override
  String get correctSpecies => 'Correct species';

  @override
  String howSure(int percent) {
    return 'How sure are you? $percent%';
  }

  @override
  String get featuresChecked => 'Features you checked';

  @override
  String get confirmSpecies => 'Confirm species';

  @override
  String get notUsablePhoto => 'Not a usable photo';

  @override
  String get protectedSpecies => 'Protected species';

  @override
  String get couldNotLoadSpecies => 'Could not load species';

  @override
  String get restartApp =>
      'Restart the app. If this keeps happening, reinstall it.';

  @override
  String get searchHint => 'Search by common or scientific name';

  @override
  String get clearSearch => 'Clear search';

  @override
  String scheduleICount(int count) {
    return 'Schedule I · $count';
  }

  @override
  String scheduleIICount(int count) {
    return 'Schedule II · $count';
  }

  @override
  String noSpeciesMatch(String query) {
    return 'No species match \"$query\"';
  }

  @override
  String get tryShorterName => 'Try a shorter name, or the scientific name.';

  @override
  String get couldNotOpenIucn => 'Could not open the IUCN Red List page.';

  @override
  String get protectedBadge => 'PROTECTED';

  @override
  String get detailSchedI =>
      'Schedule I. Catching, keeping, selling or harming it is an offence. Release it alive if you can.';

  @override
  String get detailSchedII =>
      'Schedule II. Protected; catching or trading it is controlled by law. Release it alive if you can.';

  @override
  String get detailNotListed =>
      'Not on the protected list. Local fishing rules still apply.';

  @override
  String get seeOnIucn => 'See it on the IUCN Red List';

  @override
  String matchShort(int percent) {
    return '$percent% match';
  }

  @override
  String get helpPhotoTitle => 'Take a good photo';

  @override
  String get helpTipWhole => 'Get the whole animal in the photo, head to tail.';

  @override
  String get helpTipLight => 'Use daylight. Move out of dark shade.';

  @override
  String get helpTipAngle =>
      'Shoot sharks and fish from the side, rays from the top.';

  @override
  String get helpTipOne => 'One animal per photo, filling most of the picture.';

  @override
  String get helpTipSafe =>
      'If it is alive, keep it in the water if you can. Take the photo quickly, then release it.';

  @override
  String get helpResultTitle => 'What the result means';

  @override
  String get helpReportsTitle => 'Your reports';

  @override
  String get helpReportsBody =>
      'Every check is saved in History on this phone. Add where and when you found the animal, so ZSI can map protected species. From History you can share all your reports as a CSV file.';

  @override
  String get aboutWhat =>
      'WildID tells you, from a photo, whether a marine animal is protected under India\'s Wildlife (Protection) Act, 1972.';

  @override
  String get aboutWhy =>
      'Many protected sharks and rays are caught by accident. Knowing in time means the animal can go back alive.';

  @override
  String get aboutCaution =>
      'WildID can be wrong. If the result is unsure, or the animal looks protected, release it.';

  @override
  String get aboutMadeBy => 'Made by';

  @override
  String get aboutZsi => 'Zoological Survey of India';

  @override
  String get aboutMinistry =>
      'Ministry of Environment, Forest and Climate Change';

  @override
  String get aboutGovt => 'Government of India';

  @override
  String get aboutVisitZsi => 'Visit the ZSI website';

  @override
  String get photoCredits => 'Photo credits';

  @override
  String get photoCreditsIntro =>
      'These species photos are used under open licences. They were made smaller for the app.';

  @override
  String get photoOriginal => 'Original photo';

  @override
  String get aboutLinkFailed => 'Could not open the website.';

  @override
  String get helpTitle => 'Help';

  @override
  String iucnRedList(String status) {
    return 'IUCN Red List: $status';
  }

  @override
  String iucnCheckedOn(String date) {
    return 'IUCN status checked $date';
  }
}
