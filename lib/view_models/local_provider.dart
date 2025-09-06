// ignore_for_file: unnecessary_brace_in_string_interps, avoid_print

import 'package:flutter/material.dart';

import '../l10n/l10n.dart';

class LocaleProvider extends ChangeNotifier {
  Locale? _locale;
  Locale? get locale => _locale;

  set locale(Locale? value) {
    _locale = value;
  }

  void setLocale(Locale locale) {
    if (!L10n.all.contains(locale)) return;
    _locale = locale;
    print("is changing language ${_locale}");
  }

  void updateLocale(Locale locale) {
    if (!L10n.all.contains(locale)) return;
    _locale = locale;
  }

  void clearLocale() {
    _locale = null;
    notifyListeners();
  }
}
