# Translation review

WildID's Malayalam, Tamil and Hindi text was drafted without a native speaker and has **not been reviewed**. Please check it before a release reaches fishers.

- Edit the `.arb` files in `Frontend/ZSI_Frontend/lib/l10n/` (one per language), then run `flutter gen-l10n` or any `flutter` build.
- Keep `{n}` and `{percent}` exactly as they are; a line break inside a headline is written `\n`.
- Headlines shrink to fit the screen, but shorter is better. Check changes on a phone: `npx playwright test tests/languages.spec.ts` in `e2e/` saves screenshots of each language.
- After review, remove the notice shown in the language picker (`draftTranslation`).

## 1. Legal advice on the result screen (check first)

These tell a fisher what the law says. A mistake here could get someone fined, or a protected animal kept. Check them against the Wildlife (Protection) Act wording ZSI uses in each language.

| Key | English | Malayalam | Tamil | Hindi |
|---|---|---|---|---|
| `schedIEyebrow` | SCHEDULE I | ഷെഡ്യൂൾ I | அட்டவணை I | अनुसूची I |
| `schedIHeadline` | PROTECTED. / DO NOT KEEP. | സംരക്ഷിതം. / കൈവശം വയ്ക്കരുത്. | பாதுகாக்கப்பட்டது. / வைத்திருக்காதீர்கள். | संरक्षित। / अपने पास न रखें। |
| `schedIBody` | Release it alive if you can. Catching, keeping or selling this species is an offence. | കഴിയുമെങ്കിൽ ജീവനോടെ തിരികെ വിടുക. ഈ ഇനത്തെ പിടിക്കുന്നതും കൈവശം വയ്ക്കുന്നതും വിൽക്കുന്നതും കുറ്റകരമാണ്. | முடிந்தால் உயிருடன் விடுவியுங்கள். இந்த இனத்தைப் பிடிப்பது, வைத்திருப்பது அல்லது விற்பது குற்றமாகும். | हो सके तो इसे ज़िंदा छोड़ दें। इस प्रजाति को पकड़ना, रखना या बेचना अपराध है। |
| `schedIIEyebrow` | SCHEDULE II | ഷെഡ്യൂൾ II | அட்டவணை II | अनुसूची II |
| `schedIIHeadline` | PROTECTED. / RELEASE IT. | സംരക്ഷിതം. / തിരികെ വിടുക. | பாதுகாக்கப்பட்டது. / விடுவியுங்கள். | संरक्षित। / इसे छोड़ दें। |
| `schedIIBody` | Catching or trading this species is controlled by law. Release it alive if you can. | ഈ ഇനത്തെ പിടിക്കുന്നതും വ്യാപാരം ചെയ്യുന്നതും നിയമം നിയന്ത്രിക്കുന്നു. കഴിയുമെങ്കിൽ ജീവനോടെ തിരികെ വിടുക. | இந்த இனத்தைப் பிடிப்பதும் வணிகம் செய்வதும் சட்டத்தால் கட்டுப்படுத்தப்படுகிறது. முடிந்தால் உயிருடன் விடுவியுங்கள். | इस प्रजाति को पकड़ना या इसका व्यापार करना कानून द्वारा नियंत्रित है। हो सके तो इसे ज़िंदा छोड़ दें। |
| `unsureEyebrow` | UNSURE | ഉറപ്പില്ല | உறுதியில்லை | पक्का नहीं |
| `unsureHeadline` | CAN'T TELL. / RETAKE. | വ്യക്തമല്ല. / വീണ്ടും എടുക്കുക. | தெரியவில்லை. / மீண்டும் எடுங்கள். | पहचान नहीं हुई। / फिर से लें। |
| `unsureBody` | The match is not strong enough. Photograph the whole animal in daylight, from the side or top. | പൊരുത്തം വേണ്ടത്ര ഉറപ്പുള്ളതല്ല. പകൽവെളിച്ചത്തിൽ, വശത്തുനിന്നോ മുകളിൽനിന്നോ, ജീവിയെ മുഴുവനായി ഫോട്ടോ എടുക്കുക. | பொருத்தம் போதுமான அளவு உறுதியாக இல்லை. பகல் வெளிச்சத்தில், பக்கவாட்டிலிருந்தோ மேலிருந்தோ, முழு உயிரினத்தையும் புகைப்படம் எடுங்கள். | मिलान पर्याप्त पक्का नहीं है। दिन की रोशनी में, बगल से या ऊपर से, पूरे जीव की फ़ोटो लें। |
| `notListedEyebrow` | NOT LISTED | പട്ടികയിലില്ല | பட்டியலில் இல்லை | सूची में नहीं |
| `notListedHeadline` | NOT ON THE / PROTECTED LIST. | സംരക്ഷിത / പട്ടികയിലില്ല. | பாதுகாப்புப் / பட்டியலில் இல்லை. | संरक्षित सूची / में नहीं। |
| `notListedBody` | This species is not in WildID's protected list. Local fishing rules still apply. | ഈ ഇനം WildID-ന്റെ സംരക്ഷിത പട്ടികയിലില്ല. പ്രാദേശിക മത്സ്യബന്ധന നിയമങ്ങൾ ഇപ്പോഴും ബാധകമാണ്. | இந்த இனம் WildID-இன் பாதுகாப்புப் பட்டியலில் இல்லை. உள்ளூர் மீன்பிடி விதிகள் இன்னும் பொருந்தும். | यह प्रजाति WildID की संरक्षित सूची में नहीं है। मछली पकड़ने के स्थानीय नियम फिर भी लागू होते हैं। |
| `listedUnderAct` | Listed under India's Wildlife (Protection) Act, 1972. | 1972-ലെ ഇന്ത്യൻ വന്യജീവി (സംരക്ഷണ) നിയമപ്രകാരം പട്ടികപ്പെടുത്തിയത്. | இந்திய வனவிலங்கு (பாதுகாப்பு) சட்டம், 1972-இன் கீழ் பட்டியலிடப்பட்டது. | भारत के वन्यजीव (संरक्षण) अधिनियम, 1972 के तहत सूचीबद्ध। |

