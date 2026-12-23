# Changelog

All notable changes to the ZSI Wildlife Identifier project are documented in this file.

## [Unreleased]

### Fixed
- A photo is no longer lost when it cannot be identified because there is no signal or the
  server has a problem. It is saved in History with its place and date if known; "Identify again"
  fills in the species later on the same report. Unreadable and too large photos are not saved.
- The server answers 400, not 500, for a damaged photo, so the app says the photo could not be
  read instead of blaming the server. The app no longer sends such a photo a second time.
- The CSV export now has the date the animal was seen, the water depth, the GPS accuracy, the
  expert's notes, and separate columns for the app's species and the expert's. They come after
  the old columns, which are unchanged. `Timestamp` is still when the report was saved.
- A report from a gallery photo no longer gets the phone's current place and time, which could
  be far from the sighting. The result asks for them instead: "I am still there" adds the
  current place, "Set date" the date. Until then the report shows "Date not known".
- Clearing a report's place, condition, depth or notes and saving now removes it. Before, the
  old value stayed in the report. Depths are no longer rounded to one decimal when a report is
  opened and saved again.
- Sign in no longer overflows at large text sizes: the "Create account" button moves to its
  own line. A new widget test opens eight screens on a 320-wide phone at 1.3x and 2x text, in
  English and Malayalam, and fails on any overflow.

### Changed
- New report-card design. Home shows your recent reports as a stack of cards coloured by
  legal status, newest in front with its photo, older ones darker behind it. The result is
  one card in the status colour holding your photo, the verdict and the species. Grounds are
  neutral, so the status colours are the only strong colour. Dark mode uses the night palette.
- History shows each report as a card in its status colour, grouped by month.
- Better photos of the reef manta ray and the smooth hammerhead shark, with their credits.
- Removed code that nothing used: the feedback service, nine database methods and three
  models. The database tables are unchanged, so saved reports still load.
- Server: the 404 answer no longer lists the removed SMS routes, and the unused
  `requirements_fixed.txt` is gone.
- Removed about 560 lines of old identification code (`AIService`, `EnsembleAIService`,
  `OfflineAIService`, `image_compression.dart`) that nothing called any more.
- The colour key on Home is larger and easier to read outdoors; its four boxes stay the same
  height in every language. The splash screen fades out before the next screen appears.
- App 13 MB smaller: the 12 largest species photos are scaled to 1600 px (no visible
  change at phone size) and an unused duplicate photo is removed. `tool/shrink_photos.py`
  does the same for new photos.
- New "Sea-warning" design: colour-coded protection verdict (Schedule I, Schedule II, unsure,
  not listed), bottom navigation (Identify, Species, History, Profile), light and dark themes,
  bundled Anek Latin font.
- Species data: protection schedule for every species from the ZSI dataset; corrected common
  and scientific names; duplicate oceanic whitetip entry merged (65 species).
- Android build updated to Gradle 9.5, AGP 9.3.1, Kotlin 2.4 and Java 17 (current Flutter).
- Backend deployable on Cloud Run: CPU-only image, `api_extended:app`, weights from `models/`.

### Fixed
- The result waited for the location permission answer and the GPS fix, up to half a minute
  without signal. It is now shown straight away and the location is added when it arrives.
- Release builds failed (Android lint crashed under JDK 17) after the AGP 9.3 update; CI now
  builds a release too.
- The "Checking photo" title was dark on dark green.
- Species information was missing for 35 of the model's labels.
- Reports were lost on restart, duplicated when details were added, and verify/delete did not
  update the list.
- Ensemble failures did not fall back to the single model.
- Expert review screen crashed; status bar and screen-reader issues; unbuildable Android project.

### Security
- Removed the app's own SMS sender. It could only work with an SMS gateway key built into the
  app, where anyone could copy it; no released build set one. Sign-in screens no longer
  promise SMS alerts.
- Anyone who copied the API key out of the app could send unlimited photos, each one paid
  server time. The server now identifies at most 30 photos a minute and 300 an hour per IP
  address, and 3,000 an hour in total. Over the limit the app identifies on the phone
  instead, or says "Too many photos" in the user's language.
- Closing and reopening the app reset the sign-in lockout, so a password guesser got five
  new tries each time. The failed-attempt count and the 15-minute lock are now saved.
- Android no longer copies the app's data to cloud backup, `adb backup` or a new phone.
  Reports hold the GPS position of protected animals, and the app keeps account records.
- Two server endpoints (`/api/sms/endangered-alert`, `/api/sms/verification-alert`) texted any
  number with any wording to anyone holding the API key, which ships inside the app. They are
  removed; the app never used them.
- Sign-in codes are capped at 300 SMS an hour in total, so a script cannot run up the SMS bill
  by cycling through numbers.
- The server refuses uploads over 10 MB before reading them, and images over 40 megapixels.
- The CSV export prefixes notes that start with `=`, `+`, `-` or `@`, so they cannot run as
  formulas when ZSI opens the file in Excel.
