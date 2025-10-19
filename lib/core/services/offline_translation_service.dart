import 'package:get/get.dart';
import '../../data/shared_preferences/local_storage_functions.dart';
import '../../data/shared_preferences/storage_key.dart';

class OfflineTranslationService extends GetxService {
  static OfflineTranslationService get to => Get.find();

  // Basic offline translations for common words/phrases
  final Map<String, Map<String, String>> _offlineTranslations = {
    'en': {
      'welcome': 'Welcome',
      'login': 'Login',
      'signup': 'Sign Up',
      'email': 'Email',
      'password': 'Password',
      'home': 'Home',
      'profile': 'Profile',
      'settings': 'Settings',
      'logout': 'Logout',
      'save': 'Save',
      'cancel': 'Cancel',
      'delete': 'Delete',
      'edit': 'Edit',
      'search': 'Search',
      'loading': 'Loading...',
      'error': 'Error',
      'success': 'Success',
      'yes': 'Yes',
      'no': 'No',
      'ok': 'OK',
      'back': 'Back',
      'next': 'Next',
      'previous': 'Previous',
      'done': 'Done',
      'continue': 'Continue',
      'skip': 'Skip',
      'finish': 'Finish',
      'close': 'Close',
      'open': 'Open',
      'send': 'Send',
      'receive': 'Receive',
      'upload': 'Upload',
      'download': 'Download',
      'share': 'Share',
      'copy': 'Copy',
      'paste': 'Paste',
      'cut': 'Cut',
      'select': 'Select',
      'selectAll': 'Select All',
      'clear': 'Clear',
      'refresh': 'Refresh',
      'update': 'Update',
      'create': 'Create',
      'read': 'Read',
      'write': 'Write',
      'view': 'View',
      'show': 'Show',
      'hide': 'Hide',
      'showAll': 'Show All',
      'hideAll': 'Hide All',
      'expand': 'Expand',
      'collapse': 'Collapse',
      'minimize': 'Minimize',
      'maximize': 'Maximize',
      'restore': 'Restore',
      'reset': 'Reset',
      'restart': 'Restart',
      'start': 'Start',
      'stop': 'Stop',
      'pause': 'Pause',
      'resume': 'Resume',
      'play': 'Play',
      'record': 'Record',
    },
    'es': {
      'welcome': 'Bienvenido',
      'login': 'Iniciar Sesión',
      'signup': 'Registrarse',
      'email': 'Correo Electrónico',
      'password': 'Contraseña',
      'home': 'Inicio',
      'profile': 'Perfil',
      'settings': 'Configuración',
      'logout': 'Cerrar Sesión',
      'save': 'Guardar',
      'cancel': 'Cancelar',
      'delete': 'Eliminar',
      'edit': 'Editar',
      'search': 'Buscar',
      'loading': 'Cargando...',
      'error': 'Error',
      'success': 'Éxito',
      'yes': 'Sí',
      'no': 'No',
      'ok': 'OK',
      'back': 'Atrás',
      'next': 'Siguiente',
      'previous': 'Anterior',
      'done': 'Hecho',
      'continue': 'Continuar',
      'skip': 'Omitir',
      'finish': 'Finalizar',
      'close': 'Cerrar',
      'open': 'Abrir',
      'send': 'Enviar',
      'receive': 'Recibir',
      'upload': 'Subir',
      'download': 'Descargar',
      'share': 'Compartir',
      'copy': 'Copiar',
      'paste': 'Pegar',
      'cut': 'Cortar',
      'select': 'Seleccionar',
      'selectAll': 'Seleccionar Todo',
      'clear': 'Limpiar',
      'refresh': 'Actualizar',
      'update': 'Actualizar',
      'create': 'Crear',
      'read': 'Leer',
      'write': 'Escribir',
      'view': 'Ver',
      'show': 'Mostrar',
      'hide': 'Ocultar',
      'showAll': 'Mostrar Todo',
      'hideAll': 'Ocultar Todo',
      'expand': 'Expandir',
      'collapse': 'Contraer',
      'minimize': 'Minimizar',
      'maximize': 'Maximizar',
      'restore': 'Restaurar',
      'reset': 'Restablecer',
      'restart': 'Reiniciar',
      'start': 'Iniciar',
      'stop': 'Detener',
      'pause': 'Pausar',
      'resume': 'Reanudar',
      'play': 'Reproducir',
      'record': 'Grabar',
    },
    'fr': {
      'welcome': 'Bienvenue',
      'login': 'Connexion',
      'signup': 'S\'inscrire',
      'email': 'Email',
      'password': 'Mot de passe',
      'home': 'Accueil',
      'profile': 'Profil',
      'settings': 'Paramètres',
      'logout': 'Déconnexion',
      'save': 'Sauvegarder',
      'cancel': 'Annuler',
      'delete': 'Supprimer',
      'edit': 'Modifier',
      'search': 'Rechercher',
      'loading': 'Chargement...',
      'error': 'Erreur',
      'success': 'Succès',
      'yes': 'Oui',
      'no': 'Non',
      'ok': 'OK',
      'back': 'Retour',
      'next': 'Suivant',
      'previous': 'Précédent',
      'done': 'Terminé',
      'continue': 'Continuer',
      'skip': 'Ignorer',
      'finish': 'Terminer',
      'close': 'Fermer',
      'open': 'Ouvrir',
      'send': 'Envoyer',
      'receive': 'Recevoir',
      'upload': 'Télécharger',
      'download': 'Télécharger',
      'share': 'Partager',
      'copy': 'Copier',
      'paste': 'Coller',
      'cut': 'Couper',
      'select': 'Sélectionner',
      'selectAll': 'Tout sélectionner',
      'clear': 'Effacer',
      'refresh': 'Actualiser',
      'update': 'Mettre à jour',
      'create': 'Créer',
      'read': 'Lire',
      'write': 'Écrire',
      'view': 'Voir',
      'show': 'Afficher',
      'hide': 'Masquer',
      'showAll': 'Tout afficher',
      'hideAll': 'Tout masquer',
      'expand': 'Développer',
      'collapse': 'Réduire',
      'minimize': 'Minimiser',
      'maximize': 'Maximiser',
      'restore': 'Restaurer',
      'reset': 'Réinitialiser',
      'restart': 'Redémarrer',
      'start': 'Démarrer',
      'stop': 'Arrêter',
      'pause': 'Pause',
      'resume': 'Reprendre',
      'play': 'Lire',
      'record': 'Enregistrer',
    },
    'hi': {
      'welcome': 'स्वागत',
      'login': 'लॉगिन',
      'signup': 'साइन अप',
      'email': 'ईमेल',
      'password': 'पासवर्ड',
      'home': 'होम',
      'profile': 'प्रोफाइल',
      'settings': 'सेटिंग्स',
      'logout': 'लॉग आउट',
      'save': 'सेव',
      'cancel': 'कैंसिल',
      'delete': 'डिलीट',
      'edit': 'एडिट',
      'search': 'सर्च',
      'loading': 'लोडिंग...',
      'error': 'एरर',
      'success': 'सक्सेस',
      'yes': 'हाँ',
      'no': 'नहीं',
      'ok': 'ओके',
      'back': 'बैक',
      'next': 'नेक्स्ट',
      'previous': 'पिछला',
      'done': 'डन',
      'continue': 'कंटिन्यू',
      'skip': 'स्किप',
      'finish': 'फिनिश',
      'close': 'क्लोज',
      'open': 'ओपन',
      'send': 'सेंड',
      'receive': 'रिसीव',
      'upload': 'अपलोड',
      'download': 'डाउनलोड',
      'share': 'शेयर',
      'copy': 'कॉपी',
      'paste': 'पेस्ट',
      'cut': 'कट',
      'select': 'सेलेक्ट',
      'selectAll': 'सभी सेलेक्ट',
      'clear': 'क्लियर',
      'refresh': 'रिफ्रेश',
      'update': 'अपडेट',
      'create': 'क्रिएट',
      'read': 'रीड',
      'write': 'राइट',
      'view': 'व्यू',
      'show': 'शो',
      'hide': 'हाइड',
      'showAll': 'सभी शो',
      'hideAll': 'सभी हाइड',
      'expand': 'एक्सपैंड',
      'collapse': 'कॉलैप्स',
      'minimize': 'मिनिमाइज',
      'maximize': 'मैक्सिमाइज',
      'restore': 'रिस्टोर',
      'reset': 'रिसेट',
      'restart': 'रिस्टार्ट',
      'start': 'स्टार्ट',
      'stop': 'स्टॉप',
      'pause': 'पॉज',
      'resume': 'रिज्यूम',
      'play': 'प्ले',
      'record': 'रिकॉर्ड',
    },
    'mr': {
      'welcome': 'स्वागत',
      'login': 'लॉगिन',
      'signup': 'साइन अप',
      'email': 'ईमेल',
      'password': 'पासवर्ड',
      'home': 'होम',
      'profile': 'प्रोफाइल',
      'settings': 'सेटिंग्स',
      'logout': 'लॉग आउट',
      'save': 'सेव',
      'cancel': 'कॅन्सेल',
      'delete': 'डिलीट',
      'edit': 'एडिट',
      'search': 'सर्च',
      'loading': 'लोडिंग...',
      'error': 'एरर',
      'success': 'सक्सेस',
      'yes': 'हो',
      'no': 'नाही',
      'ok': 'ओके',
      'back': 'बॅक',
      'next': 'नेक्स्ट',
      'previous': 'मागील',
      'done': 'डन',
      'continue': 'कंटिन्यू',
      'skip': 'स्किप',
      'finish': 'फिनिश',
      'close': 'क्लोज',
      'open': 'ओपन',
      'send': 'सेंड',
      'receive': 'रिसीव',
      'upload': 'अपलोड',
      'download': 'डाउनलोड',
      'share': 'शेयर',
      'copy': 'कॉपी',
      'paste': 'पेस्ट',
      'cut': 'कट',
      'select': 'सेलेक्ट',
      'selectAll': 'सर्व सेलेक्ट',
      'clear': 'क्लियर',
      'refresh': 'रिफ्रेश',
      'update': 'अपडेट',
      'create': 'क्रिएट',
      'read': 'रीड',
      'write': 'राइट',
      'view': 'व्यू',
      'show': 'शो',
      'hide': 'हाइड',
      'showAll': 'सर्व शो',
      'hideAll': 'सर्व हाइड',
      'expand': 'एक्सपैंड',
      'collapse': 'कॉलैप्स',
      'minimize': 'मिनिमाइज',
      'maximize': 'मैक्सिमाइज',
      'restore': 'रिस्टोर',
      'reset': 'रिसेट',
      'restart': 'रिस्टार्ट',
      'start': 'स्टार्ट',
      'stop': 'स्टॉप',
      'pause': 'पॉज',
      'resume': 'रिज्यूम',
      'play': 'प्ले',
      'record': 'रिकॉर्ड',
    },
    'ta': {
      'welcome': 'வரவேற்கிறோம்',
      'login': 'உள்நுழை',
      'signup': 'பதிவு',
      'email': 'மின்னஞ்சல்',
      'password': 'கடவுச்சொல்',
      'home': 'வீடு',
      'profile': 'சுயவிவரம்',
      'settings': 'அமைப்புகள்',
      'logout': 'வெளியேறு',
      'save': 'சேமி',
      'cancel': 'ரத்து',
      'delete': 'நீக்கு',
      'edit': 'திருத்து',
      'search': 'தேடு',
      'loading': 'ஏற்றுகிறது...',
      'error': 'பிழை',
      'success': 'வெற்றி',
      'yes': 'ஆம்',
      'no': 'இல்லை',
      'ok': 'சரி',
      'back': 'பின்',
      'next': 'அடுத்து',
      'previous': 'முந்தைய',
      'done': 'முடிந்தது',
      'continue': 'தொடர்',
      'skip': 'தவிர்',
      'finish': 'முடி',
      'close': 'மூடு',
      'open': 'திற',
      'send': 'அனுப்பு',
      'receive': 'பெறு',
      'upload': 'பதிவேற்று',
      'download': 'பதிவிறக்கு',
      'share': 'பகிர்',
      'copy': 'நகலெடு',
      'paste': 'ஒட்டு',
      'cut': 'வெட்டு',
      'select': 'தேர்ந்தெடு',
      'selectAll': 'அனைத்தையும் தேர்ந்தெடு',
      'clear': 'அழி',
      'refresh': 'புதுப்பி',
      'update': 'புதுப்பி',
      'create': 'உருவாக்கு',
      'read': 'படி',
      'write': 'எழுது',
      'view': 'காண்க',
      'show': 'காட்டு',
      'hide': 'மறை',
      'showAll': 'அனைத்தையும் காட்டு',
      'hideAll': 'அனைத்தையும் மறை',
      'expand': 'விரிவாக்கு',
      'collapse': 'சுருக்கு',
      'minimize': 'குறை',
      'maximize': 'அதிகரி',
      'restore': 'மீட்டமை',
      'reset': 'மீட்டமை',
      'restart': 'மீண்டும் தொடங்கு',
      'start': 'தொடங்கு',
      'stop': 'நிறுத்து',
      'pause': 'இடைநிறுத்து',
      'resume': 'தொடர்',
      'play': 'இயக்கு',
      'record': 'பதிவு',
    },
    'gu': {
      'welcome': 'સ્વાગત',
      'login': 'લોગ ઇન',
      'signup': 'સાઇન અપ',
      'email': 'ઇમેઇલ',
      'password': 'પાસવર્ડ',
      'home': 'ઘર',
      'profile': 'પ્રોફાઇલ',
      'settings': 'સેટિંગ્સ',
      'logout': 'લોગ આઉટ',
      'save': 'સેવ',
      'cancel': 'રદ કરો',
      'delete': 'ડિલીટ',
      'edit': 'એડિટ',
      'search': 'શોધ',
      'loading': 'લોડિંગ...',
      'error': 'એરર',
      'success': 'સક્સેસ',
      'yes': 'હા',
      'no': 'ના',
      'ok': 'ઓકે',
      'back': 'બેક',
      'next': 'નેક્સ્ટ',
      'previous': 'પહેલાનું',
      'done': 'ડન',
      'continue': 'કંટિન્યુ',
      'skip': 'સ્કિપ',
      'finish': 'ફિનિશ',
      'close': 'ક્લોઝ',
      'open': 'ઓપન',
      'send': 'સેન્ડ',
      'receive': 'રિસીવ',
      'upload': 'અપલોડ',
      'download': 'ડાઉનલોડ',
      'share': 'શેર',
      'copy': 'કોપી',
      'paste': 'પેસ્ટ',
      'cut': 'કટ',
      'select': 'સેલેક્ટ',
      'selectAll': 'બધા સેલેક્ટ',
      'clear': 'ક્લિયર',
      'refresh': 'રિફ્રેશ',
      'update': 'અપડેટ',
      'create': 'ક્રિએટ',
      'read': 'રીડ',
      'write': 'રાઇટ',
      'view': 'વ્યૂ',
      'show': 'શો',
      'hide': 'હાઇડ',
      'showAll': 'બધા શો',
      'hideAll': 'બધા હાઇડ',
      'expand': 'એક્સપાન્ડ',
      'collapse': 'કોલેપ્સ',
      'minimize': 'મિનિમાઇઝ',
      'maximize': 'મેક્સિમાઇઝ',
      'restore': 'રિસ્ટોર',
      'reset': 'રિસેટ',
      'restart': 'રિસ્ટાર્ટ',
      'start': 'સ્ટાર્ટ',
      'stop': 'સ્ટોપ',
      'pause': 'પોઝ',
      'resume': 'રિઝ્યુમ',
      'play': 'પ્લે',
      'record': 'રેકોર્ડ',
    },
  };

