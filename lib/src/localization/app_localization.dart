import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'ar_ae/ar_ae_translations.dart';
import 'en_us/en_us_translations.dart';
import 'es_sp/es_sp_translations.dart';
import 'fr_fr/fr_fr_translations.dart';

class AppLocalization extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    'en_US': EnUsTranslations.translations,
    'ar_AE': ArAeTranslations.translations,
    'es_SP': EsSpTranslations.translations,
    'fr_FR': FrFrTranslations.translations,
  };
  
  static const fallbackLocale = Locale('en', 'US');
  
  static final languages = [
    'English',
    'العربية',
    'Español',
    'Français',
  ];
  
  static final locales = [
    const Locale('en', 'US'),
    const Locale('ar', 'AE'),
    const Locale('es', 'SP'),
    const Locale('fr', 'FR'),
  ];
  
  static void changeLocale(String languageCode, String countryCode) {
    final locale = Locale(languageCode, countryCode);
    Get.updateLocale(locale);
  }
  
  static Locale? getLocaleFromLanguage(String language) {
    switch (language) {
      case 'English':
        return const Locale('en', 'US');
      case 'العربية':
        return const Locale('ar', 'AE');
      case 'Español':
        return const Locale('es', 'SP');
      case 'Français':
        return const Locale('fr', 'FR');
      default:
        return Get.locale;
    }
  }
  
  static String getLanguageFromLocale(Locale? locale) {
    if (locale == null) return languages[0];
    
    switch (locale.languageCode) {
      case 'ar':
        return 'العربية';
      case 'es':
        return 'Español';
      case 'fr':
        return 'Français';
      case 'en':
      default:
        return 'English';
    }
  }
}