- On a shared phone, reports made while signed in are no longer shown to guests or other
  accounts (they include the GPS position of protected animals).
- Photos sent for identification no longer keep their EXIF data, which can hold the phone's
  location. The app no longer asks for storage permissions it did not use.
- Anyone could open Expert review and mark their own report "Verified by an expert", which the
  CSV export then sent to ZSI as verified. Expert review is now only in the expert build
  (`--dart-define=ZSI_EXPERT=true`).
- Salted PBKDF2 password hashing; OTP codes generated and checked by the server; no default
  API keys.

### Added
- Help now gives photo tips and explains each result; About says what WildID does, that it
  can be wrong, and who made it. They replace pages that used an old name and had buttons
  that did nothing.
- Malayalam, Tamil and Hindi for every screen, with a language picker, including sign-in
  errors; Anek fonts for those scripts are bundled. Species names and
  descriptions stay in English. Drafts awaiting native review:
  [docs/TRANSLATIONS.md](docs/TRANSLATIONS.md).
- Offline identification on the phone (ONNX Runtime) when there is no connection. The model is
  exported with `export_onnx.py`; builds without one work as before.
- Tests: Playwright phone-size tests for the web build, Patrol native Android test, backend
  server smoke test; GitHub Actions CI.

## [1.0.0] - 2026-03-13

### Added
- Initial stable release of ZSI Wildlife Identifier
- Complete SQLite database integration for offline support
- Expert verification workflow for scientific validation
- Community voting system for identification verification
- Geolocation tracking with address resolution
- Rich scientific metadata capture (habitat type, water conditions, behaviors)
- Multi-image reference system (Wikimedia, iNaturalist)
- IUCN RedList integration for conservation status
- CSV export functionality for sighting records
- Admin dashboard for record management and verification
- User authentication with email/phone/OTP support
- SMS notification system for important updates
- Material Design 3 theming with modern forest green color palette
- Full offline capability with automatic sync when online
- Support for Android, iOS, Web, Windows, Linux, macOS
- Comprehensive test suite (unit, widget, integration tests)
- Professional documentation and setup guides

### Fixed
- All Flutter deprecation warnings (withOpacity → withValues, TextFormField value → initialValue)
- Unused variable declarations
- Field mutability issues

### Infrastructure
- Implemented proper project structure with feature-based modules
- Created models module with all data classes
- Created services module with DatabaseService
- Created theme module with AppTheme configuration
- Enhanced .gitignore for cleaner repository
- Added comprehensive test suite (28+ tests)
- Improved code analysis (0 issues)

### Dependencies
- flutter_test: Testing framework
- sqflite: ^2.3.0 - SQLite database
- path_provider: ^2.1.1 - File system access
- cached_network_image: ^3.3.0 - Image caching
- geolocator: ^10.1.0 - GPS location
- geocoding: ^2.1.1 - Coordinate to address conversion
- permission_handler: ^11.0.1 - Runtime permissions
- google_fonts: ^6.1.0 - Modern typography
- intl: ^0.18.1 - Date formatting
- share_plus: ^7.2.1 - Share functionality
- And other supporting libraries

## [0.9.0] - 2025-02-23

### Added (Phase 1 - Beta)
- Core species identification functionality
- Image picker integration
- Basic database structure planning
- API integration skeleton
- Theme and UI foundation
- Wildlife species dataset
- Animal model with scientific information
- Identification result tracking

### Known Issues
- Database implementation not fully integrated
- TODO items for SQLite implementation
- Several deprecation warnings in Flutter APIs

## [0.1.0] - 2024-10-06

### Initial Commit
- Project scaffold created
- Basic Flutter project setup
- Initial git repository initialization

---

## Development Phases

### Phase 1 (Current - Completed)
- ✅ Core species identification with ML
- ✅ Offline database persistence
- ✅ Community verification system
- ✅ Expert review workflow
- ✅ Rich scientific metadata capture
- ✅ Geolocation and address tracking
- ✅ Complete test coverage
- ✅ All deprecation warnings fixed

### Phase 2 (Planned)
- [ ] Full monolith refactoring to feature modules
- [ ] Advanced ML model training
- [ ] Multi-language support (Hindi, Tamil, Bengali)
- [ ] Offline ML inference capabilities
- [ ] Advanced analytics dashboard
- [ ] Photo filtering and enhancement tools

### Phase 3 (Planned)
- [ ] AR visualization of species
- [ ] Real-time species tracking
- [ ] Biodiversity hotspot mapping
- [ ] Research collaboration tools
- [ ] Public API for data sharing

## Version History

- **1.0.0** - Stable release (Current)
- **0.9.0** - Beta with phase 1 features
- **0.1.0** - Initial scaffold

## Upgrading

### From 0.9.0 to 1.0.0
- No breaking changes
- Database schema remains compatible
- All old data will be automatically migrated
- Just run `flutter pub get` and rebuild

## Support

For issues or feature requests, please create an issue on GitHub or contact the ZSI development team.
