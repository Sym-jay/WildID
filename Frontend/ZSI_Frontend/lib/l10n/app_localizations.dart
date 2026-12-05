import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_ml.dart';
import 'app_localizations_ta.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('hi'),
    Locale('ml'),
    Locale('ta'),
  ];

  /// No description provided for @navIdentify.
  ///
  /// In en, this message translates to:
  /// **'Identify'**
  String get navIdentify;

  /// No description provided for @navSpecies.
  ///
  /// In en, this message translates to:
  /// **'Species'**
  String get navSpecies;

  /// No description provided for @navHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get navHistory;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @homeHeadline.
  ///
  /// In en, this message translates to:
  /// **'IS IT\nPROTECTED?'**
  String get homeHeadline;

  /// No description provided for @homeIntro.
  ///
  /// In en, this message translates to:
  /// **'Photograph the animal. You get its protection status in seconds.'**
  String get homeIntro;

  /// No description provided for @takePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take photo'**
  String get takePhoto;

  /// No description provided for @chooseFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get chooseFromGallery;

  /// No description provided for @zsiLogo.
  ///
  /// In en, this message translates to:
  /// **'ZSI logo'**
  String get zsiLogo;

  /// No description provided for @zsiName.
  ///
  /// In en, this message translates to:
  /// **'ZOOLOGICAL SURVEY OF INDIA'**
  String get zsiName;

  /// No description provided for @splashTagline.
  ///
  /// In en, this message translates to:
  /// **'Protected marine species of India'**
  String get splashTagline;

  /// No description provided for @demoMode.
  ///
  /// In en, this message translates to:
  /// **'Demo mode'**
  String get demoMode;

  /// No description provided for @recentReports.
  ///
  /// In en, this message translates to:
  /// **'Your recent reports'**
  String get recentReports;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// No description provided for @noReportsTitle.
  ///
  /// In en, this message translates to:
  /// **'No reports yet'**
  String get noReportsTitle;

  /// No description provided for @noReportsBody.
  ///
  /// In en, this message translates to:
  /// **'Your identified animals appear here, with their protection status.'**
  String get noReportsBody;

  /// No description provided for @locationSaved.
  ///
  /// In en, this message translates to:
  /// **'Location saved'**
  String get locationSaved;

  /// No description provided for @verified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get verified;

  /// No description provided for @notRecognised.
  ///
  /// In en, this message translates to:
  /// **'Not recognised'**
  String get notRecognised;

  /// No description provided for @cameraDenied.
  ///
  /// In en, this message translates to:
  /// **'WildID needs access to your camera. Allow it in your phone settings.'**
  String get cameraDenied;

  /// No description provided for @photosDenied.
  ///
  /// In en, this message translates to:
  /// **'WildID needs access to your photos. Allow it in your phone settings.'**
  String get photosDenied;

  /// No description provided for @cameraFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the camera. Try again.'**
  String get cameraFailed;

  /// No description provided for @photosFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the photos. Try again.'**
  String get photosFailed;

  /// No description provided for @checkingPhoto.
  ///
  /// In en, this message translates to:
  /// **'Checking photo'**
  String get checkingPhoto;

  /// No description provided for @checkingAgainst.
  ///
  /// In en, this message translates to:
  /// **'Checking against India\'s protected species…'**
  String get checkingAgainst;

  /// No description provided for @usuallySeconds.
  ///
  /// In en, this message translates to:
  /// **'This usually takes a few seconds.'**
  String get usuallySeconds;

  /// No description provided for @yourPhoto.
  ///
  /// In en, this message translates to:
  /// **'Your photo'**
  String get yourPhoto;

  /// No description provided for @couldNotCheck.
  ///
  /// In en, this message translates to:
  /// **'Could not check photo'**
  String get couldNotCheck;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @offlineNote.
  ///
  /// In en, this message translates to:
  /// **'No connection: identified on this phone.'**
  String get offlineNote;

  /// No description provided for @demoNote.
  ///
  /// In en, this message translates to:
  /// **'Demo result: this build does not contact the server.'**
  String get demoNote;

  /// No description provided for @editReportDetails.
  ///
  /// In en, this message translates to:
  /// **'Edit report details'**
  String get editReportDetails;

  /// No description provided for @addDetailsForZsi.
  ///
  /// In en, this message translates to:
  /// **'Add details for ZSI'**
  String get addDetailsForZsi;

  /// No description provided for @retakePhoto.
  ///
  /// In en, this message translates to:
  /// **'Retake photo'**
  String get retakePhoto;

  /// No description provided for @detailsSaved.
  ///
  /// In en, this message translates to:
  /// **'Details saved to this report'**
  String get detailsSaved;

  /// Legal advice on the result screen. Translations must be checked by a native speaker.
  ///
  /// In en, this message translates to:
  /// **'SCHEDULE I'**
  String get schedIEyebrow;

  /// Legal advice on the result screen. Translations must be checked by a native speaker.
  ///
  /// In en, this message translates to:
  /// **'PROTECTED.\nDO NOT KEEP.'**
  String get schedIHeadline;

  /// Legal advice on the result screen. Translations must be checked by a native speaker.
  ///
  /// In en, this message translates to:
  /// **'Release it alive if you can. Catching, keeping or selling this species is an offence.'**
  String get schedIBody;

  /// Legal advice on the result screen. Translations must be checked by a native speaker.
  ///
  /// In en, this message translates to:
  /// **'SCHEDULE II'**
  String get schedIIEyebrow;

  /// Legal advice on the result screen. Translations must be checked by a native speaker.
  ///
  /// In en, this message translates to:
  /// **'PROTECTED.\nRELEASE IT.'**
  String get schedIIHeadline;

  /// Legal advice on the result screen. Translations must be checked by a native speaker.
  ///
  /// In en, this message translates to:
  /// **'Catching or trading this species is controlled by law. Release it alive if you can.'**
  String get schedIIBody;

  /// Legal advice on the result screen. Translations must be checked by a native speaker.
  ///
  /// In en, this message translates to:
  /// **'UNSURE'**
  String get unsureEyebrow;

  /// Legal advice on the result screen. Translations must be checked by a native speaker.
  ///
  /// In en, this message translates to:
  /// **'CAN\'T TELL.\nRETAKE.'**
  String get unsureHeadline;

  /// Legal advice on the result screen. Translations must be checked by a native speaker.
  ///
  /// In en, this message translates to:
  /// **'The match is not strong enough. Photograph the whole animal in daylight, from the side or top.'**
  String get unsureBody;

  /// Legal advice on the result screen. Translations must be checked by a native speaker.
  ///
  /// In en, this message translates to:
  /// **'NOT LISTED'**
  String get notListedEyebrow;

  /// Legal advice on the result screen. Translations must be checked by a native speaker.
  ///
  /// In en, this message translates to:
  /// **'NOT ON THE\nPROTECTED LIST.'**
  String get notListedHeadline;

  /// Legal advice on the result screen. Translations must be checked by a native speaker.
  ///
  /// In en, this message translates to:
  /// **'This species is not in WildID\'s protected list. Local fishing rules still apply.'**
  String get notListedBody;

  /// Legal advice on the result screen. Translations must be checked by a native speaker.
  ///
  /// In en, this message translates to:
  /// **'Listed under India\'s Wildlife (Protection) Act, 1972.'**
  String get listedUnderAct;

  /// No description provided for @noSpeciesMatched.
  ///
  /// In en, this message translates to:
  /// **'No species matched'**
  String get noSpeciesMatched;

  /// No description provided for @highConfidence.
  ///
  /// In en, this message translates to:
  /// **'High confidence match'**
  String get highConfidence;

  /// No description provided for @likelyMatch.
  ///
  /// In en, this message translates to:
  /// **'Likely match, check the details'**
  String get likelyMatch;

  /// No description provided for @bestGuess.
  ///
  /// In en, this message translates to:
  /// **'Best guess only'**
  String get bestGuess;

  /// No description provided for @percentMatch.
  ///
  /// In en, this message translates to:
  /// **'{percent} percent match'**
  String percentMatch(int percent);

  /// No description provided for @opensSpeciesDetails.
  ///
  /// In en, this message translates to:
  /// **'Opens species details'**
  String get opensSpeciesDetails;

  /// No description provided for @aboutThisSpecies.
  ///
  /// In en, this message translates to:
  /// **'About this species ›'**
  String get aboutThisSpecies;

  /// No description provided for @alsoPossible.
  ///
  /// In en, this message translates to:
  /// **'ALSO POSSIBLE'**
  String get alsoPossible;

  /// No description provided for @sameAdvice.
  ///
  /// In en, this message translates to:
  /// **'These are also protected, so the advice stays the same.'**
  String get sameAdvice;

  /// No description provided for @savedForReview.
  ///
  /// In en, this message translates to:
  /// **'Saved to your reports and marked for expert review'**
  String get savedForReview;

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'Saved to your reports'**
  String get saved;

  /// No description provided for @findingLocation.
  ///
  /// In en, this message translates to:
  /// **'Finding location…'**
  String get findingLocation;

  /// No description provided for @noLocation.
  ///
  /// In en, this message translates to:
  /// **'No location (turn on GPS to add it)'**
  String get noLocation;

  /// No description provided for @errorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong while checking the photo. Try again.'**
  String get errorGeneric;

  /// No description provided for @errorNoConnection.
  ///
  /// In en, this message translates to:
  /// **'Could not reach the server. Check your signal and try again.'**
  String get errorNoConnection;

  /// No description provided for @errorNotAuthorised.
  ///
  /// In en, this message translates to:
  /// **'This app version is not authorised to use the server.'**
  String get errorNotAuthorised;

  /// No description provided for @errorPhotoTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The photo is too large. Try again with a smaller one.'**
  String get errorPhotoTooLarge;

  /// No description provided for @errorPhotoUnreadable.
  ///
  /// In en, this message translates to:
  /// **'The photo could not be read. Use a JPG or PNG.'**
  String get errorPhotoUnreadable;

  /// No description provided for @errorServer.
  ///
  /// In en, this message translates to:
  /// **'The server had a problem. Try again later.'**
  String get errorServer;

  /// No description provided for @errorNotSetUp.
  ///
  /// In en, this message translates to:
  /// **'Identification is not set up in this build.'**
  String get errorNotSetUp;

  /// No description provided for @reportDetails.
  ///
  /// In en, this message translates to:
  /// **'Report details'**
  String get reportDetails;

  /// No description provided for @reportDetailsIntro.
  ///
  /// In en, this message translates to:
  /// **'These details help ZSI researchers map where protected species are found. Everything is optional.'**
  String get reportDetailsIntro;

  /// No description provided for @whereFound.
  ///
  /// In en, this message translates to:
  /// **'Where was it found?'**
  String get whereFound;

  /// No description provided for @wasAlive.
  ///
  /// In en, this message translates to:
  /// **'Was the animal alive?'**
  String get wasAlive;

  /// No description provided for @whenSeen.
  ///
  /// In en, this message translates to:
  /// **'When did you see it?'**
  String get whenSeen;

  /// No description provided for @depthLabel.
  ///
  /// In en, this message translates to:
  /// **'Water depth in metres (if known)'**
  String get depthLabel;

  /// No description provided for @depthInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a depth in metres, like 12'**
  String get depthInvalid;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notes;

  /// No description provided for @notesHint.
  ///
  /// In en, this message translates to:
  /// **'Size, number of animals, gear used, anything unusual'**
  String get notesHint;

  /// No description provided for @saving.
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get saving;

  /// No description provided for @saveDetails.
  ///
  /// In en, this message translates to:
  /// **'Save details'**
  String get saveDetails;

  /// No description provided for @placeAtSea.
  ///
  /// In en, this message translates to:
  /// **'At sea'**
  String get placeAtSea;

  /// No description provided for @placeBeach.
  ///
  /// In en, this message translates to:
  /// **'Beach or coast'**
  String get placeBeach;

  /// No description provided for @placeEstuary.
  ///
  /// In en, this message translates to:
  /// **'Estuary or backwater'**
  String get placeEstuary;

  /// No description provided for @placeLandingCentre.
  ///
  /// In en, this message translates to:
  /// **'Fish landing centre'**
  String get placeLandingCentre;

  /// No description provided for @placeMarket.
  ///
  /// In en, this message translates to:
  /// **'Fish market'**
  String get placeMarket;

  /// No description provided for @placeRiver.
  ///
  /// In en, this message translates to:
  /// **'River or lake'**
  String get placeRiver;

  /// No description provided for @placeOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get placeOther;

  /// No description provided for @conditionAlive.
  ///
  /// In en, this message translates to:
  /// **'Alive'**
  String get conditionAlive;

  /// No description provided for @conditionDead.
  ///
  /// In en, this message translates to:
  /// **'Dead'**
  String get conditionDead;

  /// No description provided for @conditionNotSure.
  ///
  /// In en, this message translates to:
  /// **'Not sure'**
  String get conditionNotSure;

  /// No description provided for @tagSchedI.
  ///
  /// In en, this message translates to:
  /// **'SCH. I'**
  String get tagSchedI;

  /// No description provided for @tagSchedII.
  ///
  /// In en, this message translates to:
  /// **'SCH. II'**
  String get tagSchedII;

  /// No description provided for @tagUnsure.
  ///
  /// In en, this message translates to:
  /// **'UNSURE'**
  String get tagUnsure;

  /// No description provided for @tagNotListed.
  ///
  /// In en, this message translates to:
  /// **'NOT LISTED'**
  String get tagNotListed;

  /// No description provided for @statusSchedI.
  ///
  /// In en, this message translates to:
  /// **'Schedule I, protected'**
  String get statusSchedI;

  /// No description provided for @statusSchedII.
  ///
  /// In en, this message translates to:
  /// **'Schedule II, protected'**
  String get statusSchedII;

  /// No description provided for @statusUnsure.
  ///
  /// In en, this message translates to:
  /// **'Unsure'**
  String get statusUnsure;

  /// No description provided for @statusNotListed.
  ///
  /// In en, this message translates to:
  /// **'Not listed'**
  String get statusNotListed;

  /// No description provided for @keyRelease.
  ///
  /// In en, this message translates to:
  /// **'Release'**
  String get keyRelease;

  /// No description provided for @keyProtected.
  ///
  /// In en, this message translates to:
  /// **'Protected'**
  String get keyProtected;

  /// No description provided for @keyRetake.
  ///
  /// In en, this message translates to:
  /// **'Retake'**
  String get keyRetake;

  /// No description provided for @keyLocalRules.
  ///
  /// In en, this message translates to:
  /// **'Local rules'**
  String get keyLocalRules;

  /// No description provided for @justNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get justNow;

  /// No description provided for @minutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{n} min ago'**
  String minutesAgo(int n);

  /// No description provided for @hoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{n} h ago'**
  String hoursAgo(int n);

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @signInIntro.
  ///
  /// In en, this message translates to:
  /// **'Sign in to keep your reports and get SMS alerts. You can also continue as a guest.'**
  String get signInIntro;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @enterEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get enterEmail;

  /// No description provided for @enterValidEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email, like name@example.com'**
  String get enterValidEmail;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @showPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get showPassword;

  /// No description provided for @hidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get hidePassword;

  /// No description provided for @enterPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get enterPassword;

  /// No description provided for @wrongEmailPassword.
  ///
  /// In en, this message translates to:
  /// **'That email and password do not match.'**
  String get wrongEmailPassword;

  /// No description provided for @signingIn.
  ///
  /// In en, this message translates to:
  /// **'Signing in…'**
  String get signingIn;

  /// No description provided for @signInWithSms.
  ///
  /// In en, this message translates to:
  /// **'Sign in with a code by SMS'**
  String get signInWithSms;

  /// No description provided for @newToWildid.
  ///
  /// In en, this message translates to:
  /// **'New to WildID?'**
  String get newToWildid;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccount;

  /// No description provided for @continueAsGuest.
  ///
  /// In en, this message translates to:
  /// **'Continue as guest'**
  String get continueAsGuest;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @guest.
  ///
  /// In en, this message translates to:
  /// **'Guest'**
  String get guest;

  /// No description provided for @signInForSms.
  ///
  /// In en, this message translates to:
  /// **'Sign in to get SMS alerts'**
  String get signInForSms;

  /// No description provided for @noPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'No phone number'**
  String get noPhoneNumber;

  /// No description provided for @statReports.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get statReports;

  /// No description provided for @statVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get statVerified;

  /// No description provided for @statNeedReview.
  ///
  /// In en, this message translates to:
  /// **'Need review'**
  String get statNeedReview;

  /// No description provided for @expertQueue.
  ///
  /// In en, this message translates to:
  /// **'Expert review queue'**
  String get expertQueue;

  /// No description provided for @nothingWaiting.
  ///
  /// In en, this message translates to:
  /// **'Nothing waiting'**
  String get nothingWaiting;

  /// No description provided for @nWaiting.
  ///
  /// In en, this message translates to:
  /// **'{n} waiting'**
  String nWaiting(int n);

  /// No description provided for @helpAndTips.
  ///
  /// In en, this message translates to:
  /// **'Help and photo tips'**
  String get helpAndTips;

  /// No description provided for @contactZsi.
  ///
  /// In en, this message translates to:
  /// **'Contact ZSI'**
  String get contactZsi;

  /// No description provided for @aboutWildid.
  ///
  /// In en, this message translates to:
  /// **'About WildID'**
  String get aboutWildid;

  /// No description provided for @signInOrCreate.
  ///
  /// In en, this message translates to:
  /// **'Sign in or create account'**
  String get signInOrCreate;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @signOutQuestion.
  ///
  /// In en, this message translates to:
  /// **'Sign out?'**
  String get signOutQuestion;

  /// No description provided for @reportsStayOnPhone.
  ///
  /// In en, this message translates to:
  /// **'Your reports stay on this phone.'**
  String get reportsStayOnPhone;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @copied.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get copied;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @languagePhone.
  ///
  /// In en, this message translates to:
  /// **'Phone\'s language'**
  String get languagePhone;

  /// No description provided for @draftTranslation.
  ///
  /// In en, this message translates to:
  /// **'This translation is still being checked. If in doubt, read the English.'**
  String get draftTranslation;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'hi', 'ml', 'ta'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'hi':
      return AppLocalizationsHi();
    case 'ml':
      return AppLocalizationsMl();
    case 'ta':
      return AppLocalizationsTa();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
