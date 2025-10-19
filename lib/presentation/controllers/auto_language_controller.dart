import 'package:get/get.dart';
import '../../core/services/auto_translation_service.dart';

class AutoLanguageController extends GetxController {
  final AutoTranslationService _translationService = AutoTranslationService.to;

  final RxBool _isLoading = false.obs;
  final RxString _currentLanguage = 'en'.obs;
  final RxInt _cacheSize = 0.obs;

  bool get isLoading => _isLoading.value;
  String get currentLanguage => _currentLanguage.value;
  int get cacheSize => _cacheSize.value;

  @override
  void onInit() {
    super.onInit();
    _currentLanguage.value = _translationService.currentLanguage;
    _updateCacheSize();
  }

  Future<void> changeLanguage(String languageCode) async {
    try {
      _isLoading.value = true;
      await _translationService.changeLanguage(languageCode);
      _currentLanguage.value = _translationService.currentLanguage;
      _updateCacheSize();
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

  Future<String> translateText(String text, {String? targetLanguage}) async {
    if (text.isEmpty) return text;

    try {
      _isLoading.value = true;
      final translatedText = await _translationService.translateText(
        text,
        targetLanguage: targetLanguage,
      );
      _updateCacheSize();
      return translatedText;
    } catch (e) {
      print('Translation error: $e');
      return text; // Return original text on error
    } finally {
      _isLoading.value = false;
    }
  }

  void _updateCacheSize() {
    _cacheSize.value = _translationService.cacheSize;
  }

  List<Map<String, String>> getAvailableLanguages() {
    return _translationService.getAvailableLanguages();
  }

  void clearCache() {
    _translationService.clearCache();
    _updateCacheSize();
    Get.snackbar(
      'Cache Cleared',
      'Translation cache has been cleared',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }

  bool isCached(String text, {String? targetLanguage}) {
    return _translationService.isCached(text, targetLanguage: targetLanguage);
  }

  String getLanguageName(String code) {
    final languages = getAvailableLanguages();
    final language = languages.firstWhereOrNull((lang) => lang['code'] == code);
    return language?['name'] ?? code.toUpperCase();
  }

  // Get current language info
  Map<String, String> getCurrentLanguageInfo() {
    final languages = getAvailableLanguages();
    final currentLang = languages.firstWhereOrNull(
      (lang) => lang['code'] == _currentLanguage.value,
    );
    return currentLang ?? {'code': 'en', 'name': 'English', 'flag': '🇺🇸'};
  }
}
