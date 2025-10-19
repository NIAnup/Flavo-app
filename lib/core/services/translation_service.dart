import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class TranslationService extends GetxService {
  static TranslationService get to => Get.find();

  final RxString _currentLanguage = 'en'.obs;
  Map<String, dynamic> _translations = {};

  String get currentLanguage => _currentLanguage.value;
  Map<String, dynamic> get translations => _translations;

  @override
  Future<void> onInit() async {
    super.onInit();
    await loadTranslations();
  }

  Future<void> loadTranslations() async {
    try {
      final String response = await rootBundle
          .loadString('assets/translations/${_currentLanguage.value}.json');
      _translations = json.decode(response);
    } catch (e) {
      print('Error loading translations: $e');
      // Fallback to English if translation file not found
      if (_currentLanguage.value != 'en') {
        _currentLanguage.value = 'en';
        await loadTranslations();
      }
    }
  }

  Future<void> changeLanguage(String languageCode) async {
    if (_currentLanguage.value != languageCode) {
      _currentLanguage.value = languageCode;
      await loadTranslations();
      Get.updateLocale(Get.locale ?? Locale(languageCode));
    }
  }

  String translate(String key, {Map<String, String>? params}) {
    try {
      String translation = _getNestedTranslation(key);

      if (params != null) {
        params.forEach((key, value) {
          translation = translation.replaceAll('{$key}', value);
        });
      }

      return translation;
    } catch (e) {
      print('Translation error for key: $key, Error: $e');
      return key; // Return the key if translation fails
    }
  }

  String _getNestedTranslation(String key) {
    List<String> keys = key.split('.');
    dynamic value = _translations;

    for (String k in keys) {
      if (value is Map<String, dynamic> && value.containsKey(k)) {
        value = value[k];
      } else {
        return key; // Return key if translation not found
      }
    }

    return value.toString();
  }

  // Get available languages
  List<Map<String, String>> getAvailableLanguages() {
    return [
      {'code': 'en', 'name': 'English', 'flag': '🇺🇸'},
      {'code': 'es', 'name': 'Español', 'flag': '🇪🇸'},
      {'code': 'fr', 'name': 'Français', 'flag': '🇫🇷'},
      {'code': 'de', 'name': 'Deutsch', 'flag': '🇩🇪'},
      {'code': 'it', 'name': 'Italiano', 'flag': '🇮🇹'},
      {'code': 'pt', 'name': 'Português', 'flag': '🇵🇹'},
      {'code': 'ru', 'name': 'Русский', 'flag': '🇷🇺'},
      {'code': 'zh', 'name': '中文', 'flag': '🇨🇳'},
      {'code': 'ja', 'name': '日本語', 'flag': '🇯🇵'},
      {'code': 'ko', 'name': '한국어', 'flag': '🇰🇷'},
      {'code': 'ar', 'name': 'العربية', 'flag': '🇸🇦'},
      {'code': 'hi', 'name': 'हिन्दी', 'flag': '🇮🇳'},
    ];
  }
}
