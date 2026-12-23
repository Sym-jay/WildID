// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get navIdentify => 'पहचानें';

  @override
  String get navSpecies => 'प्रजातियाँ';

  @override
  String get navHistory => 'इतिहास';

  @override
  String get navProfile => 'प्रोफ़ाइल';

  @override
  String get homeHeadline => 'क्या यह\nसंरक्षित है?';

  @override
  String get homeIntro =>
      'जीव की फ़ोटो लें। कुछ ही सेकंड में उसकी संरक्षण स्थिति पता चलेगी।';

  @override
  String get takePhoto => 'फ़ोटो लें';

  @override
  String get chooseFromGallery => 'गैलरी से चुनें';

  @override
  String get zsiLogo => 'ZSI लोगो';

  @override
  String get zsiName => 'भारतीय प्राणी सर्वेक्षण';

  @override
  String get splashTagline => 'भारत की संरक्षित समुद्री प्रजातियाँ';

  @override
  String get demoMode => 'डेमो मोड';

  @override
  String get recentReports => 'आपकी हाल की रिपोर्टें';

  @override
  String get seeAll => 'सभी देखें';

  @override
  String get noReportsTitle => 'अभी कोई रिपोर्ट नहीं';

  @override
  String get noReportsBody =>
      'आपके पहचाने गए जीव उनकी संरक्षण स्थिति के साथ यहाँ दिखेंगे।';

  @override
  String get locationSaved => 'स्थान सहेजा गया';

  @override
  String get verified => 'सत्यापित';

  @override
  String get notRecognised => 'पहचाना नहीं गया';

  @override
  String get cameraDenied =>
      'WildID को आपके कैमरे की अनुमति चाहिए। फ़ोन की सेटिंग में अनुमति दें।';

  @override
  String get photosDenied =>
      'WildID को आपकी फ़ोटो की अनुमति चाहिए। फ़ोन की सेटिंग में अनुमति दें।';

  @override
  String get cameraFailed => 'कैमरा नहीं खुला। फिर से कोशिश करें।';

  @override
  String get photosFailed => 'फ़ोटो नहीं खुलीं। फिर से कोशिश करें।';

  @override
  String get checkingPhoto => 'फ़ोटो की जाँच';

  @override
  String get checkingAgainst =>
      'भारत की संरक्षित प्रजातियों से मिलान हो रहा है…';

  @override
  String get usuallySeconds => 'इसमें आमतौर पर कुछ सेकंड लगते हैं।';

  @override
  String get yourPhoto => 'आपकी फ़ोटो';

  @override
  String get couldNotCheck => 'फ़ोटो की जाँच नहीं हो सकी';

  @override
  String get tryAgain => 'फिर से कोशिश करें';

  @override
  String get back => 'वापस';

  @override
  String get offlineNote => 'कनेक्शन नहीं: इसी फ़ोन पर पहचाना गया।';

  @override
  String get demoNote => 'डेमो परिणाम: यह संस्करण सर्वर से संपर्क नहीं करता।';

  @override
  String get editReportDetails => 'रिपोर्ट का विवरण बदलें';

  @override
  String get addDetailsForZsi => 'ZSI के लिए विवरण जोड़ें';

  @override
  String get retakePhoto => 'फिर से फ़ोटो लें';

  @override
  String get detailsSaved => 'विवरण इस रिपोर्ट में सहेजा गया';

  @override
  String get schedIEyebrow => 'अनुसूची I';

  @override
  String get schedIHeadline => 'संरक्षित।\nअपने पास न रखें।';

  @override
  String get schedIBody =>
      'हो सके तो इसे ज़िंदा छोड़ दें। इस प्रजाति को पकड़ना, रखना या बेचना अपराध है।';

  @override
  String get schedIIEyebrow => 'अनुसूची II';

  @override
  String get schedIIHeadline => 'संरक्षित।\nइसे छोड़ दें।';

  @override
  String get schedIIBody =>
      'इस प्रजाति को पकड़ना या इसका व्यापार करना कानून द्वारा नियंत्रित है। हो सके तो इसे ज़िंदा छोड़ दें।';

  @override
  String get unsureEyebrow => 'पक्का नहीं';

  @override
  String get unsureHeadline => 'पहचान नहीं हुई।\nफिर से लें।';

  @override
  String get unsureBody =>
      'मिलान पर्याप्त पक्का नहीं है। दिन की रोशनी में, बगल से या ऊपर से, पूरे जीव की फ़ोटो लें।';

  @override
  String get notListedEyebrow => 'सूची में नहीं';

  @override
  String get notListedHeadline => 'संरक्षित सूची\nमें नहीं।';

  @override
  String get notListedBody =>
      'यह प्रजाति WildID की संरक्षित सूची में नहीं है। मछली पकड़ने के स्थानीय नियम फिर भी लागू होते हैं।';

  @override
  String get listedUnderAct =>
      'भारत के वन्यजीव (संरक्षण) अधिनियम, 1972 के तहत सूचीबद्ध।';

  @override
  String get noSpeciesMatched => 'कोई प्रजाति मेल नहीं खाई';

  @override
  String get highConfidence => 'पक्का मिलान';

  @override
  String get likelyMatch => 'संभावित मिलान, विवरण जाँच लें';

  @override
  String get bestGuess => 'केवल अनुमान';

  @override
  String percentMatch(int percent) {
    return '$percent प्रतिशत मिलान';
  }

  @override
  String get opensSpeciesDetails => 'प्रजाति का विवरण खोलता है';

  @override
  String get aboutThisSpecies => 'इस प्रजाति के बारे में ›';

  @override
  String get alsoPossible => 'ये भी हो सकते हैं';

  @override
  String get sameAdvice => 'ये भी संरक्षित हैं, इसलिए सलाह वही रहती है।';

  @override
  String get savedForReview =>
      'आपकी रिपोर्टों में सहेजा गया और विशेषज्ञ जाँच के लिए चिह्नित किया गया';

  @override
  String get saved => 'आपकी रिपोर्टों में सहेजा गया';

  @override
  String get findingLocation => 'स्थान खोजा जा रहा है…';

  @override
  String get noLocation => 'स्थान नहीं (जोड़ने के लिए GPS चालू करें)';

  @override
  String get galleryNote =>
      'यह फ़ोटो गैलरी से है। जीव को कहाँ और कब देखा, यह जोड़ें।';

  @override
  String get stillThere => 'मैं अभी भी वहीं हूँ';

  @override
  String get dateUnknown => 'तारीख पता नहीं';

  @override
  String get setDate => 'तारीख जोड़ें';

  @override
  String get errorGeneric =>
      'फ़ोटो की जाँच में कुछ गड़बड़ हुई। फिर से कोशिश करें।';

  @override
  String get errorNoConnection =>
      'सर्वर से संपर्क नहीं हुआ। सिग्नल जाँचें और फिर से कोशिश करें।';

  @override
  String get errorNotAuthorised =>
      'इस ऐप संस्करण को सर्वर इस्तेमाल करने की अनुमति नहीं है।';

  @override
  String get errorPhotoTooLarge =>
      'फ़ोटो बहुत बड़ी है। छोटी फ़ोटो के साथ फिर से कोशिश करें।';

  @override
  String get errorTooManyPhotos =>
      'कम समय में बहुत ज़्यादा फ़ोटो भेजी गईं। एक मिनट रुककर फिर से कोशिश करें।';

  @override
  String get errorPhotoUnreadable =>
      'फ़ोटो पढ़ी नहीं जा सकी। JPG या PNG इस्तेमाल करें।';

  @override
  String get errorServer => 'सर्वर में समस्या हुई। बाद में फिर से कोशिश करें।';

  @override
  String get errorNotSetUp => 'इस संस्करण में पहचान की सुविधा सेट नहीं है।';

  @override
  String get reportDetails => 'रिपोर्ट का विवरण';

  @override
  String get reportDetailsIntro =>
      'ये विवरण ZSI शोधकर्ताओं को यह दर्ज करने में मदद करते हैं कि संरक्षित प्रजातियाँ कहाँ मिलती हैं। सब कुछ वैकल्पिक है।';

  @override
  String get whereFound => 'यह कहाँ मिला?';

  @override
  String get wasAlive => 'क्या जीव ज़िंदा था?';

  @override
  String get whenSeen => 'आपने इसे कब देखा?';

  @override
  String get depthLabel => 'पानी की गहराई मीटर में (अगर पता हो)';

  @override
  String get depthInvalid => 'गहराई मीटर में लिखें, जैसे 12';

  @override
  String get notes => 'टिप्पणी';

  @override
  String get notesHint => 'आकार, कितने जीव, इस्तेमाल किया जाल, कुछ भी असामान्य';

  @override
  String get saving => 'सहेजा जा रहा है…';

  @override
  String get saveDetails => 'विवरण सहेजें';

  @override
  String get placeAtSea => 'समुद्र में';

  @override
  String get placeBeach => 'समुद्र तट';

  @override
  String get placeEstuary => 'मुहाना या बैकवाटर';

  @override
  String get placeLandingCentre => 'मछली उतराई केंद्र';

  @override
  String get placeMarket => 'मछली बाज़ार';

  @override
  String get placeRiver => 'नदी या झील';

  @override
  String get placeOther => 'अन्य';

  @override
  String get conditionAlive => 'ज़िंदा';

  @override
  String get conditionDead => 'मरा हुआ';

  @override
  String get conditionNotSure => 'पता नहीं';

  @override
  String get tagSchedI => 'अनु. I';

  @override
  String get tagSchedII => 'अनु. II';

  @override
  String get tagUnsure => 'पक्का नहीं';

  @override
  String get tagNotListed => 'सूची में नहीं';

  @override
  String get statusSchedI => 'अनुसूची I, संरक्षित';

  @override
  String get statusSchedII => 'अनुसूची II, संरक्षित';

  @override
  String get statusUnsure => 'पक्का नहीं';

  @override
  String get statusNotListed => 'सूची में नहीं';

  @override
  String get keyRelease => 'छोड़ें';

  @override
  String get keyProtected => 'संरक्षित';

  @override
  String get keyRetake => 'फिर से लें';

  @override
  String get keyLocalRules => 'स्थानीय नियम';

  @override
  String get justNow => 'अभी';

  @override
  String minutesAgo(int n) {
    return '$n मिनट पहले';
  }

  @override
  String hoursAgo(int n) {
    return '$n घंटे पहले';
  }

  @override
  String get yesterday => 'कल';

  @override
  String get signIn => 'साइन इन';

  @override
  String get signInIntro =>
      'अपनी रिपोर्टें अपने खाते में रखने के लिए साइन इन करें। आप मेहमान के रूप में भी आगे बढ़ सकते हैं।';

  @override
  String get email => 'ईमेल';

  @override
  String get enterEmail => 'अपना ईमेल लिखें';

  @override
  String get enterValidEmail => 'सही ईमेल लिखें, जैसे name@example.com';

  @override
  String get password => 'पासवर्ड';

  @override
  String get showPassword => 'पासवर्ड दिखाएँ';

  @override
  String get hidePassword => 'पासवर्ड छिपाएँ';

  @override
  String get enterPassword => 'अपना पासवर्ड लिखें';

  @override
  String get wrongEmailPassword => 'यह ईमेल और पासवर्ड मेल नहीं खाते।';

  @override
  String get signingIn => 'साइन इन हो रहा है…';

  @override
  String get signInWithSms => 'SMS कोड से साइन इन करें';

  @override
  String get newToWildid => 'WildID पर नए हैं?';

  @override
  String get createAccount => 'खाता बनाएँ';

  @override
  String get continueAsGuest => 'मेहमान के रूप में आगे बढ़ें';

  @override
  String get profile => 'प्रोफ़ाइल';

  @override
  String get guest => 'मेहमान';

  @override
  String get signInToKeepReports => 'अपनी रिपोर्टें रखने के लिए साइन इन करें';

  @override
  String get noPhoneNumber => 'फ़ोन नंबर नहीं';

  @override
  String get statReports => 'रिपोर्टें';

  @override
  String get statVerified => 'सत्यापित';

  @override
  String get statNeedReview => 'जाँच बाकी';

  @override
  String get expertQueue => 'विशेषज्ञ जाँच';

  @override
  String get nothingWaiting => 'कुछ बाकी नहीं';

  @override
  String nWaiting(int n) {
    return '$n बाकी';
  }

  @override
  String get helpAndTips => 'मदद और फ़ोटो सुझाव';

  @override
  String get contactZsi => 'ZSI से संपर्क करें';

  @override
  String get aboutWildid => 'WildID के बारे में';

  @override
  String get signInOrCreate => 'साइन इन करें या खाता बनाएँ';

  @override
  String get signOut => 'साइन आउट';

  @override
  String get signOutQuestion => 'साइन आउट करें?';

  @override
  String get reportsStayOnPhone => 'आपकी रिपोर्टें इसी फ़ोन पर रहेंगी।';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get copy => 'कॉपी करें';

  @override
  String get copied => 'कॉपी हो गया';

  @override
  String get language => 'भाषा';

  @override
  String get languagePhone => 'फ़ोन की भाषा';

  @override
  String get draftTranslation =>
      'यह अनुवाद अभी जाँचा जा रहा है। संदेह हो तो अंग्रेज़ी देखें।';

  @override
  String get historyTitle => 'आपकी रिपोर्टें';

  @override
  String get exportCsv => 'CSV के रूप में भेजें';

  @override
  String get nothingToExport => 'भेजने के लिए अभी कुछ नहीं है।';

  @override
  String get exportFailed => 'भेजा नहीं जा सका। फिर से कोशिश करें।';

  @override
  String filterAll(int count) {
    return 'सभी $count';
  }

  @override
  String get filterProtected => 'संरक्षित';

  @override
  String get filterNeedsReview => 'जाँच बाकी';

  @override
  String get filterVerified => 'सत्यापित';

  @override
  String get noReportsYet => 'अभी कोई रिपोर्ट नहीं';

  @override
  String get noReportsYetBody =>
      'पहचानें टैब पर फ़ोटो लें। हर जाँच यहाँ सहेजी जाती है।';

  @override
  String get nothingHere => 'यहाँ कुछ नहीं';

  @override
  String get noFilterMatch => 'इस फ़िल्टर में कोई रिपोर्ट नहीं।';

  @override
  String get deleteReportQuestion => 'यह रिपोर्ट हटाएँ?';

  @override
  String get deleteReportBody =>
      'फ़ोटो और विवरण इस फ़ोन से हट जाएँगे। इसे वापस नहीं लाया जा सकता।';

  @override
  String get delete => 'हटाएँ';

  @override
  String get reportDeleted => 'रिपोर्ट हटा दी गई';

  @override
  String get noLocationSaved => 'स्थान सहेजा नहीं गया';

  @override
  String depthMetres(String depth) {
    return '$depth मी. गहरा';
  }

  @override
  String get verifiedByExpert => 'विशेषज्ञ ने पुष्टि की';

  @override
  String verifiedByExpertNotes(String notes) {
    return 'विशेषज्ञ ने पुष्टि की: $notes';
  }

  @override
  String get rejectedByExpert => 'विशेषज्ञ ने अस्वीकार किया';

  @override
  String get waitingForReview => 'विशेषज्ञ जाँच की प्रतीक्षा में';

  @override
  String get notReviewedYet => 'अभी जाँच नहीं हुई';

  @override
  String get editDetails => 'विवरण बदलें';

  @override
  String get aboutSpeciesButton => 'इस प्रजाति के बारे में';

  @override
  String get deleteReport => 'रिपोर्ट हटाएँ';

  @override
  String get registerIntro =>
      'विशेषज्ञ के आपकी रिपोर्ट जाँचने पर WildID आपको SMS भेज सके, इसके लिए फ़ोन नंबर चाहिए।';

  @override
  String get accountCreated => 'खाता बन गया। WildID में आपका स्वागत है।';

  @override
  String get mobileNumber => 'मोबाइल नंबर';

  @override
  String get enterMobile => 'अपना मोबाइल नंबर लिखें';

  @override
  String get enterIndianMobile => '10 अंकों का भारतीय मोबाइल नंबर लिखें';

  @override
  String get passwordHelper => 'कम से कम 8 अक्षर';

  @override
  String get choosePassword => 'पासवर्ड चुनें';

  @override
  String get passwordTooShort => 'कम से कम 8 अक्षर रखें';

  @override
  String get repeatPassword => 'पासवर्ड दोबारा लिखें';

  @override
  String get passwordsDontMatch => 'दोनों पासवर्ड एक जैसे नहीं हैं';

  @override
  String get creatingAccount => 'खाता बन रहा है…';

  @override
  String get haveAccount => 'मेरा खाता पहले से है';

  @override
  String get smsSignInTitle => 'SMS से साइन इन';

  @override
  String get smsSignInIntro =>
      'अपने WildID खाते वाला मोबाइल नंबर डालें। हम SMS से एक बार का कोड भेजेंगे।';

  @override
  String get codeSent =>
      'हमने SMS से 6 अंकों का कोड भेजा है। यह 5 मिनट तक चलेगा।';

  @override
  String testServerCode(String code) {
    return 'टेस्ट सर्वर कोड: $code';
  }

  @override
  String get codeNotSent => 'कोड नहीं भेजा जा सका। फिर से कोशिश करें।';

  @override
  String get enterSixDigitCode => 'SMS में आया 6 अंकों का कोड लिखें।';

  @override
  String get wrongCode => 'यह कोड सही नहीं है। SMS देखकर फिर से कोशिश करें।';

  @override
  String get sixDigitCode => '6 अंकों का कोड';

  @override
  String get pleaseWait => 'कृपया रुकें…';

  @override
  String get sendCode => 'कोड भेजें';

  @override
  String get differentNumber => 'दूसरा नंबर डालें';

  @override
  String get authEmailTaken =>
      'इस ईमेल से खाता पहले से बना है। उसी से साइन इन करें।';

  @override
  String get authLockedOut =>
      'बहुत बार गलत कोशिश हुई। 15 मिनट बाद फिर से कोशिश करें।';

  @override
  String get authPhoneNotRegistered =>
      'इस फ़ोन के किसी खाते में यह नंबर नहीं है। पहले खाता बनाएँ।';

  @override
  String get authRequestNewCode => 'पहले नया कोड भेजें।';

  @override
  String get authSmsNotSetUp =>
      'ऐप के इस संस्करण में SMS से साइन इन चालू नहीं है।';

  @override
  String get authFailed => 'यह नहीं हो पाया। फिर से कोशिश करें।';

  @override
  String get expertReview => 'विशेषज्ञ जाँच';

  @override
  String get reportRejected => 'रिपोर्ट अस्वीकार की गई';

  @override
  String verifiedAs(String species) {
    return '$species के रूप में पुष्टि हुई';
  }

  @override
  String get nothingToReview => 'जाँचने को कुछ नहीं';

  @override
  String get nothingToReviewBody =>
      'जब तक विशेषज्ञ पुष्टि या सुधार न करे, नई रिपोर्टें यहाँ दिखती हैं।';

  @override
  String aiPercent(int percent) {
    return 'AI $percent%';
  }

  @override
  String get uncertain => 'अनिश्चित';

  @override
  String get aiNotRecognised => 'AI इस जीव को नहीं पहचान पाया।';

  @override
  String aiSuggestion(String species, int percent) {
    return 'AI का सुझाव: $species ($percent%)';
  }

  @override
  String get correctSpecies => 'सही प्रजाति';

  @override
  String howSure(int percent) {
    return 'आप कितने पक्के हैं? $percent%';
  }

  @override
  String get featuresChecked => 'आपने कौन-सी पहचान देखी';

  @override
  String get confirmSpecies => 'प्रजाति की पुष्टि करें';

  @override
  String get notUsablePhoto => 'यह फ़ोटो काम का नहीं';

  @override
  String get protectedSpecies => 'संरक्षित प्रजातियाँ';

  @override
  String get couldNotLoadSpecies => 'प्रजातियाँ लोड नहीं हुईं';

  @override
  String get restartApp =>
      'ऐप दोबारा खोलें। ऐसा होता रहे तो इसे फिर से इंस्टॉल करें।';

  @override
  String get searchHint => 'आम या वैज्ञानिक नाम से खोजें';

  @override
  String get clearSearch => 'खोज साफ़ करें';

  @override
  String scheduleICount(int count) {
    return 'अनुसूची I · $count';
  }

  @override
  String scheduleIICount(int count) {
    return 'अनुसूची II · $count';
  }

  @override
  String noSpeciesMatch(String query) {
    return '\"$query\" से कोई प्रजाति नहीं मिली';
  }

  @override
  String get tryShorterName => 'छोटा नाम या वैज्ञानिक नाम आज़माएँ।';

  @override
  String get couldNotOpenIucn => 'IUCN रेड लिस्ट का पेज नहीं खुला।';

  @override
  String get protectedBadge => 'संरक्षित';

  @override
  String get detailSchedI =>
      'अनुसूची I. इसे पकड़ना, रखना, बेचना या नुकसान पहुँचाना अपराध है। हो सके तो इसे ज़िंदा छोड़ दें।';

  @override
  String get detailSchedII =>
      'अनुसूची II. संरक्षित; इसे पकड़ना या इसका व्यापार करना कानून द्वारा नियंत्रित है। हो सके तो इसे ज़िंदा छोड़ दें।';

  @override
  String get detailNotListed =>
      'संरक्षित सूची में नहीं। मछली पकड़ने के स्थानीय नियम फिर भी लागू होते हैं।';

  @override
  String get seeOnIucn => 'IUCN रेड लिस्ट पर देखें';

  @override
  String matchShort(int percent) {
    return '$percent% मिलान';
  }

  @override
  String get helpPhotoTitle => 'अच्छी फ़ोटो कैसे लें';

  @override
  String get helpTipWhole => 'जीव को सिर से पूँछ तक पूरा फ़ोटो में लें।';

  @override
  String get helpTipLight => 'दिन की रोशनी में लें। गहरी छाँव से हट जाएँ।';

  @override
  String get helpTipAngle =>
      'शार्क और मछली की फ़ोटो बगल से लें, रे मछली की ऊपर से।';

  @override
  String get helpTipOne =>
      'एक फ़ोटो में एक ही जीव, जो तस्वीर का ज़्यादातर हिस्सा भरे।';

  @override
  String get helpTipSafe =>
      'अगर ज़िंदा है, तो हो सके तो पानी में ही रखें। जल्दी फ़ोटो लें, फिर छोड़ दें।';

  @override
  String get helpResultTitle => 'नतीजे का मतलब';

  @override
  String get helpReportsTitle => 'आपकी रिपोर्टें';

  @override
  String get helpReportsBody =>
      'हर जाँच इस फ़ोन पर इतिहास में सहेजी जाती है। जीव कहाँ और कब मिला, यह जोड़ें, ताकि ZSI संरक्षित प्रजातियों का नक्शा बना सके। इतिहास से आप अपनी सारी रिपोर्टें CSV फ़ाइल के रूप में भेज सकते हैं।';

  @override
  String get aboutWhat =>
      'WildID एक फ़ोटो से बताता है कि कोई समुद्री जीव भारत के वन्यजीव (संरक्षण) अधिनियम, 1972 के तहत संरक्षित है या नहीं।';

  @override
  String get aboutWhy =>
      'कई संरक्षित शार्क और रे मछलियाँ गलती से पकड़ी जाती हैं। समय पर पता चले तो जीव को ज़िंदा वापस छोड़ा जा सकता है।';

  @override
  String get aboutCaution =>
      'WildID गलत भी हो सकता है। नतीजा पक्का न हो, या जीव संरक्षित लगे, तो उसे छोड़ दें।';

  @override
  String get aboutMadeBy => 'निर्माता';

  @override
  String get aboutZsi => 'भारतीय प्राणी सर्वेक्षण';

  @override
  String get aboutMinistry => 'पर्यावरण, वन और जलवायु परिवर्तन मंत्रालय';

  @override
  String get aboutGovt => 'भारत सरकार';

  @override
  String get aboutVisitZsi => 'ZSI की वेबसाइट देखें';

  @override
  String get photoCredits => 'फ़ोटो का श्रेय';

  @override
  String get photoCreditsIntro =>
      'इन प्रजातियों की फ़ोटो खुले लाइसेंस के तहत इस्तेमाल की गई हैं। ऐप के लिए इनका आकार छोटा किया गया है।';

  @override
  String get photoOriginal => 'मूल फ़ोटो';

  @override
  String get aboutLinkFailed => 'वेबसाइट नहीं खुली।';

  @override
  String get helpTitle => 'मदद';

  @override
  String iucnRedList(String status) {
    return 'IUCN रेड लिस्ट: $status';
  }

  @override
  String iucnCheckedOn(String date) {
    return 'IUCN स्थिति जाँची गई: $date';
  }
}
