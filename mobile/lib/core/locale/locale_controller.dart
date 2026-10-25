import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Presentation preference only. Never stores passwords, grants or scoring data.
class LocaleController extends ChangeNotifier {
  static const storageKey = 'pickle_referee.locale';
  String _languageCode = 'vi';
  bool _notSaved = false;
  Future<void> _pendingWrite = Future<void>.value();

  String get languageCode => _languageCode;
  bool get notSaved => _notSaved;

  Future<void> restore() async {
    try {
      final saved = await SharedPreferencesAsync().getString(storageKey);
      _languageCode = saved == 'en' ? 'en' : 'vi';
      _notSaved = false;
    } on PlatformException {
      _notSaved = true;
    } on MissingPluginException {
      _notSaved = true;
    } on StateError {
      _notSaved = true;
    } on TypeError {
      // A preference saved with a different native type is not a valid locale.
      _languageCode = 'vi';
      _notSaved = true;
    }
    notifyListeners();
  }

  Future<void> select(String code) {
    if (code != 'vi' && code != 'en') {
      throw ArgumentError.value(
        code,
        'code',
        'Unsupported presentation locale',
      );
    }
    _languageCode = code;
    notifyListeners();
    // Serialize writes so rapid changes cannot persist an older choice last.
    _pendingWrite = _pendingWrite.then((_) async {
      var failed = false;
      try {
        await SharedPreferencesAsync().setString(storageKey, code);
      } on PlatformException {
        failed = true;
      } on MissingPluginException {
        failed = true;
      } on StateError {
        failed = true;
      }
      if (_languageCode == code) {
        _notSaved = failed;
        notifyListeners();
      }
    });
    return _pendingWrite;
  }
}
