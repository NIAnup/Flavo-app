import 'package:get/get.dart';
import '../../core/services/translation_service.dart';
import '../../data/shared_preferences/local_storage_functions.dart';
import '../../data/shared_preferences/storage_key.dart';

class LanguageController extends GetxController {
  final TranslationService _translationService = TranslationService.to;

  final RxString _currentLanguage = 'en'.obs;
  final RxBool _isLoading = false.obs;

  String get currentLanguage => _currentLanguage.value;
  bool get isLoading => _isLoading.value;

  @override
  void onInit() {
    super.onInit();
    _loadSavedLanguage();
  }

  Future<void> _loadSavedLanguage() async {
    try {
      final savedLanguage = await getDataFromLocalStorage(
            prefKey: StorageKey.languageType,
            dataType: StorageKey.stringType,
          ) as String? ??
          'en';
      _currentLanguage.value = savedLanguage;
      await _translationService.changeLanguage(savedLanguage);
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
          prefKey: StorageKey.languageType,
          dataType: StorageKey.stringType,
          stringData: languageCode,
        );

        // Change language in translation service
        await _translationService.changeLanguage(languageCode);

        _currentLanguage.value = languageCode;

        // Show success message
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

  String _getLanguageName(String code) {
    final languages = _translationService.getAvailableLanguages();
    final language = languages.firstWhereOrNull((lang) => lang['code'] == code);
    return language?['name'] ?? code.toUpperCase();
  }

  List<Map<String, String>> getAvailableLanguages() {
    return _translationService.getAvailableLanguages();
  }

  String translate(String key, {Map<String, String>? params}) {
    return _translationService.translate(key, params: params);
  }
}
