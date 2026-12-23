# Translation review

WildID's Malayalam, Tamil and Hindi text was drafted without a native speaker and has **not been reviewed**. Please check it before a release reaches fishers.

- Edit the `.arb` files in `Frontend/ZSI_Frontend/lib/l10n/` (one per language), then run `flutter gen-l10n` or any `flutter` build.
- Keep words in braces, like `{n}`, `{percent}` or `{species}`, exactly as they are; a line break inside a headline is written `\n`.
- Headlines shrink to fit the screen, but shorter is better. Check changes on a phone: `npx playwright test tests/languages.spec.ts` in `e2e/` saves screenshots of each language.
- After review, remove the notice shown in the language picker (`draftTranslation`).

## 1. Legal and safety advice (check first)

These tell a fisher what the law says, or what to do with a live animal. A mistake here could get someone fined, or a protected animal kept or harmed. Check them against the Wildlife (Protection) Act wording ZSI uses in each language.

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
| `protectedBadge` | PROTECTED | സംരക്ഷിതം | பாதுகாக்கப்பட்டது | संरक्षित |
| `detailSchedI` | Schedule I. Catching, keeping, selling or harming it is an offence. Release it alive if you can. | ഷെഡ്യൂൾ I. ഇതിനെ പിടിക്കുന്നതും കൈവശം വയ്ക്കുന്നതും വിൽക്കുന്നതും ഉപദ്രവിക്കുന്നതും കുറ്റകരമാണ്. കഴിയുമെങ്കിൽ ജീവനോടെ തിരികെ വിടുക. | அட்டவணை I. இதைப் பிடிப்பது, வைத்திருப்பது, விற்பது அல்லது துன்புறுத்துவது குற்றமாகும். முடிந்தால் உயிருடன் விடுவியுங்கள். | अनुसूची I. इसे पकड़ना, रखना, बेचना या नुकसान पहुँचाना अपराध है। हो सके तो इसे ज़िंदा छोड़ दें। |
| `detailSchedII` | Schedule II. Protected; catching or trading it is controlled by law. Release it alive if you can. | ഷെഡ്യൂൾ II. സംരക്ഷിതം; ഇതിനെ പിടിക്കുന്നതും വ്യാപാരം ചെയ്യുന്നതും നിയമം നിയന്ത്രിക്കുന്നു. കഴിയുമെങ്കിൽ ജീവനോടെ തിരികെ വിടുക. | அட்டவணை II. பாதுகாக்கப்பட்டது; இதைப் பிடிப்பதும் வணிகம் செய்வதும் சட்டத்தால் கட்டுப்படுத்தப்படுகிறது. முடிந்தால் உயிருடன் விடுவியுங்கள். | अनुसूची II. संरक्षित; इसे पकड़ना या इसका व्यापार करना कानून द्वारा नियंत्रित है। हो सके तो इसे ज़िंदा छोड़ दें। |
| `detailNotListed` | Not on the protected list. Local fishing rules still apply. | സംരക്ഷിത പട്ടികയിലില്ല. പ്രാദേശിക മത്സ്യബന്ധന നിയമങ്ങൾ ഇപ്പോഴും ബാധകമാണ്. | பாதுகாப்புப் பட்டியலில் இல்லை. உள்ளூர் மீன்பிடி விதிகள் இன்னும் பொருந்தும். | संरक्षित सूची में नहीं। मछली पकड़ने के स्थानीय नियम फिर भी लागू होते हैं। |
| `aboutWhat` | WildID tells you, from a photo, whether a marine animal is protected under India's Wildlife (Protection) Act, 1972. | ഒരു സമുദ്രജീവി 1972-ലെ ഇന്ത്യൻ വന്യജീവി (സംരക്ഷണ) നിയമപ്രകാരം സംരക്ഷിതമാണോ എന്ന് ഒരു ഫോട്ടോയിൽ നിന്ന് WildID പറഞ്ഞുതരും. | ஒரு கடல் உயிரினம் இந்திய வனவிலங்கு (பாதுகாப்பு) சட்டம், 1972-இன் கீழ் பாதுகாக்கப்பட்டதா என்பதை ஒரு புகைப்படத்திலிருந்து WildID சொல்லும். | WildID एक फ़ोटो से बताता है कि कोई समुद्री जीव भारत के वन्यजीव (संरक्षण) अधिनियम, 1972 के तहत संरक्षित है या नहीं। |
| `aboutCaution` | WildID can be wrong. If the result is unsure, or the animal looks protected, release it. | WildID-ന് തെറ്റ് പറ്റാം. ഫലം ഉറപ്പില്ലെങ്കിലോ ജീവി സംരക്ഷിതമായി തോന്നിയാലോ അതിനെ തിരികെ വിടുക. | WildID தவறாக இருக்கலாம். முடிவு உறுதியில்லாவிட்டால், அல்லது உயிரினம் பாதுகாக்கப்பட்டதாகத் தோன்றினால், அதை விடுவியுங்கள். | WildID गलत भी हो सकता है। नतीजा पक्का न हो, या जीव संरक्षित लगे, तो उसे छोड़ दें। |
| `helpTipSafe` | If it is alive, keep it in the water if you can. Take the photo quickly, then release it. | ജീവനുണ്ടെങ്കിൽ കഴിയുമെങ്കിൽ വെള്ളത്തിൽ തന്നെ നിർത്തുക. വേഗം ഫോട്ടോ എടുത്ത് തിരികെ വിടുക. | உயிருடன் இருந்தால், முடிந்தவரை தண்ணீரிலேயே வைத்திருங்கள். விரைவாகப் புகைப்படம் எடுத்து, பிறகு விடுவியுங்கள். | अगर ज़िंदा है, तो हो सके तो पानी में ही रखें। जल्दी फ़ोटो लें, फिर छोड़ दें। |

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
| `savedForLater` | Photo saved to History. You can identify it later when you have a signal. | ഫോട്ടോ ചരിത്രത്തിൽ സൂക്ഷിച്ചു. സിഗ്നൽ കിട്ടുമ്പോൾ പിന്നീട് തിരിച്ചറിയാം. | புகைப்படம் வரலாற்றில் சேமிக்கப்பட்டது. சிக்னல் கிடைக்கும்போது பிறகு அடையாளம் காணலாம். | फ़ोटो इतिहास में सहेजी गई है। नेटवर्क आने पर आप इसे फिर से पहचान सकते हैं। |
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
| `galleryNote` | This photo is from your gallery. Add where and when you saw the animal. | ഈ ഫോട്ടോ ഗാലറിയിൽ നിന്നാണ്. ജീവിയെ എവിടെ, എപ്പോൾ കണ്ടുവെന്ന് ചേർക്കുക. | இந்தப் புகைப்படம் கேலரியிலிருந்து வந்தது. உயிரினத்தை எங்கே, எப்போது பார்த்தீர்கள் என்று சேர்க்கவும். | यह फ़ोटो गैलरी से है। जीव को कहाँ और कब देखा, यह जोड़ें। |
| `stillThere` | I am still there | ഞാൻ ഇപ്പോഴും അവിടെയാണ് | நான் இன்னும் அங்கேயே இருக்கிறேன் | मैं अभी भी वहीं हूँ |
| `dateUnknown` | Date not known | തീയതി അറിയില്ല | தேதி தெரியவில்லை | तारीख पता नहीं |
| `setDate` | Set date | തീയതി ചേർക്കുക | தேதியைச் சேர்க்கவும் | तारीख जोड़ें |
| `errorGeneric` | Something went wrong while checking the photo. Try again. | ഫോട്ടോ പരിശോധിക്കുന്നതിനിടെ പിശക് സംഭവിച്ചു. വീണ്ടും ശ്രമിക്കുക. | புகைப்படத்தைச் சரிபார்க்கும்போது பிழை ஏற்பட்டது. மீண்டும் முயலுங்கள். | फ़ोटो की जाँच में कुछ गड़बड़ हुई। फिर से कोशिश करें। |
| `errorNoConnection` | Could not reach the server. Check your signal and try again. | സെർവറിലേക്ക് എത്താനായില്ല. സിഗ്നൽ പരിശോധിച്ച് വീണ്ടും ശ്രമിക്കുക. | சர்வரை அடைய முடியவில்லை. சிக்னலைச் சரிபார்த்து மீண்டும் முயலுங்கள். | सर्वर से संपर्क नहीं हुआ। सिग्नल जाँचें और फिर से कोशिश करें। |
| `errorNotAuthorised` | This app version is not authorised to use the server. | ഈ ആപ്പ് പതിപ്പിന് സെർവർ ഉപയോഗിക്കാൻ അനുമതിയില്ല. | இந்தப் பயன்பாட்டுப் பதிப்புக்கு சர்வரைப் பயன்படுத்த அனுமதி இல்லை. | इस ऐप संस्करण को सर्वर इस्तेमाल करने की अनुमति नहीं है। |
| `errorPhotoTooLarge` | The photo is too large. Try again with a smaller one. | ഫോട്ടോ വളരെ വലുതാണ്. ചെറിയ ഒന്ന് ഉപയോഗിച്ച് വീണ്ടും ശ്രമിക്കുക. | புகைப்படம் மிகப் பெரியது. சிறிய ஒன்றுடன் மீண்டும் முயலுங்கள். | फ़ोटो बहुत बड़ी है। छोटी फ़ोटो के साथ फिर से कोशिश करें। |
| `errorTooManyPhotos` | Too many photos were sent in a short time. Wait a minute and try again. | കുറഞ്ഞ സമയത്തിനുള്ളിൽ വളരെയധികം ഫോട്ടോകൾ അയച്ചു. ഒരു മിനിറ്റ് കാത്തിരുന്ന് വീണ്ടും ശ്രമിക്കുക. | குறுகிய நேரத்தில் அதிக புகைப்படங்கள் அனுப்பப்பட்டன. ஒரு நிமிடம் காத்திருந்து மீண்டும் முயலுங்கள். | कम समय में बहुत ज़्यादा फ़ोटो भेजी गईं। एक मिनट रुककर फिर से कोशिश करें। |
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
| `signInIntro` | Sign in to keep your reports under your own account. You can also continue as a guest. | റിപ്പോർട്ടുകൾ നിങ്ങളുടെ അക്കൗണ്ടിൽ സൂക്ഷിക്കാൻ സൈൻ ഇൻ ചെയ്യുക. അതിഥിയായും തുടരാം. | உங்கள் அறிக்கைகளை உங்கள் கணக்கில் வைத்திருக்க உள்நுழையுங்கள். விருந்தினராகவும் தொடரலாம். | अपनी रिपोर्टें अपने खाते में रखने के लिए साइन इन करें। आप मेहमान के रूप में भी आगे बढ़ सकते हैं। |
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
| `signInToKeepReports` | Sign in to keep your reports | റിപ്പോർട്ടുകൾ സൂക്ഷിക്കാൻ സൈൻ ഇൻ ചെയ്യുക | அறிக்கைகளை வைத்திருக்க உள்நுழையுங்கள் | अपनी रिपोर्टें रखने के लिए साइन इन करें |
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
| `historyTitle` | Your reports | നിങ്ങളുടെ റിപ്പോർട്ടുകൾ | உங்கள் அறிக்கைகள் | आपकी रिपोर्टें |
| `exportCsv` | Export as CSV | CSV ആയി പങ്കിടുക | CSV ஆகப் பகிர் | CSV के रूप में भेजें |
| `nothingToExport` | Nothing to export yet. | പങ്കിടാൻ ഇതുവരെ ഒന്നുമില്ല. | பகிர இன்னும் எதுவும் இல்லை. | भेजने के लिए अभी कुछ नहीं है। |
| `exportFailed` | Could not export. Try again. | പങ്കിടാനായില്ല. വീണ്ടും ശ്രമിക്കുക. | பகிர முடியவில்லை. மீண்டும் முயலுங்கள். | भेजा नहीं जा सका। फिर से कोशिश करें। |
| `filterAll` | All {count} | എല്ലാം {count} | அனைத்தும் {count} | सभी {count} |
| `filterProtected` | Protected | സംരക്ഷിതം | பாதுகாக்கப்பட்டவை | संरक्षित |
| `filterNeedsReview` | Needs review | പരിശോധിക്കാനുള്ളവ | சரிபார்க்க வேண்டியவை | जाँच बाकी |
| `filterVerified` | Verified | സ്ഥിരീകരിച്ചവ | உறுதியானவை | सत्यापित |
| `noReportsYet` | No reports yet | ഇതുവരെ റിപ്പോർട്ടുകളില്ല | இன்னும் அறிக்கைகள் இல்லை | अभी कोई रिपोर्ट नहीं |
| `noReportsYetBody` | Take a photo on the Identify tab. Every check is saved here. | തിരിച്ചറിയുക ടാബിൽ ഒരു ഫോട്ടോ എടുക്കുക. ഓരോ പരിശോധനയും ഇവിടെ സംരക്ഷിക്കപ്പെടും. | அடையாளம் தாவலில் ஒரு புகைப்படம் எடுங்கள். ஒவ்வொரு சரிபார்ப்பும் இங்கே சேமிக்கப்படும். | पहचानें टैब पर फ़ोटो लें। हर जाँच यहाँ सहेजी जाती है। |
| `nothingHere` | Nothing here | ഇവിടെ ഒന്നുമില്ല | இங்கே எதுவும் இல்லை | यहाँ कुछ नहीं |
| `noFilterMatch` | No reports match this filter. | ഈ തിരഞ്ഞെടുപ്പിൽ റിപ്പോർട്ടുകളില്ല. | இந்த வடிகட்டியில் அறிக்கைகள் இல்லை. | इस फ़िल्टर में कोई रिपोर्ट नहीं। |
| `deleteReportQuestion` | Delete this report? | ഈ റിപ്പോർട്ട് നീക്കം ചെയ്യണോ? | இந்த அறிக்கையை நீக்கவா? | यह रिपोर्ट हटाएँ? |
| `deleteReportBody` | The photo and details are removed from this phone. This cannot be undone. | ഫോട്ടോയും വിവരങ്ങളും ഈ ഫോണിൽ നിന്ന് നീക്കം ചെയ്യും. ഇത് തിരികെ എടുക്കാനാവില്ല. | புகைப்படமும் விவரங்களும் இந்தத் தொலைபேசியிலிருந்து நீக்கப்படும். இதைத் திரும்பப் பெற முடியாது. | फ़ोटो और विवरण इस फ़ोन से हट जाएँगे। इसे वापस नहीं लाया जा सकता। |
| `delete` | Delete | നീക്കം ചെയ്യുക | நீக்கு | हटाएँ |
| `reportDeleted` | Report deleted | റിപ്പോർട്ട് നീക്കം ചെയ്തു | அறிக்கை நீக்கப்பட்டது | रिपोर्ट हटा दी गई |
| `noLocationSaved` | No location saved | സ്ഥലം സംരക്ഷിച്ചിട്ടില്ല | இருப்பிடம் சேமிக்கப்படவில்லை | स्थान सहेजा नहीं गया |
| `depthMetres` | {depth} m deep | {depth} മീ. ആഴം | {depth} மீ. ஆழம் | {depth} मी. गहरा |
| `verifiedByExpert` | Verified by an expert | വിദഗ്ധൻ സ്ഥിരീകരിച്ചു | நிபுணர் உறுதிசெய்தார் | विशेषज्ञ ने पुष्टि की |
| `verifiedByExpertNotes` | Verified by an expert: {notes} | വിദഗ്ധൻ സ്ഥിരീകരിച്ചു: {notes} | நிபுணர் உறுதிசெய்தார்: {notes} | विशेषज्ञ ने पुष्टि की: {notes} |
| `rejectedByExpert` | Rejected by an expert | വിദഗ്ധൻ തള്ളി | நிபுணர் நிராகரித்தார் | विशेषज्ञ ने अस्वीकार किया |
| `waitingForReview` | Waiting for expert review | വിദഗ്ധ പരിശോധനയ്ക്കായി കാത്തിരിക്കുന്നു | நிபுணர் சரிபார்ப்புக்குக் காத்திருக்கிறது | विशेषज्ञ जाँच की प्रतीक्षा में |
| `notReviewedYet` | Not reviewed yet | ഇതുവരെ പരിശോധിച്ചിട്ടില്ല | இன்னும் சரிபார்க்கப்படவில்லை | अभी जाँच नहीं हुई |
| `editDetails` | Edit details | വിവരങ്ങൾ തിരുത്തുക | விவரங்களைத் திருத்து | विवरण बदलें |
| `identifyAgain` | Identify again | വീണ്ടും തിരിച്ചറിയുക | மீண்டும் அடையாளம் காண்க | फिर से पहचानें |
| `aboutSpeciesButton` | About this species | ഈ ഇനത്തെക്കുറിച്ച് | இந்த இனத்தைப் பற்றி | इस प्रजाति के बारे में |
| `deleteReport` | Delete report | റിപ്പോർട്ട് നീക്കം ചെയ്യുക | அறிக்கையை நீக்கு | रिपोर्ट हटाएँ |
| `registerIntro` | Your phone number lets WildID text you when an expert checks your report. | ഒരു വിദഗ്ധൻ നിങ്ങളുടെ റിപ്പോർട്ട് പരിശോധിക്കുമ്പോൾ WildID നിങ്ങൾക്ക് SMS അയയ്ക്കാൻ ഫോൺ നമ്പർ സഹായിക്കും. | நிபுணர் உங்கள் அறிக்கையைச் சரிபார்க்கும்போது WildID உங்களுக்கு SMS அனுப்ப உங்கள் தொலைபேசி எண் உதவும். | विशेषज्ञ के आपकी रिपोर्ट जाँचने पर WildID आपको SMS भेज सके, इसके लिए फ़ोन नंबर चाहिए। |
| `accountCreated` | Account created. Welcome to WildID. | അക്കൗണ്ട് ഉണ്ടാക്കി. WildID-ലേക്ക് സ്വാഗതം. | கணக்கு உருவாக்கப்பட்டது. WildID-க்கு வரவேற்கிறோம். | खाता बन गया। WildID में आपका स्वागत है। |
| `mobileNumber` | Mobile number | മൊബൈൽ നമ്പർ | கைபேசி எண் | मोबाइल नंबर |
| `enterMobile` | Enter your mobile number | നിങ്ങളുടെ മൊബൈൽ നമ്പർ നൽകുക | உங்கள் கைபேசி எண்ணை உள்ளிடுங்கள் | अपना मोबाइल नंबर लिखें |
| `enterIndianMobile` | Enter a 10-digit Indian mobile number | 10 അക്ക ഇന്ത്യൻ മൊബൈൽ നമ്പർ നൽകുക | 10 இலக்க இந்திய கைபேசி எண்ணை உள்ளிடுங்கள் | 10 अंकों का भारतीय मोबाइल नंबर लिखें |
| `passwordHelper` | At least 8 characters | കുറഞ്ഞത് 8 അക്ഷരങ്ങൾ | குறைந்தது 8 எழுத்துகள் | कम से कम 8 अक्षर |
| `choosePassword` | Choose a password | ഒരു പാസ്‌വേഡ് തിരഞ്ഞെടുക്കുക | கடவுச்சொல்லைத் தேர்ந்தெடுங்கள் | पासवर्ड चुनें |
| `passwordTooShort` | Use at least 8 characters | കുറഞ്ഞത് 8 അക്ഷരങ്ങൾ ഉപയോഗിക്കുക | குறைந்தது 8 எழுத்துகளைப் பயன்படுத்துங்கள் | कम से कम 8 अक्षर रखें |
| `repeatPassword` | Repeat password | പാസ്‌വേഡ് വീണ്ടും നൽകുക | மீண்டும் கடவுச்சொல் | पासवर्ड दोबारा लिखें |
| `passwordsDontMatch` | The passwords do not match | പാസ്‌വേഡുകൾ ഒന്നല്ല | கடவுச்சொற்கள் பொருந்தவில்லை | दोनों पासवर्ड एक जैसे नहीं हैं |
| `creatingAccount` | Creating account… | അക്കൗണ്ട് ഉണ്ടാക്കുന്നു… | கணக்கு உருவாக்கப்படுகிறது… | खाता बन रहा है… |
| `haveAccount` | I already have an account | എനിക്ക് ഇതിനകം അക്കൗണ്ട് ഉണ്ട് | எனக்கு ஏற்கெனவே கணக்கு உள்ளது | मेरा खाता पहले से है |
| `smsSignInTitle` | Sign in by SMS | SMS വഴി സൈൻ ഇൻ | SMS மூலம் உள்நுழை | SMS से साइन इन |
| `smsSignInIntro` | Use the mobile number on your WildID account. We text you a one-time code. | നിങ്ങളുടെ WildID അക്കൗണ്ടിലെ മൊബൈൽ നമ്പർ ഉപയോഗിക്കുക. ഒറ്റത്തവണ കോഡ് SMS ആയി അയയ്ക്കും. | உங்கள் WildID கணக்கில் உள்ள கைபேசி எண்ணைப் பயன்படுத்துங்கள். ஒருமுறைக் குறியீட்டை SMS மூலம் அனுப்புவோம். | अपने WildID खाते वाला मोबाइल नंबर डालें। हम SMS से एक बार का कोड भेजेंगे। |
| `codeSent` | We sent a 6-digit code by SMS. It works for 5 minutes. | 6 അക്ക കോഡ് SMS ആയി അയച്ചു. ഇത് 5 മിനിറ്റ് മാത്രം പ്രവർത്തിക്കും. | 6 இலக்கக் குறியீட்டை SMS மூலம் அனுப்பினோம். இது 5 நிமிடங்களுக்கு மட்டுமே செல்லும். | हमने SMS से 6 अंकों का कोड भेजा है। यह 5 मिनट तक चलेगा। |
| `testServerCode` | Test server code: {code} | ടെസ്റ്റ് സെർവർ കോഡ്: {code} | சோதனை சர்வர் குறியீடு: {code} | टेस्ट सर्वर कोड: {code} |
| `codeNotSent` | Could not send the code. Try again. | കോഡ് അയയ്ക്കാനായില്ല. വീണ്ടും ശ്രമിക്കുക. | குறியீட்டை அனுப்ப முடியவில்லை. மீண்டும் முயலுங்கள். | कोड नहीं भेजा जा सका। फिर से कोशिश करें। |
| `enterSixDigitCode` | Enter the 6-digit code from the SMS. | SMS-ലെ 6 അക്ക കോഡ് നൽകുക. | SMS-இல் உள்ள 6 இலக்கக் குறியீட்டை உள்ளிடுங்கள். | SMS में आया 6 अंकों का कोड लिखें। |
| `wrongCode` | That code is not right. Check the SMS and try again. | ആ കോഡ് ശരിയല്ല. SMS പരിശോധിച്ച് വീണ്ടും ശ്രമിക്കുക. | அந்தக் குறியீடு சரியில்லை. SMS-ஐச் சரிபார்த்து மீண்டும் முயலுங்கள். | यह कोड सही नहीं है। SMS देखकर फिर से कोशिश करें। |
| `sixDigitCode` | 6-digit code | 6 അക്ക കോഡ് | 6 இலக்கக் குறியீடு | 6 अंकों का कोड |
| `pleaseWait` | Please wait… | കാത്തിരിക്കുക… | காத்திருங்கள்… | कृपया रुकें… |
| `sendCode` | Send code | കോഡ് അയയ്ക്കുക | குறியீட்டை அனுப்பு | कोड भेजें |
| `differentNumber` | Use a different number | മറ്റൊരു നമ്പർ ഉപയോഗിക്കുക | வேறு எண்ணைப் பயன்படுத்து | दूसरा नंबर डालें |
| `authEmailTaken` | An account with this email already exists. Sign in instead. | ഈ ഇമെയിലിൽ ഒരു അക്കൗണ്ട് ഇതിനകം ഉണ്ട്. പകരം സൈൻ ഇൻ ചെയ്യുക. | இந்த மின்னஞ்சலுடன் ஏற்கெனவே ஒரு கணக்கு உள்ளது. அதற்குப் பதிலாக உள்நுழையுங்கள். | इस ईमेल से खाता पहले से बना है। उसी से साइन इन करें। |
| `authLockedOut` | Too many wrong tries. Wait 15 minutes, then try again. | തെറ്റായ ശ്രമങ്ങൾ കൂടുതലായി. 15 മിനിറ്റ് കഴിഞ്ഞ് വീണ്ടും ശ്രമിക്കുക. | தவறான முயற்சிகள் அதிகம். 15 நிமிடங்கள் கழித்து மீண்டும் முயலுங்கள். | बहुत बार गलत कोशिश हुई। 15 मिनट बाद फिर से कोशिश करें। |
| `authPhoneNotRegistered` | No account on this phone uses that number. Create an account first. | ഈ ഫോണിലെ ഒരു അക്കൗണ്ടിലും ആ നമ്പറില്ല. ആദ്യം അക്കൗണ്ട് ഉണ്ടാക്കുക. | இந்தத் தொலைபேசியில் உள்ள எந்தக் கணக்கிலும் அந்த எண் இல்லை. முதலில் கணக்கை உருவாக்குங்கள். | इस फ़ोन के किसी खाते में यह नंबर नहीं है। पहले खाता बनाएँ। |
| `authRequestNewCode` | Send a new code first. | ആദ്യം പുതിയ കോഡ് അയയ്ക്കുക. | முதலில் புதிய குறியீட்டை அனுப்புங்கள். | पहले नया कोड भेजें। |
| `authSmsNotSetUp` | SMS sign-in is not set up in this version of the app. | ആപ്പിന്റെ ഈ പതിപ്പിൽ SMS സൈൻ ഇൻ ലഭ്യമല്ല. | செயலியின் இந்தப் பதிப்பில் SMS உள்நுழைவு அமைக்கப்படவில்லை. | ऐप के इस संस्करण में SMS से साइन इन चालू नहीं है। |
| `authFailed` | That did not work. Try again. | അത് നടന്നില്ല. വീണ്ടും ശ്രമിക്കുക. | அது வேலை செய்யவில்லை. மீண்டும் முயலுங்கள். | यह नहीं हो पाया। फिर से कोशिश करें। |
| `expertReview` | Expert review | വിദഗ്ധ പരിശോധന | நிபுணர் சரிபார்ப்பு | विशेषज्ञ जाँच |
| `reportRejected` | Report rejected | റിപ്പോർട്ട് തള്ളി | அறிக்கை நிராகரிக்கப்பட்டது | रिपोर्ट अस्वीकार की गई |
| `verifiedAs` | Verified as {species} | {species} ആയി സ്ഥിരീകരിച്ചു | {species} என உறுதிசெய்யப்பட்டது | {species} के रूप में पुष्टि हुई |
| `nothingToReview` | Nothing to review | പരിശോധിക്കാൻ ഒന്നുമില്ല | சரிபார்க்க எதுவும் இல்லை | जाँचने को कुछ नहीं |
| `nothingToReviewBody` | New reports appear here until an expert confirms or corrects them. | ഒരു വിദഗ്ധൻ സ്ഥിരീകരിക്കുകയോ തിരുത്തുകയോ ചെയ്യുന്നതുവരെ പുതിയ റിപ്പോർട്ടുകൾ ഇവിടെ കാണാം. | நிபுணர் உறுதிசெய்யும் வரை அல்லது திருத்தும் வரை புதிய அறிக்கைகள் இங்கே தோன்றும். | जब तक विशेषज्ञ पुष्टि या सुधार न करे, नई रिपोर्टें यहाँ दिखती हैं। |
| `aiPercent` | AI {percent}% | AI {percent}% | AI {percent}% | AI {percent}% |
| `uncertain` | Uncertain | ഉറപ്പില്ല | உறுதியில்லை | अनिश्चित |
| `aiNotRecognised` | The AI did not recognise this animal. | AI-ക്ക് ഈ ജീവിയെ തിരിച്ചറിയാനായില്ല. | AI இந்த விலங்கை அடையாளம் காணவில்லை. | AI इस जीव को नहीं पहचान पाया। |
| `aiSuggestion` | AI suggestion: {species} ({percent}%) | AI നിർദ്ദേശം: {species} ({percent}%) | AI பரிந்துரை: {species} ({percent}%) | AI का सुझाव: {species} ({percent}%) |
| `correctSpecies` | Correct species | ശരിയായ ഇനം | சரியான இனம் | सही प्रजाति |
| `howSure` | How sure are you? {percent}% | നിങ്ങൾക്ക് എത്ര ഉറപ്പുണ്ട്? {percent}% | நீங்கள் எவ்வளவு உறுதியாக இருக்கிறீர்கள்? {percent}% | आप कितने पक्के हैं? {percent}% |
| `featuresChecked` | Features you checked | നിങ്ങൾ പരിശോധിച്ച സവിശേഷതകൾ | நீங்கள் சரிபார்த்த அம்சங்கள் | आपने कौन-सी पहचान देखी |
| `confirmSpecies` | Confirm species | ഇനം സ്ഥിരീകരിക്കുക | இனத்தை உறுதிசெய் | प्रजाति की पुष्टि करें |
| `notUsablePhoto` | Not a usable photo | ഉപയോഗിക്കാവുന്ന ഫോട്ടോ അല്ല | பயன்படுத்தக்கூடிய புகைப்படம் அல்ல | यह फ़ोटो काम का नहीं |
| `protectedSpecies` | Protected species | സംരക്ഷിത ഇനങ്ങൾ | பாதுகாக்கப்பட்ட இனங்கள் | संरक्षित प्रजातियाँ |
| `couldNotLoadSpecies` | Could not load species | ഇനങ്ങൾ ലോഡ് ചെയ്യാനായില്ല | இனங்களை ஏற்ற முடியவில்லை | प्रजातियाँ लोड नहीं हुईं |
| `restartApp` | Restart the app. If this keeps happening, reinstall it. | ആപ്പ് വീണ്ടും തുറക്കുക. ഇത് തുടർന്നാൽ വീണ്ടും ഇൻസ്റ്റാൾ ചെയ്യുക. | செயலியை மீண்டும் தொடங்குங்கள். இது தொடர்ந்தால் மீண்டும் நிறுவுங்கள். | ऐप दोबारा खोलें। ऐसा होता रहे तो इसे फिर से इंस्टॉल करें। |
| `searchHint` | Search by common or scientific name | ഇനത്തിന്റെ പേര് തിരയുക | இனத்தின் பெயரைத் தேடுங்கள் | आम या वैज्ञानिक नाम से खोजें |
| `clearSearch` | Clear search | തിരച്ചിൽ മായ്ക്കുക | தேடலை அழி | खोज साफ़ करें |
| `scheduleICount` | Schedule I · {count} | ഷെഡ്യൂൾ I · {count} | அட்டவணை I · {count} | अनुसूची I · {count} |
| `scheduleIICount` | Schedule II · {count} | ഷെഡ്യൂൾ II · {count} | அட்டவணை II · {count} | अनुसूची II · {count} |
| `noSpeciesMatch` | No species match "{query}" | "{query}" എന്നതിന് ഇനങ്ങളില്ല | "{query}" உடன் பொருந்தும் இனம் இல்லை | "{query}" से कोई प्रजाति नहीं मिली |
| `tryShorterName` | Try a shorter name, or the scientific name. | ചെറിയ പേരോ ശാസ്ത്രീയ നാമമോ ശ്രമിക്കുക. | சிறிய பெயர் அல்லது அறிவியல் பெயரை முயலுங்கள். | छोटा नाम या वैज्ञानिक नाम आज़माएँ। |
| `couldNotOpenIucn` | Could not open the IUCN Red List page. | IUCN റെഡ് ലിസ്റ്റ് പേജ് തുറക്കാനായില്ല. | IUCN சிவப்புப் பட்டியல் பக்கத்தைத் திறக்க முடியவில்லை. | IUCN रेड लिस्ट का पेज नहीं खुला। |
| `seeOnIucn` | See it on the IUCN Red List | IUCN റെഡ് ലിസ്റ്റിൽ കാണുക | IUCN சிவப்புப் பட்டியலில் பார் | IUCN रेड लिस्ट पर देखें |
| `matchShort` | {percent}% match | {percent}% പൊരുത്തം | {percent}% பொருத்தம் | {percent}% मिलान |
| `helpPhotoTitle` | Take a good photo | നല്ല ഫോട്ടോ എടുക്കാൻ | நல்ல புகைப்படம் எடுக்க | अच्छी फ़ोटो कैसे लें |
| `helpTipWhole` | Get the whole animal in the photo, head to tail. | ജീവിയെ തല മുതൽ വാൽ വരെ മുഴുവനായി ഫോട്ടോയിൽ ഉൾപ്പെടുത്തുക. | உயிரினத்தைத் தலை முதல் வால் வரை முழுமையாகப் புகைப்படத்தில் கொண்டுவாருங்கள். | जीव को सिर से पूँछ तक पूरा फ़ोटो में लें। |
| `helpTipLight` | Use daylight. Move out of dark shade. | പകൽവെളിച്ചം ഉപയോഗിക്കുക. ഇരുണ്ട തണലിൽ നിന്ന് മാറുക. | பகல் வெளிச்சத்தைப் பயன்படுத்துங்கள். இருண்ட நிழலிலிருந்து விலகுங்கள். | दिन की रोशनी में लें। गहरी छाँव से हट जाएँ। |
| `helpTipAngle` | Shoot sharks and fish from the side, rays from the top. | സ്രാവുകളെയും മത്സ്യങ്ങളെയും വശത്തുനിന്നും തിരണ്ടികളെ മുകളിൽനിന്നും എടുക്കുക. | சுறாக்களையும் மீன்களையும் பக்கவாட்டிலிருந்தும், திருக்கைகளை மேலிருந்தும் எடுங்கள். | शार्क और मछली की फ़ोटो बगल से लें, रे मछली की ऊपर से। |
| `helpTipOne` | One animal per photo, filling most of the picture. | ഒരു ഫോട്ടോയിൽ ഒരു ജീവി മാത്രം, ചിത്രത്തിന്റെ ഭൂരിഭാഗവും നിറയുന്ന വിധം. | ஒரு புகைப்படத்தில் ஒரே ஒரு உயிரினம், படத்தின் பெரும்பகுதியை நிரப்பும்படி. | एक फ़ोटो में एक ही जीव, जो तस्वीर का ज़्यादातर हिस्सा भरे। |
| `helpResultTitle` | What the result means | ഫലത്തിന്റെ അർത്ഥം | முடிவின் பொருள் | नतीजे का मतलब |
| `helpReportsTitle` | Your reports | നിങ്ങളുടെ റിപ്പോർട്ടുകൾ | உங்கள் அறிக்கைகள் | आपकी रिपोर्टें |
| `helpReportsBody` | Every check is saved in History on this phone. Add where and when you found the animal, so ZSI can map protected species. From History you can share all your reports as a CSV file. | ഓരോ പരിശോധനയും ഈ ഫോണിലെ ചരിത്രത്തിൽ സംരക്ഷിക്കപ്പെടും. ജീവിയെ എവിടെ, എപ്പോൾ കണ്ടു എന്ന് ചേർക്കുക; സംരക്ഷിത ഇനങ്ങൾ എവിടെയെന്ന് ZSI-ക്ക് അടയാളപ്പെടുത്താൻ ഇത് സഹായിക്കും. ചരിത്രത്തിൽ നിന്ന് എല്ലാ റിപ്പോർട്ടുകളും CSV ഫയലായി പങ്കിടാം. | ஒவ்வொரு சரிபார்ப்பும் இந்தத் தொலைபேசியின் வரலாற்றில் சேமிக்கப்படும். உயிரினத்தை எங்கே, எப்போது கண்டீர்கள் என்பதைச் சேர்த்தால், பாதுகாக்கப்பட்ட இனங்கள் எங்குள்ளன என்பதை ZSI வரைபடமாக்க முடியும். வரலாற்றிலிருந்து எல்லா அறிக்கைகளையும் CSV கோப்பாகப் பகிரலாம். | हर जाँच इस फ़ोन पर इतिहास में सहेजी जाती है। जीव कहाँ और कब मिला, यह जोड़ें, ताकि ZSI संरक्षित प्रजातियों का नक्शा बना सके। इतिहास से आप अपनी सारी रिपोर्टें CSV फ़ाइल के रूप में भेज सकते हैं। |
| `aboutWhy` | Many protected sharks and rays are caught by accident. Knowing in time means the animal can go back alive. | സംരക്ഷിതമായ പല സ്രാവുകളും തിരണ്ടികളും അബദ്ധത്തിൽ പിടിക്കപ്പെടുന്നു. സമയത്ത് അറിഞ്ഞാൽ ജീവിയെ ജീവനോടെ തിരികെ വിടാം. | பாதுகாக்கப்பட்ட பல சுறாக்களும் திருக்கைகளும் தற்செயலாகப் பிடிபடுகின்றன. சரியான நேரத்தில் தெரிந்தால், உயிரினத்தை உயிருடன் திருப்பி விடலாம். | कई संरक्षित शार्क और रे मछलियाँ गलती से पकड़ी जाती हैं। समय पर पता चले तो जीव को ज़िंदा वापस छोड़ा जा सकता है। |
| `aboutMadeBy` | Made by | നിർമ്മിച്ചത് | உருவாக்கியவர் | निर्माता |
| `aboutZsi` | Zoological Survey of India | സുവോളജിക്കൽ സർവേ ഓഫ് ഇന്ത്യ | இந்திய விலங்கியல் ஆய்வகம் | भारतीय प्राणी सर्वेक्षण |
| `aboutMinistry` | Ministry of Environment, Forest and Climate Change | പരിസ്ഥിതി, വനം, കാലാവസ്ഥാ വ്യതിയാന മന്ത്രാലയം | சுற்றுச்சூழல், வனம் மற்றும் காலநிலை மாற்ற அமைச்சகம் | पर्यावरण, वन और जलवायु परिवर्तन मंत्रालय |
| `aboutGovt` | Government of India | ഭാരത സർക്കാർ | இந்திய அரசு | भारत सरकार |
| `aboutVisitZsi` | Visit the ZSI website | ZSI വെബ്സൈറ്റ് സന്ദർശിക്കുക | ZSI இணையதளத்தைப் பார்வையிடு | ZSI की वेबसाइट देखें |
| `photoCredits` | Photo credits | ഫോട്ടോ കടപ്പാട് | புகைப்பட நன்றி | फ़ोटो का श्रेय |
| `photoCreditsIntro` | These species photos are used under open licences. They were made smaller for the app. | ഈ ഇനങ്ങളുടെ ഫോട്ടോകൾ തുറന്ന ലൈസൻസുകൾ പ്രകാരം ഉപയോഗിക്കുന്നു. ആപ്പിനായി അവയുടെ വലുപ്പം കുറച്ചിട്ടുണ്ട്. | இந்த இனங்களின் புகைப்படங்கள் திறந்த உரிமங்களின் கீழ் பயன்படுத்தப்படுகின்றன. செயலிக்காக அவற்றின் அளவு குறைக்கப்பட்டுள்ளது. | इन प्रजातियों की फ़ोटो खुले लाइसेंस के तहत इस्तेमाल की गई हैं। ऐप के लिए इनका आकार छोटा किया गया है। |
| `photoOriginal` | Original photo | യഥാർത്ഥ ഫോട്ടോ | அசல் புகைப்படம் | मूल फ़ोटो |
| `aboutLinkFailed` | Could not open the website. | വെബ്സൈറ്റ് തുറക്കാനായില്ല. | இணையதளத்தைத் திறக்க முடியவில்லை. | वेबसाइट नहीं खुली। |
| `helpTitle` | Help | സഹായം | உதவி | मदद |
