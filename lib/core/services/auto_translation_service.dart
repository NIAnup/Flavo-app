import 'package:dio/dio.dart';
import 'package:get/get.dart';
import '../../data/shared_preferences/local_storage_functions.dart';
import '../../data/shared_preferences/storage_key.dart';

class AutoTranslationService extends GetxService {
  static AutoTranslationService get to => Get.find();

  final RxString _currentLanguage = 'en'.obs;
  final RxBool _isLoading = false.obs;
  final RxMap<String, String> _translationCache = <String, String>{}.obs;

  // Free translation APIs (no API key required)
  static const String _libreTranslateUrl =
      'https://libretranslate.de/translate';
  static const String _myMemoryUrl = 'https://api.mymemory.translated.net/get';

  late Dio _dio;

  String get currentLanguage => _currentLanguage.value;
  bool get isLoading => _isLoading.value;
  Map<String, String> get translationCache => _translationCache;

  @override
  Future<void> onInit() async {
    super.onInit();
    _dio = Get.find<Dio>();
    await _loadSavedLanguage();
  }

  Future<void> _loadSavedLanguage() async {
    try {
      final savedLanguage = await getDataFromLocalStorage(
            prefKey: StorageKey.autoTranslationLanguage,
            dataType: StorageKey.stringType,
          ) as String? ??
          'en';
      _currentLanguage.value = savedLanguage;
    } catch (e) {
      print('Error loading saved language: $e');
    }
  }

