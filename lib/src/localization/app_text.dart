import 'dart:ui' show Locale;

import 'package:tts_mod_vault/src/localization/app_localizations.dart'
    show AppLocalizations, lookupAppLocalizations;

/// Every text that users see, from `app_en.arb`. Not from a `BuildContext`,
/// because the log and the work in the background need it too.
final AppLocalizations appText = lookupAppLocalizations(const Locale('en'));