## 2. Everything else

| Key | English | Malayalam | Tamil | Hindi |
|---|---|---|---|---|
| `navIdentify` | Identify | തിരിച്ചറിയുക | அடையாளம் | पहचानें |
| `navSpecies` | Species | ഇനങ്ങൾ | இனங்கள் | प्रजातियाँ |
| `navHistory` | History | ചരിത്രം | வரலாறு | इतिहास |
| `navProfile` | Profile | പ്രൊഫൈൽ | சுயவிவரம் | प्रोफ़ाइल |
| `homeHeadline` | IS IT / PROTECTED? | ഇത് / സംരക്ഷിതമാണോ? | இது / பாதுகாக்கப்பட்டதா? | क्या यह / संरक्षित है? |
| `homeIntro` | Photograph the animal. You get its protection status in seconds. | ജീവിയുടെ ഫോട്ടോ എടുക്കുക. നിമിഷങ്ങൾക്കുള്ളിൽ അതിന്റെ സംരക്ഷണ നില അറിയാം. | உயிரினத்தைப் புகைப்படம் எடுங்கள். சில நொடிகளில் அதன் பாதுகாப்பு நிலை தெரியும். | जीव की फ़ोटो लें। कुछ ही सेकंड में उसकी संरक्षण स्थिति पता चलेगी। |
| `takePhoto` | Take photo | ഫോട്ടോ എടുക്കുക | புகைப்படம் எடு | फ़ोटो लें |
| `chooseFromGallery` | Choose from gallery | ഗാലറിയിൽ നിന്ന് തിരഞ്ഞെടുക്കുക | கேலரியில் இருந்து தேர்வு செய் | गैलरी से चुनें |
| `zsiLogo` | ZSI logo | ZSI ലോഗോ | ZSI சின்னம் | ZSI लोगो |
| `zsiName` | ZOOLOGICAL SURVEY OF INDIA | സുവോളജിക്കൽ സർവേ ഓഫ് ഇന്ത്യ | இந்திய விலங்கியல் ஆய்வகம் | भारतीय प्राणी सर्वेक्षण |
| `splashTagline` | Protected marine species of India | ഇന്ത്യയിലെ സംരക്ഷിത സമുദ്രജീവികൾ | இந்தியாவின் பாதுகாக்கப்பட்ட கடல் உயிரினங்கள் | भारत की संरक्षित समुद्री प्रजातियाँ |
| `demoMode` | Demo mode | ഡെമോ മോഡ് | டெமோ முறை | डेमो मोड |
| `recentReports` | Your recent reports | നിങ്ങളുടെ സമീപകാല റിപ്പോർട്ടുകൾ | உங்கள் சமீபத்திய அறிக்கைகள் | आपकी हाल की रिपोर्टें |
| `seeAll` | See all | എല്ലാം കാണുക | அனைத்தையும் காண் | सभी देखें |
| `noReportsTitle` | No reports yet | ഇതുവരെ റിപ്പോർട്ടുകളില്ല | இன்னும் அறிக்கைகள் இல்லை | अभी कोई रिपोर्ट नहीं |
| `noReportsBody` | Your identified animals appear here, with their protection status. | നിങ്ങൾ തിരിച്ചറിഞ്ഞ ജീവികൾ അവയുടെ സംരക്ഷണ നിലയോടെ ഇവിടെ കാണാം. | நீங்கள் அடையாளம் கண்ட உயிரினங்கள் அவற்றின் பாதுகாப்பு நிலையுடன் இங்கே தோன்றும். | आपके पहचाने गए जीव उनकी संरक्षण स्थिति के साथ यहाँ दिखेंगे। |
| `locationSaved` | Location saved | സ്ഥലം സംരക്ഷിച്ചു | இடம் சேமிக்கப்பட்டது | स्थान सहेजा गया |
| `verified` | Verified | സ്ഥിരീകരിച്ചു | உறுதிசெய்யப்பட்டது | सत्यापित |
| `notRecognised` | Not recognised | തിരിച്ചറിഞ്ഞില്ല | அடையாளம் காணப்படவில்லை | पहचाना नहीं गया |
| `cameraDenied` | WildID needs access to your camera. Allow it in your phone settings. | WildID-ന് ക്യാമറ ഉപയോഗിക്കാൻ അനുമതി വേണം. ഫോൺ ക്രമീകരണങ്ങളിൽ അനുവദിക്കുക. | WildID-க்கு கேமரா அனுமதி தேவை. தொலைபேசி அமைப்புகளில் அனுமதியுங்கள். | WildID को आपके कैमरे की अनुमति चाहिए। फ़ोन की सेटिंग में अनुमति दें। |
| `photosDenied` | WildID needs access to your photos. Allow it in your phone settings. | WildID-ന് ഫോട്ടോകൾ ഉപയോഗിക്കാൻ അനുമതി വേണം. ഫോൺ ക്രമീകരണങ്ങളിൽ അനുവദിക്കുക. | WildID-க்கு புகைப்பட அனுமதி தேவை. தொலைபேசி அமைப்புகளில் அனுமதியுங்கள். | WildID को आपकी फ़ोटो की अनुमति चाहिए। फ़ोन की सेटिंग में अनुमति दें। |
| `cameraFailed` | Could not open the camera. Try again. | ക്യാമറ തുറക്കാനായില്ല. വീണ്ടും ശ്രമിക്കുക. | கேமராவைத் திறக்க முடியவில்லை. மீண்டும் முயலுங்கள். | कैमरा नहीं खुला। फिर से कोशिश करें। |
| `photosFailed` | Could not open the photos. Try again. | ഫോട്ടോകൾ തുറക്കാനായില്ല. വീണ്ടും ശ്രമിക്കുക. | புகைப்படங்களைத் திறக்க முடியவில்லை. மீண்டும் முயலுங்கள். | फ़ोटो नहीं खुलीं। फिर से कोशिश करें। |
| `checkingPhoto` | Checking photo | ഫോട്ടോ പരിശോധിക്കുന്നു | புகைப்படம் சரிபார்க்கப்படுகிறது | फ़ोटो की जाँच |
| `checkingAgainst` | Checking against India's protected species… | ഇന്ത്യയിലെ സംരക്ഷിത ഇനങ്ങളുമായി ഒത്തുനോക്കുന്നു… | இந்தியாவின் பாதுகாக்கப்பட்ட இனங்களுடன் ஒப்பிடப்படுகிறது… | भारत की संरक्षित प्रजातियों से मिलान हो रहा है… |
| `usuallySeconds` | This usually takes a few seconds. | സാധാരണയായി കുറച്ച് നിമിഷങ്ങൾ മതി. | இது பொதுவாக சில நொடிகள் ஆகும். | इसमें आमतौर पर कुछ सेकंड लगते हैं। |
| `yourPhoto` | Your photo | നിങ്ങളുടെ ഫോട്ടോ | உங்கள் புகைப்படம் | आपकी फ़ोटो |
| `couldNotCheck` | Could not check photo | ഫോട്ടോ പരിശോധിക്കാനായില്ല | புகைப்படத்தைச் சரிபார்க்க முடியவில்லை | फ़ोटो की जाँच नहीं हो सकी |
| `tryAgain` | Try again | വീണ്ടും ശ്രമിക്കുക | மீண்டும் முயல் | फिर से कोशिश करें |
| `back` | Back | തിരികെ | பின்செல் | वापस |
| `offlineNote` | No connection: identified on this phone. | കണക്ഷനില്ല: ഈ ഫോണിൽ തന്നെ തിരിച്ചറിഞ്ഞു. | இணைப்பு இல்லை: இந்தத் தொலைபேசியிலேயே அடையாளம் காணப்பட்டது. | कनेक्शन नहीं: इसी फ़ोन पर पहचाना गया। |
| `demoNote` | Demo result: this build does not contact the server. | ഡെമോ ഫലം: ഈ പതിപ്പ് സെർവറുമായി ബന്ധപ്പെടുന്നില്ല. | டெமோ முடிவு: இந்தப் பதிப்பு சர்வரைத் தொடர்பு கொள்ளாது. | डेमो परिणाम: यह संस्करण सर्वर से संपर्क नहीं करता। |
| `editReportDetails` | Edit report details | റിപ്പോർട്ട് വിവരങ്ങൾ മാറ്റുക | அறிக்கை விவரங்களைத் திருத்து | रिपोर्ट का विवरण बदलें |
| `addDetailsForZsi` | Add details for ZSI | ZSI-ക്കായി വിവരങ്ങൾ ചേർക്കുക | ZSI-க்கு விவரங்களைச் சேர் | ZSI के लिए विवरण जोड़ें |
| `retakePhoto` | Retake photo | വീണ്ടും ഫോട്ടോ എടുക്കുക | மீண்டும் புகைப்படம் எடு | फिर से फ़ोटो लें |
| `detailsSaved` | Details saved to this report | വിവരങ്ങൾ ഈ റിപ്പോർട്ടിൽ സംരക്ഷിച്ചു | விவரங்கள் இந்த அறிக்கையில் சேமிக்கப்பட்டன | विवरण इस रिपोर्ट में सहेजा गया |
| `noSpeciesMatched` | No species matched | ഒരു ഇനവും പൊരുത്തപ്പെട്ടില്ല | எந்த இனமும் பொருந்தவில்லை | कोई प्रजाति मेल नहीं खाई |
| `highConfidence` | High confidence match | ഉയർന്ന ഉറപ്പുള്ള പൊരുത്തം | உயர் நம்பகத்தன்மை பொருத்தம் | पक्का मिलान |
| `likelyMatch` | Likely match, check the details | സാധ്യതയുള്ള പൊരുത്തം, വിവരങ്ങൾ പരിശോധിക്കുക | சாத்தியமான பொருத்தம், விவரங்களைச் சரிபாருங்கள் | संभावित मिलान, विवरण जाँच लें |
| `bestGuess` | Best guess only | ഊഹം മാത്രം | ஊகம் மட்டுமே | केवल अनुमान |
| `percentMatch` | {percent} percent match | {percent} ശതമാനം പൊരുത്തം | {percent} சதவீதப் பொருத்தம் | {percent} प्रतिशत मिलान |
| `opensSpeciesDetails` | Opens species details | ഇനത്തിന്റെ വിവരങ്ങൾ തുറക്കുന്നു | இன விவரங்களைத் திறக்கும் | प्रजाति का विवरण खोलता है |
| `aboutThisSpecies` | About this species › | ഈ ഇനത്തെക്കുറിച്ച് › | இந்த இனத்தைப் பற்றி › | इस प्रजाति के बारे में › |
| `alsoPossible` | ALSO POSSIBLE | ഇവയുമാകാം | இவையும் இருக்கலாம் | ये भी हो सकते हैं |
| `sameAdvice` | These are also protected, so the advice stays the same. | ഇവയും സംരക്ഷിതമാണ്, അതിനാൽ നിർദ്ദേശം ഒന്നുതന്നെ. | இவையும் பாதுகாக்கப்பட்டவை, எனவே அறிவுரை அதேதான். | ये भी संरक्षित हैं, इसलिए सलाह वही रहती है। |
| `savedForReview` | Saved to your reports and marked for expert review | നിങ്ങളുടെ റിപ്പോർട്ടുകളിൽ സംരക്ഷിച്ചു, വിദഗ്ധ പരിശോധനയ്ക്കായി അടയാളപ്പെടുത്തി | உங்கள் அறிக்கைகளில் சேமிக்கப்பட்டது, நிபுணர் சரிபார்ப்புக்குக் குறிக்கப்பட்டது | आपकी रिपोर्टों में सहेजा गया और विशेषज्ञ जाँच के लिए चिह्नित किया गया |
| `saved` | Saved to your reports | നിങ്ങളുടെ റിപ്പോർട്ടുകളിൽ സംരക്ഷിച്ചു | உங்கள் அறிக்கைகளில் சேமிக்கப்பட்டது | आपकी रिपोर्टों में सहेजा गया |
| `findingLocation` | Finding location… | സ്ഥലം കണ്ടെത്തുന്നു… | இடம் கண்டறியப்படுகிறது… | स्थान खोजा जा रहा है… |
| `noLocation` | No location (turn on GPS to add it) | സ്ഥലമില്ല (ചേർക്കാൻ GPS ഓണാക്കുക) | இடம் இல்லை (சேர்க்க GPS-ஐ இயக்குங்கள்) | स्थान नहीं (जोड़ने के लिए GPS चालू करें) |
| `errorGeneric` | Something went wrong while checking the photo. Try again. | ഫോട്ടോ പരിശോധിക്കുന്നതിനിടെ പിശക് സംഭവിച്ചു. വീണ്ടും ശ്രമിക്കുക. | புகைப்படத்தைச் சரிபார்க்கும்போது பிழை ஏற்பட்டது. மீண்டும் முயலுங்கள். | फ़ोटो की जाँच में कुछ गड़बड़ हुई। फिर से कोशिश करें। |
| `errorNoConnection` | Could not reach the server. Check your signal and try again. | സെർവറിലേക്ക് എത്താനായില്ല. സിഗ്നൽ പരിശോധിച്ച് വീണ്ടും ശ്രമിക്കുക. | சர்வரை அடைய முடியவில்லை. சிக்னலைச் சரிபார்த்து மீண்டும் முயலுங்கள். | सर्वर से संपर्क नहीं हुआ। सिग्नल जाँचें और फिर से कोशिश करें। |
| `errorNotAuthorised` | This app version is not authorised to use the server. | ഈ ആപ്പ് പതിപ്പിന് സെർവർ ഉപയോഗിക്കാൻ അനുമതിയില്ല. | இந்தப் பயன்பாட்டுப் பதிப்புக்கு சர்வரைப் பயன்படுத்த அனுமதி இல்லை. | इस ऐप संस्करण को सर्वर इस्तेमाल करने की अनुमति नहीं है। |
| `errorPhotoTooLarge` | The photo is too large. Try again with a smaller one. | ഫോട്ടോ വളരെ വലുതാണ്. ചെറിയ ഒന്ന് ഉപയോഗിച്ച് വീണ്ടും ശ്രമിക്കുക. | புகைப்படம் மிகப் பெரியது. சிறிய ஒன்றுடன் மீண்டும் முயலுங்கள். | फ़ोटो बहुत बड़ी है। छोटी फ़ोटो के साथ फिर से कोशिश करें। |
| `errorPhotoUnreadable` | The photo could not be read. Use a JPG or PNG. | ഫോട്ടോ വായിക്കാനായില്ല. JPG അല്ലെങ്കിൽ PNG ഉപയോഗിക്കുക. | புகைப்படத்தைப் படிக்க முடியவில்லை. JPG அல்லது PNG பயன்படுத்துங்கள். | फ़ोटो पढ़ी नहीं जा सकी। JPG या PNG इस्तेमाल करें। |
| `errorServer` | The server had a problem. Try again later. | സെർവറിൽ പ്രശ്നമുണ്ടായി. പിന്നീട് വീണ്ടും ശ്രമിക്കുക. | சர்வரில் சிக்கல் ஏற்பட்டது. பிறகு மீண்டும் முயலுங்கள். | सर्वर में समस्या हुई। बाद में फिर से कोशिश करें। |
| `errorNotSetUp` | Identification is not set up in this build. | ഈ പതിപ്പിൽ തിരിച്ചറിയൽ സജ്ജമാക്കിയിട്ടില്ല. | இந்தப் பதிப்பில் அடையாளம் காணல் அமைக்கப்படவில்லை. | इस संस्करण में पहचान की सुविधा सेट नहीं है। |
| `reportDetails` | Report details | റിപ്പോർട്ട് വിവരങ്ങൾ | அறிக்கை விவரங்கள் | रिपोर्ट का विवरण |
| `reportDetailsIntro` | These details help ZSI researchers map where protected species are found. Everything is optional. | സംരക്ഷിത ഇനങ്ങൾ എവിടെ കാണപ്പെടുന്നുവെന്ന് രേഖപ്പെടുത്താൻ ഈ വിവരങ്ങൾ ZSI ഗവേഷകരെ സഹായിക്കുന്നു. എല്ലാം ഐച്ഛികമാണ്. | பாதுகாக்கப்பட்ட இனங்கள் எங்கே காணப்படுகின்றன என்பதை வரைபடமாக்க இந்த விவரங்கள் ZSI ஆய்வாளர்களுக்கு உதவும். அனைத்தும் விருப்பத்திற்குரியவை. | ये विवरण ZSI शोधकर्ताओं को यह दर्ज करने में मदद करते हैं कि संरक्षित प्रजातियाँ कहाँ मिलती हैं। सब कुछ वैकल्पिक है। |
| `whereFound` | Where was it found? | എവിടെയാണ് കണ്ടത്? | எங்கே காணப்பட்டது? | यह कहाँ मिला? |
| `wasAlive` | Was the animal alive? | ജീവിക്ക് ജീവനുണ്ടായിരുന്നോ? | உயிரினம் உயிருடன் இருந்ததா? | क्या जीव ज़िंदा था? |
| `whenSeen` | When did you see it? | എപ്പോഴാണ് കണ്ടത്? | எப்போது பார்த்தீர்கள்? | आपने इसे कब देखा? |
| `depthLabel` | Water depth in metres (if known) | ആഴം, മീറ്ററിൽ (അറിയാമെങ്കിൽ) | நீரின் ஆழம் மீட்டரில் (தெரிந்தால்) | पानी की गहराई मीटर में (अगर पता हो) |
| `depthInvalid` | Enter a depth in metres, like 12 | ആഴം മീറ്ററിൽ നൽകുക, ഉദാ. 12 | ஆழத்தை மீட்டரில் உள்ளிடுங்கள், எ.கா. 12 | गहराई मीटर में लिखें, जैसे 12 |
| `notes` | Notes | കുറിപ്പുകൾ | குறிப்புகள் | टिप्पणी |
| `notesHint` | Size, number of animals, gear used, anything unusual | വലിപ്പം, എണ്ണം, ഉപയോഗിച്ച വല, അസാധാരണമായ എന്തും | அளவு, எண்ணிக்கை, பயன்படுத்திய வலை, வழக்கத்திற்கு மாறான எதுவும் | आकार, कितने जीव, इस्तेमाल किया जाल, कुछ भी असामान्य |
| `saving` | Saving… | സംരക്ഷിക്കുന്നു… | சேமிக்கப்படுகிறது… | सहेजा जा रहा है… |
| `saveDetails` | Save details | വിവരങ്ങൾ സംരക്ഷിക്കുക | விவரங்களைச் சேமி | विवरण सहेजें |
| `placeAtSea` | At sea | കടലിൽ | கடலில் | समुद्र में |
| `placeBeach` | Beach or coast | കടൽത്തീരം | கடற்கரை | समुद्र तट |
| `placeEstuary` | Estuary or backwater | അഴിമുഖം അല്ലെങ്കിൽ കായൽ | முகத்துவாரம் அல்லது உப்பங்கழி | मुहाना या बैकवाटर |
| `placeLandingCentre` | Fish landing centre | മത്സ്യബന്ധന തുറമുഖം | மீன் இறங்குதளம் | मछली उतराई केंद्र |
| `placeMarket` | Fish market | മത്സ്യ മാർക്കറ്റ് | மீன் சந்தை | मछली बाज़ार |
| `placeRiver` | River or lake | പുഴ അല്ലെങ്കിൽ തടാകം | ஆறு அல்லது ஏரி | नदी या झील |
| `placeOther` | Other | മറ്റുള്ളവ | மற்றவை | अन्य |
| `conditionAlive` | Alive | ജീവനോടെ | உயிருடன் | ज़िंदा |
| `conditionDead` | Dead | ചത്തത് | இறந்தது | मरा हुआ |
| `conditionNotSure` | Not sure | ഉറപ്പില്ല | தெரியாது | पता नहीं |
| `tagSchedI` | SCH. I | ഷെ. I | அட். I | अनु. I |
| `tagSchedII` | SCH. II | ഷെ. II | அட். II | अनु. II |
| `tagUnsure` | UNSURE | ഉറപ്പില്ല | உறுதியில்லை | पक्का नहीं |
| `tagNotListed` | NOT LISTED | പട്ടികയിലില്ല | பட்டியலில் இல்லை | सूची में नहीं |
| `statusSchedI` | Schedule I, protected | ഷെഡ്യൂൾ I, സംരക്ഷിതം | அட்டவணை I, பாதுகாக்கப்பட்டது | अनुसूची I, संरक्षित |
| `statusSchedII` | Schedule II, protected | ഷെഡ്യൂൾ II, സംരക്ഷിതം | அட்டவணை II, பாதுகாக்கப்பட்டது | अनुसूची II, संरक्षित |
| `statusUnsure` | Unsure | ഉറപ്പില്ല | உறுதியில்லை | पक्का नहीं |
| `statusNotListed` | Not listed | പട്ടികയിലില്ല | பட்டியலில் இல்லை | सूची में नहीं |
| `keyRelease` | Release | തിരികെ വിടുക | விடுவி | छोड़ें |
| `keyProtected` | Protected | സംരക്ഷിതം | பாதுகாப்பு | संरक्षित |
| `keyRetake` | Retake | വീണ്ടും എടുക്കുക | மீண்டும் எடு | फिर से लें |
| `keyLocalRules` | Local rules | പ്രാദേശിക നിയമം | உள்ளூர் விதி | स्थानीय नियम |
| `justNow` | Just now | ഇപ്പോൾ | இப்போது | अभी |
| `minutesAgo` | {n} min ago | {n} മിനിറ്റ് മുമ്പ് | {n} நிமி. முன் | {n} मिनट पहले |
| `hoursAgo` | {n} h ago | {n} മണിക്കൂർ മുമ്പ് | {n} மணி. முன் | {n} घंटे पहले |
| `yesterday` | Yesterday | ഇന്നലെ | நேற்று | कल |
| `signIn` | Sign in | സൈൻ ഇൻ | உள்நுழை | साइन इन |
| `signInIntro` | Sign in to keep your reports and get SMS alerts. You can also continue as a guest. | റിപ്പോർട്ടുകൾ സൂക്ഷിക്കാനും SMS അറിയിപ്പുകൾ ലഭിക്കാനും സൈൻ ഇൻ ചെയ്യുക. അതിഥിയായും തുടരാം. | உங்கள் அறிக்கைகளை வைத்திருக்கவும் SMS எச்சரிக்கைகளைப் பெறவும் உள்நுழையுங்கள். விருந்தினராகவும் தொடரலாம். | अपनी रिपोर्टें रखने और SMS सूचनाएँ पाने के लिए साइन इन करें। आप मेहमान के रूप में भी आगे बढ़ सकते हैं। |
| `email` | Email | ഇമെയിൽ | மின்னஞ்சல் | ईमेल |
| `enterEmail` | Enter your email | നിങ്ങളുടെ ഇമെയിൽ നൽകുക | உங்கள் மின்னஞ்சலை உள்ளிடுங்கள் | अपना ईमेल लिखें |
| `enterValidEmail` | Enter a valid email, like name@example.com | ശരിയായ ഇമെയിൽ നൽകുക, ഉദാ. name@example.com | சரியான மின்னஞ்சலை உள்ளிடுங்கள், எ.கா. name@example.com | सही ईमेल लिखें, जैसे name@example.com |
| `password` | Password | പാസ്‌വേഡ് | கடவுச்சொல் | पासवर्ड |
| `showPassword` | Show password | പാസ്‌വേഡ് കാണിക്കുക | கடவுச்சொல்லைக் காட்டு | पासवर्ड दिखाएँ |
| `hidePassword` | Hide password | പാസ്‌വേഡ് മറയ്ക്കുക | கடவுச்சொல்லை மறை | पासवर्ड छिपाएँ |
| `enterPassword` | Enter your password | നിങ്ങളുടെ പാസ്‌വേഡ് നൽകുക | உங்கள் கடவுச்சொல்லை உள்ளிடுங்கள் | अपना पासवर्ड लिखें |
| `wrongEmailPassword` | That email and password do not match. | ഈ ഇമെയിലും പാസ്‌വേഡും പൊരുത്തപ്പെടുന்നില്ല. | இந்த மின்னஞ்சலும் கடவுச்சொல்லும் பொருந்தவில்லை. | यह ईमेल और पासवर्ड मेल नहीं खाते। |
| `signingIn` | Signing in… | സൈൻ ഇൻ ചെയ്യുന്നു… | உள்நுழைகிறது… | साइन इन हो रहा है… |
| `signInWithSms` | Sign in with a code by SMS | SMS കോഡ് ഉപയോഗിച്ച് സൈൻ ഇൻ ചെയ്യുക | SMS குறியீடு மூலம் உள்நுழை | SMS कोड से साइन इन करें |
| `newToWildid` | New to WildID? | WildID-ൽ പുതിയതാണോ? | WildID-க்குப் புதியவரா? | WildID पर नए हैं? |
| `createAccount` | Create account | അക്കൗണ്ട് ഉണ്ടാക്കുക | கணக்கை உருவாக்கு | खाता बनाएँ |
| `continueAsGuest` | Continue as guest | അതിഥിയായി തുടരുക | விருந்தினராகத் தொடர் | मेहमान के रूप में आगे बढ़ें |
| `profile` | Profile | പ്രൊഫൈൽ | சுயவிவரம் | प्रोफ़ाइल |
| `guest` | Guest | അതിഥി | விருந்தினர் | मेहमान |
| `signInForSms` | Sign in to get SMS alerts | SMS അറിയിപ്പുകൾക്ക് സൈൻ ഇൻ ചെയ്യുക | SMS எச்சரிக்கைகளுக்கு உள்நுழையுங்கள் | SMS सूचनाओं के लिए साइन इन करें |
| `noPhoneNumber` | No phone number | ഫോൺ നമ്പറില്ല | தொலைபேசி எண் இல்லை | फ़ोन नंबर नहीं |
| `statReports` | Reports | റിപ്പോർട്ടുകൾ | அறிக்கைகள் | रिपोर्टें |
| `statVerified` | Verified | സ്ഥിരീകരിച്ചവ | உறுதியானவை | सत्यापित |
| `statNeedReview` | Need review | പരിശോധിക്കാനുള്ളവ | சரிபார்க்க வேண்டியவை | जाँच बाकी |
| `expertQueue` | Expert review queue | വിദഗ്ധ പരിശോധന | நிபுணர் சரிபார்ப்பு | विशेषज्ञ जाँच |
| `nothingWaiting` | Nothing waiting | ഒന്നും ബാക്കിയില്ല | எதுவும் காத்திருக்கவில்லை | कुछ बाकी नहीं |
| `nWaiting` | {n} waiting | {n} എണ്ണം ബാക്കി | {n} காத்திருக்கின்றன | {n} बाकी |
| `helpAndTips` | Help and photo tips | സഹായവും ഫോട്ടോ നിർദ്ദേശങ്ങളും | உதவி மற்றும் புகைப்படக் குறிப்புகள் | मदद और फ़ोटो सुझाव |
| `contactZsi` | Contact ZSI | ZSI-യെ ബന്ധപ്പെടുക | ZSI-ஐத் தொடர்புகொள் | ZSI से संपर्क करें |
| `aboutWildid` | About WildID | WildID-നെക്കുറിച്ച് | WildID பற்றி | WildID के बारे में |
| `signInOrCreate` | Sign in or create account | സൈൻ ഇൻ ചെയ്യുക അല്ലെങ്കിൽ അക്കൗണ്ട് ഉണ്ടാക്കുക | உள்நுழை அல்லது கணக்கை உருவாக்கு | साइन इन करें या खाता बनाएँ |
| `signOut` | Sign out | സൈൻ ഔട്ട് | வெளியேறு | साइन आउट |
| `signOutQuestion` | Sign out? | സൈൻ ഔട്ട് ചെയ്യണോ? | வெளியேற வேண்டுமா? | साइन आउट करें? |
| `reportsStayOnPhone` | Your reports stay on this phone. | നിങ്ങളുടെ റിപ്പോർട്ടുകൾ ഈ ഫോണിൽ തന്നെ ഉണ്ടാകും. | உங்கள் அறிக்கைகள் இந்தத் தொலைபேசியிலேயே இருக்கும். | आपकी रिपोर्टें इसी फ़ोन पर रहेंगी। |
| `cancel` | Cancel | റദ്ദാക്കുക | ரத்து செய் | रद्द करें |
| `copy` | Copy | പകർത്തുക | நகலெடு | कॉपी करें |
| `copied` | Copied | പകർത്തി | நகலெடுக்கப்பட்டது | कॉपी हो गया |
| `language` | Language | ഭാഷ | மொழி | भाषा |
| `languagePhone` | Phone's language | ഫോണിന്റെ ഭാഷ | தொலைபேசியின் மொழி | फ़ोन की भाषा |
| `draftTranslation` | This translation is still being checked. If in doubt, read the English. | ഈ വിവർത്തനം പരിശോധിച്ചുകൊണ്ടിരിക്കുന്നു. സംശയമുണ്ടെങ്കിൽ ഇംഗ്ലീഷ് നോക്കുക. | இந்த மொழிபெயர்ப்பு சரிபார்க்கப்பட்டு வருகிறது. சந்தேகம் இருந்தால் ஆங்கிலத்தைப் பாருங்கள். | यह अनुवाद अभी जाँचा जा रहा है। संदेह हो तो अंग्रेज़ी देखें। |