  Future<void> changeLanguage(String languageCode) async {
    if (_currentLanguage.value != languageCode) {
      try {
        _isLoading.value = true;

        // Save language preference
        await setDataToLocalStorage(
          prefKey: StorageKey.autoTranslationLanguage,
          dataType: StorageKey.stringType,
          stringData: languageCode,
        );

        _currentLanguage.value = languageCode;

        // Clear cache when language changes
        _translationCache.clear();

        Get.snackbar(
          'Language Changed',
          'Language changed to ${_getLanguageName(languageCode)}',
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 2),
        );
      } catch (e) {
        Get.snackbar(
          'Error',
          'Failed to change language: $e',
          snackPosition: SnackPosition.BOTTOM,
        );
      } finally {
        _isLoading.value = false;
      }
    }
  }

  Future<String> translateText(String text, {String? targetLanguage}) async {
    if (text.isEmpty) return text;

    final targetLang = targetLanguage ?? _currentLanguage.value;

    // Return original text if already in target language
    if (targetLang == 'en' && _isEnglish(text)) {
      return text;
    }

    // Check cache first
    final cacheKey = '${text}_$targetLang';
    if (_translationCache.containsKey(cacheKey)) {
      return _translationCache[cacheKey]!;
    }

    try {
      _isLoading.value = true;

      // Try LibreTranslate first (free, no API key)
      String? translatedText =
          await _translateWithLibreTranslate(text, targetLang);

      // Fallback to MyMemory if LibreTranslate fails
      if (translatedText == null) {
        translatedText = await _translateWithMyMemory(text, targetLang);
      }

      // If all services fail, return original text
      translatedText ??= text;

      // Cache the translation
      _translationCache[cacheKey] = translatedText;

      return translatedText;
    } catch (e) {
      print('Translation error: $e');
      return text; // Return original text on error
    } finally {
      _isLoading.value = false;
    }
  }

  Future<String?> _translateWithLibreTranslate(
      String text, String targetLang) async {
    try {
      final response = await _dio.post(
        _libreTranslateUrl,
        data: {
          'q': text,
          'source': 'auto',
          'target': targetLang,
          'format': 'text',
        },
        options: Options(
          headers: {
            'Content-Type': 'application/json',
          },
        ),
      );

      if (response.statusCode == 200) {
        return response.data['translatedText'] as String?;
      }
    } catch (e) {
      print('LibreTranslate error: $e');
    }
    return null;
  }

  Future<String?> _translateWithMyMemory(String text, String targetLang) async {
    try {
      final sourceLang = _detectLanguage(text);
      final response = await _dio.get(
        '$_myMemoryUrl?q=${Uri.encodeComponent(text)}&langpair=$sourceLang|$targetLang',
      );

      if (response.statusCode == 200) {
        if (response.data['responseStatus'] == 200) {
          return response.data['responseData']['translatedText'] as String?;
        }
      }
    } catch (e) {
      print('MyMemory error: $e');
    }
    return null;
  }

  String _detectLanguage(String text) {
    // Simple language detection based on common patterns
    if (_isEnglish(text)) return 'en';
    if (_isSpanish(text)) return 'es';
    if (_isFrench(text)) return 'fr';
    if (_isGerman(text)) return 'de';
    if (_isItalian(text)) return 'it';
    if (_isPortuguese(text)) return 'pt';
    if (_isRussian(text)) return 'ru';
    if (_isChinese(text)) return 'zh';
    if (_isJapanese(text)) return 'ja';
    if (_isKorean(text)) return 'ko';
    if (_isArabic(text)) return 'ar';
    if (_isHindi(text)) return 'hi';
    if (_isMarathi(text)) return 'mr';
    if (_isTamil(text)) return 'ta';
    if (_isGujarati(text)) return 'gu';

    return 'en'; // Default to English
  }

  bool _isEnglish(String text) {
    return RegExp(r'^[a-zA-Z\s.,!?;:\"()-]+$').hasMatch(text);
  }

  bool _isSpanish(String text) {
    return text.contains('ñ') ||
        text.contains('á') ||
        text.contains('é') ||
        text.contains('í') ||
        text.contains('ó') ||
        text.contains('ú');
  }

  bool _isFrench(String text) {
    return text.contains('à') ||
        text.contains('è') ||
        text.contains('é') ||
        text.contains('ç') ||
        text.contains('ù');
  }

  bool _isGerman(String text) {
    return text.contains('ä') ||
        text.contains('ö') ||
        text.contains('ü') ||
        text.contains('ß');
  }

  bool _isItalian(String text) {
    return text.contains('à') ||
        text.contains('è') ||
        text.contains('é') ||
        text.contains('ì') ||
        text.contains('ò') ||
        text.contains('ù');
  }

  bool _isPortuguese(String text) {
    return text.contains('ã') ||
        text.contains('õ') ||
        text.contains('ç') ||
        text.contains('á') ||
        text.contains('é') ||
        text.contains('í') ||
        text.contains('ó') ||
        text.contains('ú');
  }

  bool _isRussian(String text) {
    return RegExp(r'[а-яё]', caseSensitive: false).hasMatch(text);
  }

  bool _isChinese(String text) {
    return RegExp(r'[\u4e00-\u9fff]').hasMatch(text);
  }

  bool _isJapanese(String text) {
    return RegExp(r'[\u3040-\u309f\u30a0-\u30ff]').hasMatch(text);
  }

  bool _isKorean(String text) {
    return RegExp(r'[\uac00-\ud7af]').hasMatch(text);
  }

  bool _isArabic(String text) {
    return RegExp(r'[\u0600-\u06ff]').hasMatch(text);
  }

  bool _isHindi(String text) {
    return RegExp(r'[\u0900-\u097f]').hasMatch(text);
  }

  bool _isMarathi(String text) {
    // Marathi uses Devanagari script similar to Hindi
    return RegExp(r'[\u0900-\u097f]').hasMatch(text) &&
        (text.contains('म') || text.contains('र') || text.contains('ठ'));
  }

  bool _isTamil(String text) {
    return RegExp(r'[\u0b80-\u0bff]').hasMatch(text);
  }

  bool _isGujarati(String text) {
    return RegExp(r'[\u0a80-\u0aff]').hasMatch(text);
  }

  String _getLanguageName(String code) {
    final languages = getAvailableLanguages();
    final language = languages.firstWhereOrNull((lang) => lang['code'] == code);
    return language?['name'] ?? code.toUpperCase();
  }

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
      {'code': 'mr', 'name': 'मराठी', 'flag': '🇮🇳'},
      {'code': 'ta', 'name': 'தமிழ்', 'flag': '🇮🇳'},
      {'code': 'gu', 'name': 'ગુજરાતી', 'flag': '🇮🇳'},
    ];
  }

  // Clear translation cache
  void clearCache() {
    _translationCache.clear();
  }

  // Get cache size
  int get cacheSize => _translationCache.length;

  // Check if text is cached
  bool isCached(String text, {String? targetLanguage}) {
    final targetLang = targetLanguage ?? _currentLanguage.value;
    final cacheKey = '${text}_$targetLang';
    return _translationCache.containsKey(cacheKey);
  }
}