  final RxString _currentLanguage = 'en'.obs;
  final RxBool _isOfflineMode = false.obs;

  String get currentLanguage => _currentLanguage.value;
  bool get isOfflineMode => _isOfflineMode.value;

  @override
  Future<void> onInit() async {
    super.onInit();
    await _loadSavedLanguage();
  }

  Future<void> _loadSavedLanguage() async {
    try {
      final savedLanguage = await getDataFromLocalStorage(
            prefKey: StorageKey.offlineTranslationLanguage,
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
        // Save language preference
        await setDataToLocalStorage(
          prefKey: StorageKey.offlineTranslationLanguage,
          dataType: StorageKey.stringType,
          stringData: languageCode,
        );

        _currentLanguage.value = languageCode;

        Get.snackbar(
          'Language Changed',
          'Language changed to ${_getLanguageName(languageCode)} (Offline Mode)',
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 2),
        );
      } catch (e) {
        Get.snackbar(
          'Error',
          'Failed to change language: $e',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    }
  }

  String translateText(String text, {String? targetLanguage}) {
    if (text.isEmpty) return text;

    final targetLang = targetLanguage ?? _currentLanguage.value;

    // Return original text if already in target language
    if (targetLang == 'en') {
      return text;
    }

    // Try to find exact match first
    final translations = _offlineTranslations[targetLang];
    if (translations != null && translations.containsKey(text.toLowerCase())) {
      return translations[text.toLowerCase()]!;
    }

    // Try to find partial matches for common words
    final words = text.split(' ');
    final translatedWords = words.map((word) {
      final cleanWord = word.toLowerCase().replaceAll(RegExp(r'[^\w]'), '');
      if (translations != null && translations.containsKey(cleanWord)) {
        return translations[cleanWord]!;
      }
      return word; // Return original word if no translation found
    }).toList();

    return translatedWords.join(' ');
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
      {'code': 'hi', 'name': 'हिन्दी', 'flag': '🇮🇳'},
      {'code': 'mr', 'name': 'मराठी', 'flag': '🇮🇳'},
      {'code': 'ta', 'name': 'தமிழ்', 'flag': '🇮🇳'},
      {'code': 'gu', 'name': 'ગુજરાતી', 'flag': '🇮🇳'},
    ];
  }

  void setOfflineMode(bool isOffline) {
    _isOfflineMode.value = isOffline;
  }

  // Add custom translations
  void addCustomTranslation(String key, String translation,
      {String? language}) {
    final lang = language ?? _currentLanguage.value;
    if (_offlineTranslations[lang] == null) {
      _offlineTranslations[lang] = {};
    }
    _offlineTranslations[lang]![key.toLowerCase()] = translation;
  }

  // Get all available translations for current language
  Map<String, String> getAvailableTranslations() {
    return _offlineTranslations[_currentLanguage.value] ?? {};
  }

  // Check if translation exists
  bool hasTranslation(String text, {String? targetLanguage}) {
    final targetLang = targetLanguage ?? _currentLanguage.value;
    final translations = _offlineTranslations[targetLang];
    if (translations == null) return false;

    return translations.containsKey(text.toLowerCase());
  }
}
