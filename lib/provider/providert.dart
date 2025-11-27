// lib/provider/providert.dart

import 'package:flutter/material.dart';

// LanguageProvider is a ChangeNotifier to allow widgets to listen to changes.
class LanguageProvider extends ChangeNotifier {
  // 1. STATE: The internal variable holding the current locale. Default to English.
  Locale _currentLocale = const Locale('en', '');

  // 2. GETTER: Public access to the current locale.
  Locale get currentLocale => _currentLocale;

  // 3. SUPPORTED LOCALES: Must match the list in your MaterialApp and ARB files.
  static const List<Locale> supportedLocales = [
    Locale('en', ''), // English
    Locale('hi', ''), // Hindi
    Locale('ml', ''), // Malayalam
  ];

  // 4. SETTER/MUTATOR: Logic to change the locale and notify listeners (MyApp).
  void setLocale(Locale newLocale) {
    // Check if the locale is actually changing and if it's supported
    if (_currentLocale.languageCode != newLocale.languageCode && 
        supportedLocales.any((locale) => locale.languageCode == newLocale.languageCode)) 
    {
      _currentLocale = newLocale;
      // This is the CRITICAL call: it tells the listening widgets (like MyApp) to rebuild.
      notifyListeners(); 
    }
  }
}