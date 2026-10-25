// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Pickle Referee';

  @override
  String get appDescription => 'Pickleball tournament operations';

  @override
  String get languageLabel => 'Language';

  @override
  String get languageVietnamese => 'Tiếng Việt';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageNotSaved =>
      'Could not save the language preference. It still applies for this session.';

  @override
  String get errorUnknown =>
      'Could not complete the request. Please try again.';

  @override
  String errorReference(String id) {
    return 'Reference: $id';
  }
}
