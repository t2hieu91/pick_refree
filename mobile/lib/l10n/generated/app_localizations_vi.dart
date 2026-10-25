// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'Pickle Referee';

  @override
  String get appDescription => 'Điều hành giải pickleball';

  @override
  String get languageLabel => 'Ngôn ngữ';

  @override
  String get languageVietnamese => 'Tiếng Việt';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageNotSaved =>
      'Chưa lưu được lựa chọn ngôn ngữ. Lựa chọn vẫn dùng được trong phiên này.';

  @override
  String get errorUnknown => 'Không thể hoàn thành yêu cầu. Vui lòng thử lại.';

  @override
  String errorReference(String id) {
    return 'Mã tham chiếu: $id';
  }
}
