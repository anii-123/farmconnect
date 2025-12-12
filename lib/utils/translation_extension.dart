import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/language_provider.dart';
import 'app_translations.dart';

/// Extension on BuildContext for easy translations
extension TranslationExtension on BuildContext {
  /// Get translated string
  String tr(String key) {
    final languageCode = Provider.of<LanguageProvider>(this, listen: false).currentLanguage.code;
    return AppTranslations.get(key, languageCode);
  }
  
  /// Get current language code
  String get languageCode {
    return Provider.of<LanguageProvider>(this, listen: false).currentLanguage.code;
  }
}
