// ignore_for_file: deprecated_member_use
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

  /// No description provided for @galleryNote.
  ///
  /// In en, this message translates to:
  /// **'This photo is from your gallery. Add where and when you saw the animal.'**
  String get galleryNote;

  /// No description provided for @stillThere.
  ///
  /// In en, this message translates to:
  /// **'I am still there'**
  String get stillThere;

  /// No description provided for @dateUnknown.
  ///
  /// In en, this message translates to:
  /// **'Date not known'**
  String get dateUnknown;

  /// No description provided for @setDate.
  ///
  /// In en, this message translates to:
  /// **'Set date'**
  String get setDate;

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

  /// No description provided for @errorTooManyPhotos.
  ///
  /// In en, this message translates to:
  /// **'Too many photos were sent in a short time. Wait a minute and try again.'**
  String get errorTooManyPhotos;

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
  /// **'Sign in to keep your reports under your own account. You can also continue as a guest.'**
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

  /// No description provided for @signInToKeepReports.
  ///
  /// In en, this message translates to:
  /// **'Sign in to keep your reports'**
  String get signInToKeepReports;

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

  /// No description provided for @historyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your reports'**
  String get historyTitle;

  /// No description provided for @exportCsv.
  ///
  /// In en, this message translates to:
  /// **'Export as CSV'**
  String get exportCsv;

  /// No description provided for @nothingToExport.
  ///
  /// In en, this message translates to:
  /// **'Nothing to export yet.'**
  String get nothingToExport;

  /// No description provided for @exportFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not export. Try again.'**
  String get exportFailed;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All {count}'**
  String filterAll(int count);

  /// No description provided for @filterProtected.
  ///
  /// In en, this message translates to:
  /// **'Protected'**
  String get filterProtected;

  /// No description provided for @filterNeedsReview.
  ///
  /// In en, this message translates to:
  /// **'Needs review'**
  String get filterNeedsReview;

  /// No description provided for @filterVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get filterVerified;

  /// No description provided for @noReportsYet.
  ///
  /// In en, this message translates to:
  /// **'No reports yet'**
  String get noReportsYet;

  /// No description provided for @noReportsYetBody.
  ///
  /// In en, this message translates to:
  /// **'Take a photo on the Identify tab. Every check is saved here.'**
  String get noReportsYetBody;

  /// No description provided for @nothingHere.
  ///
  /// In en, this message translates to:
  /// **'Nothing here'**
  String get nothingHere;

  /// No description provided for @noFilterMatch.
  ///
  /// In en, this message translates to:
  /// **'No reports match this filter.'**
  String get noFilterMatch;

  /// No description provided for @deleteReportQuestion.
  ///
  /// In en, this message translates to:
  /// **'Delete this report?'**
  String get deleteReportQuestion;

  /// No description provided for @deleteReportBody.
  ///
  /// In en, this message translates to:
  /// **'The photo and details are removed from this phone. This cannot be undone.'**
  String get deleteReportBody;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @reportDeleted.
  ///
  /// In en, this message translates to:
  /// **'Report deleted'**
  String get reportDeleted;

  /// No description provided for @noLocationSaved.
  ///
  /// In en, this message translates to:
  /// **'No location saved'**
  String get noLocationSaved;

  /// No description provided for @depthMetres.
  ///
  /// In en, this message translates to:
  /// **'{depth} m deep'**
  String depthMetres(String depth);

  /// No description provided for @verifiedByExpert.
  ///
  /// In en, this message translates to:
  /// **'Verified by an expert'**
  String get verifiedByExpert;

  /// No description provided for @verifiedByExpertNotes.
  ///
  /// In en, this message translates to:
  /// **'Verified by an expert: {notes}'**
  String verifiedByExpertNotes(String notes);

  /// No description provided for @rejectedByExpert.
  ///
  /// In en, this message translates to:
  /// **'Rejected by an expert'**
  String get rejectedByExpert;

  /// No description provided for @waitingForReview.
  ///
  /// In en, this message translates to:
  /// **'Waiting for expert review'**
  String get waitingForReview;

  /// No description provided for @notReviewedYet.
  ///
  /// In en, this message translates to:
  /// **'Not reviewed yet'**
  String get notReviewedYet;

  /// No description provided for @editDetails.
  ///
  /// In en, this message translates to:
  /// **'Edit details'**
  String get editDetails;

  /// No description provided for @aboutSpeciesButton.
  ///
  /// In en, this message translates to:
  /// **'About this species'**
  String get aboutSpeciesButton;

  /// No description provided for @deleteReport.
  ///
  /// In en, this message translates to:
  /// **'Delete report'**
  String get deleteReport;

  /// No description provided for @registerIntro.
  ///
  /// In en, this message translates to:
  /// **'Your phone number lets WildID text you when an expert checks your report.'**
  String get registerIntro;

  /// No description provided for @accountCreated.
  ///
  /// In en, this message translates to:
  /// **'Account created. Welcome to WildID.'**
  String get accountCreated;

  /// No description provided for @mobileNumber.
  ///
  /// In en, this message translates to:
  /// **'Mobile number'**
  String get mobileNumber;

  /// No description provided for @enterMobile.
  ///
  /// In en, this message translates to:
  /// **'Enter your mobile number'**
  String get enterMobile;

  /// No description provided for @enterIndianMobile.
  ///
  /// In en, this message translates to:
  /// **'Enter a 10-digit Indian mobile number'**
  String get enterIndianMobile;

  /// No description provided for @passwordHelper.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters'**
  String get passwordHelper;

  /// No description provided for @choosePassword.
  ///
  /// In en, this message translates to:
  /// **'Choose a password'**
  String get choosePassword;

  /// No description provided for @passwordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Use at least 8 characters'**
  String get passwordTooShort;

  /// No description provided for @repeatPassword.
  ///
  /// In en, this message translates to:
  /// **'Repeat password'**
  String get repeatPassword;

  /// No description provided for @passwordsDontMatch.
  ///
  /// In en, this message translates to:
  /// **'The passwords do not match'**
  String get passwordsDontMatch;

  /// No description provided for @creatingAccount.
  ///
  /// In en, this message translates to:
  /// **'Creating account…'**
  String get creatingAccount;

  /// No description provided for @haveAccount.
  ///
  /// In en, this message translates to:
  /// **'I already have an account'**
  String get haveAccount;

  /// No description provided for @smsSignInTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in by SMS'**
  String get smsSignInTitle;

  /// No description provided for @smsSignInIntro.
  ///
  /// In en, this message translates to:
  /// **'Use the mobile number on your WildID account. We text you a one-time code.'**
  String get smsSignInIntro;

  /// No description provided for @codeSent.
  ///
  /// In en, this message translates to:
  /// **'We sent a 6-digit code by SMS. It works for 5 minutes.'**
  String get codeSent;

  /// No description provided for @testServerCode.
  ///
  /// In en, this message translates to:
  /// **'Test server code: {code}'**
  String testServerCode(String code);

  /// No description provided for @codeNotSent.
  ///
  /// In en, this message translates to:
  /// **'Could not send the code. Try again.'**
  String get codeNotSent;

  /// No description provided for @enterSixDigitCode.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code from the SMS.'**
  String get enterSixDigitCode;

  /// No description provided for @wrongCode.
  ///
  /// In en, this message translates to:
  /// **'That code is not right. Check the SMS and try again.'**
  String get wrongCode;

  /// No description provided for @sixDigitCode.
  ///
  /// In en, this message translates to:
  /// **'6-digit code'**
  String get sixDigitCode;

  /// No description provided for @pleaseWait.
  ///
  /// In en, this message translates to:
  /// **'Please wait…'**
  String get pleaseWait;

  /// No description provided for @sendCode.
  ///
  /// In en, this message translates to:
  /// **'Send code'**
  String get sendCode;

  /// No description provided for @differentNumber.
  ///
  /// In en, this message translates to:
  /// **'Use a different number'**
  String get differentNumber;

  /// No description provided for @authEmailTaken.
  ///
  /// In en, this message translates to:
  /// **'An account with this email already exists. Sign in instead.'**
  String get authEmailTaken;

  /// No description provided for @authLockedOut.
  ///
  /// In en, this message translates to:
  /// **'Too many wrong tries. Wait 15 minutes, then try again.'**
  String get authLockedOut;

  /// No description provided for @authPhoneNotRegistered.
  ///
  /// In en, this message translates to:
  /// **'No account on this phone uses that number. Create an account first.'**
  String get authPhoneNotRegistered;

  /// No description provided for @authRequestNewCode.
  ///
  /// In en, this message translates to:
  /// **'Send a new code first.'**
  String get authRequestNewCode;

  /// No description provided for @authSmsNotSetUp.
  ///
  /// In en, this message translates to:
  /// **'SMS sign-in is not set up in this version of the app.'**
  String get authSmsNotSetUp;

  /// No description provided for @authFailed.
  ///
  /// In en, this message translates to:
  /// **'That did not work. Try again.'**
  String get authFailed;

  /// No description provided for @expertReview.
  ///
  /// In en, this message translates to:
  /// **'Expert review'**
  String get expertReview;

  /// No description provided for @reportRejected.
  ///
  /// In en, this message translates to:
  /// **'Report rejected'**
  String get reportRejected;

  /// No description provided for @verifiedAs.
  ///
  /// In en, this message translates to:
  /// **'Verified as {species}'**
  String verifiedAs(String species);

  /// No description provided for @nothingToReview.
  ///
  /// In en, this message translates to:
  /// **'Nothing to review'**
  String get nothingToReview;

  /// No description provided for @nothingToReviewBody.
  ///
  /// In en, this message translates to:
  /// **'New reports appear here until an expert confirms or corrects them.'**
  String get nothingToReviewBody;

  /// No description provided for @aiPercent.
  ///
  /// In en, this message translates to:
  /// **'AI {percent}%'**
  String aiPercent(int percent);

  /// No description provided for @uncertain.
  ///
  /// In en, this message translates to:
  /// **'Uncertain'**
  String get uncertain;

  /// No description provided for @aiNotRecognised.
  ///
  /// In en, this message translates to:
  /// **'The AI did not recognise this animal.'**
  String get aiNotRecognised;

  /// No description provided for @aiSuggestion.
  ///
  /// In en, this message translates to:
  /// **'AI suggestion: {species} ({percent}%)'**
  String aiSuggestion(String species, int percent);

  /// No description provided for @correctSpecies.
  ///
  /// In en, this message translates to:
  /// **'Correct species'**
  String get correctSpecies;

  /// No description provided for @howSure.
  ///
  /// In en, this message translates to:
  /// **'How sure are you? {percent}%'**
  String howSure(int percent);

  /// No description provided for @featuresChecked.
  ///
  /// In en, this message translates to:
  /// **'Features you checked'**
  String get featuresChecked;

  /// No description provided for @confirmSpecies.
  ///
  /// In en, this message translates to:
  /// **'Confirm species'**
  String get confirmSpecies;

  /// No description provided for @notUsablePhoto.
  ///
  /// In en, this message translates to:
  /// **'Not a usable photo'**
  String get notUsablePhoto;

  /// No description provided for @protectedSpecies.
  ///
  /// In en, this message translates to:
  /// **'Protected species'**
  String get protectedSpecies;

  /// No description provided for @couldNotLoadSpecies.
  ///
  /// In en, this message translates to:
  /// **'Could not load species'**
  String get couldNotLoadSpecies;

  /// No description provided for @restartApp.
  ///
  /// In en, this message translates to:
  /// **'Restart the app. If this keeps happening, reinstall it.'**
  String get restartApp;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by common or scientific name'**
  String get searchHint;

  /// No description provided for @clearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get clearSearch;

  /// No description provided for @scheduleICount.
  ///
  /// In en, this message translates to:
  /// **'Schedule I · {count}'**
  String scheduleICount(int count);

  /// No description provided for @scheduleIICount.
  ///
  /// In en, this message translates to:
  /// **'Schedule II · {count}'**
  String scheduleIICount(int count);

  /// No description provided for @noSpeciesMatch.
  ///
  /// In en, this message translates to:
  /// **'No species match \"{query}\"'**
  String noSpeciesMatch(String query);

  /// No description provided for @tryShorterName.
  ///
  /// In en, this message translates to:
  /// **'Try a shorter name, or the scientific name.'**
  String get tryShorterName;

  /// No description provided for @couldNotOpenIucn.
  ///
  /// In en, this message translates to:
  /// **'Could not open the IUCN Red List page.'**
  String get couldNotOpenIucn;

  /// No description provided for @protectedBadge.
  ///
  /// In en, this message translates to:
  /// **'PROTECTED'**
  String get protectedBadge;

  /// No description provided for @detailSchedI.
  ///
  /// In en, this message translates to:
  /// **'Schedule I. Catching, keeping, selling or harming it is an offence. Release it alive if you can.'**
  String get detailSchedI;

  /// No description provided for @detailSchedII.
  ///
  /// In en, this message translates to:
  /// **'Schedule II. Protected; catching or trading it is controlled by law. Release it alive if you can.'**
  String get detailSchedII;

  /// No description provided for @detailNotListed.
  ///
  /// In en, this message translates to:
  /// **'Not on the protected list. Local fishing rules still apply.'**
  String get detailNotListed;

  /// No description provided for @seeOnIucn.
  ///
  /// In en, this message translates to:
  /// **'See it on the IUCN Red List'**
  String get seeOnIucn;

  /// No description provided for @matchShort.
  ///
  /// In en, this message translates to:
  /// **'{percent}% match'**
  String matchShort(int percent);

  /// No description provided for @helpPhotoTitle.
  ///
  /// In en, this message translates to:
  /// **'Take a good photo'**
  String get helpPhotoTitle;

  /// No description provided for @helpTipWhole.
  ///
  /// In en, this message translates to:
  /// **'Get the whole animal in the photo, head to tail.'**
  String get helpTipWhole;

  /// No description provided for @helpTipLight.
  ///
  /// In en, this message translates to:
  /// **'Use daylight. Move out of dark shade.'**
  String get helpTipLight;

  /// No description provided for @helpTipAngle.
  ///
  /// In en, this message translates to:
  /// **'Shoot sharks and fish from the side, rays from the top.'**
  String get helpTipAngle;

  /// No description provided for @helpTipOne.
  ///
  /// In en, this message translates to:
  /// **'One animal per photo, filling most of the picture.'**
  String get helpTipOne;

  /// No description provided for @helpTipSafe.
  ///
  /// In en, this message translates to:
  /// **'If it is alive, keep it in the water if you can. Take the photo quickly, then release it.'**
  String get helpTipSafe;

  /// No description provided for @helpResultTitle.
  ///
  /// In en, this message translates to:
  /// **'What the result means'**
  String get helpResultTitle;

  /// No description provided for @helpReportsTitle.
  ///
  /// In en, this message translates to:
  /// **'Your reports'**
  String get helpReportsTitle;

  /// No description provided for @helpReportsBody.
  ///
  /// In en, this message translates to:
  /// **'Every check is saved in History on this phone. Add where and when you found the animal, so ZSI can map protected species. From History you can share all your reports as a CSV file.'**
  String get helpReportsBody;

  /// No description provided for @aboutWhat.
  ///
  /// In en, this message translates to:
  /// **'WildID tells you, from a photo, whether a marine animal is protected under India\'s Wildlife (Protection) Act, 1972.'**
  String get aboutWhat;

  /// No description provided for @aboutWhy.
  ///
  /// In en, this message translates to:
  /// **'Many protected sharks and rays are caught by accident. Knowing in time means the animal can go back alive.'**
  String get aboutWhy;

  /// No description provided for @aboutCaution.
  ///
  /// In en, this message translates to:
  /// **'WildID can be wrong. If the result is unsure, or the animal looks protected, release it.'**
  String get aboutCaution;

  /// No description provided for @aboutMadeBy.
  ///
  /// In en, this message translates to:
  /// **'Made by'**
  String get aboutMadeBy;

  /// No description provided for @aboutZsi.
  ///
  /// In en, this message translates to:
  /// **'Zoological Survey of India'**
  String get aboutZsi;

  /// No description provided for @aboutMinistry.
  ///
  /// In en, this message translates to:
  /// **'Ministry of Environment, Forest and Climate Change'**
  String get aboutMinistry;

  /// No description provided for @aboutGovt.
  ///
  /// In en, this message translates to:
  /// **'Government of India'**
  String get aboutGovt;

  /// No description provided for @aboutVisitZsi.
  ///
  /// In en, this message translates to:
  /// **'Visit the ZSI website'**
  String get aboutVisitZsi;

  /// No description provided for @photoCredits.
  ///
  /// In en, this message translates to:
  /// **'Photo credits'**
  String get photoCredits;

  /// No description provided for @photoCreditsIntro.
  ///
  /// In en, this message translates to:
  /// **'These species photos are used under open licences. They were made smaller for the app.'**
  String get photoCreditsIntro;

  /// No description provided for @photoOriginal.
  ///
  /// In en, this message translates to:
  /// **'Original photo'**
  String get photoOriginal;

  /// No description provided for @aboutLinkFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the website.'**
  String get aboutLinkFailed;

  /// No description provided for @helpTitle.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get helpTitle;

  /// No description provided for @savedForLater.
  ///
  /// In en, this message translates to:
  /// **'Photo saved to History. You can identify it later when you have a signal.'**
  String get savedForLater;

  /// No description provided for @identifyAgain.
  ///
  /// In en, this message translates to:
  /// **'Identify again'**
  String get identifyAgain;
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
