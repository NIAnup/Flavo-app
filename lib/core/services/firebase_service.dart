import 'dart:async';
import 'package:firebase_database/firebase_database.dart';
import 'package:get/get.dart';

class FirebaseService extends GetxService {
  static FirebaseService get to => Get.find();

  DatabaseReference? _database;
  bool _isInitialized = false;

  @override
  void onInit() {
    super.onInit();
    // Don't initialize immediately - wait until Firebase is ready
  }

  /// Initialize Firebase Database
  void _initializeDatabase() {
    // Firebase commented out
    // try {
    //   _database = FirebaseDatabase.instance.ref();
    //   _isInitialized = true;
    //   print('Firebase Database initialized successfully');
    // } catch (e) {
    //   print('Firebase Database initialization error: $e');
    //   _isInitialized = false;
    // }
    _isInitialized = false;
    print('Firebase Database initialization disabled');
  }

  // Firebase commented out
  // /// Ensure Firebase is initialized before use
  // void _ensureInitialized() {
  //   if (!_isInitialized) {
  //     _initializeDatabase();
  //   }
  // }

  /// Check if Firebase is initialized
  bool get isInitialized => _isInitialized && _database != null;

  /// Reinitialize Firebase Database (call this after Firebase.initializeApp())
  void reinitialize() {
    _initializeDatabase();
  }

  /// Get data from Firebase Realtime Database
  /// Returns the data at the specified path
  Future<dynamic> get(String path) async {
    // Firebase commented out
    // _ensureInitialized();
    // if (!isInitialized) {
    //   print('Firebase not initialized');
    //   return null;
    // }
    // try {
    //   final snapshot = await _database!.child(path).get();
    //   return snapshot.value;
    // } catch (e) {
    //   print('Firebase get error: $e');
    //   return null;
    // }
    print('Firebase get disabled for path: $path');
    return null;
  }

  /// Add new data to Firebase Realtime Database
  /// Returns the new key generated
  Future<String?> add(String path, Map<String, dynamic> payload) async {
    // Firebase commented out
    // _ensureInitialized();
    // if (!isInitialized) {
    //   print('Firebase not initialized');
    //   return null;
    // }
    // try {
    //   final newRef = _database!.child(path).push();
    //   await newRef.set(payload);
    //   return newRef.key;
    // } catch (e) {
    //   print('Firebase add error: $e');
    //   return null;
    // }
    print('Firebase add disabled for path: $path');
    return 'mock-key-${DateTime.now().millisecondsSinceEpoch}';
  }

  /// Add data with custom key to Firebase Realtime Database
  /// Returns the key used
  Future<String?> addWithKey(
      String path, String key, Map<String, dynamic> payload) async {
    // Firebase commented out
    // _ensureInitialized();
    // if (!isInitialized) {
    //   print('Firebase not initialized');
    //   return null;
    // }
    // try {
    //   await _database!.child(path).child(key).set(payload);
    //   return key;
    // } catch (e) {
    //   print('Firebase addWithKey error: $e');
    //   return null;
    // }
    print('Firebase addWithKey disabled for path: $path, key: $key');
    return key;
  }

  /// Update data in Firebase Realtime Database
  /// Returns true if successful
  Future<bool> update(String path, Map<String, dynamic> payload) async {
    // Firebase commented out
    // _ensureInitialized();
    // if (!isInitialized) {
    //   print('Firebase not initialized');
    //   return false;
    // }
    // try {
    //   await _database!.child(path).update(payload);
    //   return true;
    // } catch (e) {
    //   print('Firebase update error: $e');
    //   return false;
    // }
    print('Firebase update disabled for path: $path');
    return true; // Mock success
  }

  /// Delete data from Firebase Realtime Database
  /// Returns true if successful
  Future<bool> delete(String path) async {
    // Firebase commented out
    // _ensureInitialized();
    // if (!isInitialized) {
    //   print('Firebase not initialized');
    //   return false;
    // }
    // try {
    //   await _database!.child(path).remove();
    //   return true;
    // } catch (e) {
    //   print('Firebase delete error: $e');
    //   return false;
    // }
    print('Firebase delete disabled for path: $path');
    return true; // Mock success
  }

  /// Listen to real-time changes in Firebase Realtime Database
  /// Returns a StreamSubscription that can be cancelled
  StreamSubscription<DatabaseEvent> onValue(
      String path, Function(DatabaseEvent) callback) {
    // Firebase commented out
    // _ensureInitialized();
    // if (!isInitialized) {
    //   print('Firebase not initialized');
    //   return Stream<DatabaseEvent>.empty().listen((_) {});
    // }
    // return _database!.child(path).onValue.listen(callback);
    print('Firebase onValue disabled for path: $path');
    return Stream<DatabaseEvent>.empty().listen((_) {});
  }

  /// Listen to child changes in Firebase Realtime Database
  /// Returns a StreamSubscription that can be cancelled
  StreamSubscription<DatabaseEvent> onChildAdded(
      String path, Function(DatabaseEvent) callback) {
    // Firebase commented out
    // _ensureInitialized();
    // if (!isInitialized) {
    //   print('Firebase not initialized');
    //   return Stream<DatabaseEvent>.empty().listen((_) {});
    // }
    // return _database!.child(path).onChildAdded.listen(callback);
    print('Firebase onChildAdded disabled for path: $path');
    return Stream<DatabaseEvent>.empty().listen((_) {});
  }

  /// Listen to child updates in Firebase Realtime Database
  /// Returns a StreamSubscription that can be cancelled
  StreamSubscription<DatabaseEvent> onChildChanged(
      String path, Function(DatabaseEvent) callback) {
    // Firebase commented out
    // _ensureInitialized();
    // if (!isInitialized) {
    //   print('Firebase not initialized');
    //   return Stream<DatabaseEvent>.empty().listen((_) {});
    // }
    // return _database!.child(path).onChildChanged.listen(callback);
    print('Firebase onChildChanged disabled for path: $path');
    return Stream<DatabaseEvent>.empty().listen((_) {});
  }

  /// Listen to child removals in Firebase Realtime Database
  /// Returns a StreamSubscription that can be cancelled
  StreamSubscription<DatabaseEvent> onChildRemoved(
      String path, Function(DatabaseEvent) callback) {
    // Firebase commented out
    // _ensureInitialized();
    // if (!isInitialized) {
    //   print('Firebase not initialized');
    //   return Stream<DatabaseEvent>.empty().listen((_) {});
    // }
    // return _database!.child(path).onChildRemoved.listen(callback);
    print('Firebase onChildRemoved disabled for path: $path');
    return Stream<DatabaseEvent>.empty().listen((_) {});
  }

  /// Set data with custom priority
  Future<bool> setWithPriority(
      String path, dynamic value, dynamic priority) async {
    // Firebase commented out
    // _ensureInitialized();
    // if (!isInitialized) {
    //   print('Firebase not initialized');
    //   return false;
    // }
    // try {
    //   await _database!.child(path).set(value);
    //   return true;
    // } catch (e) {
    //   print('Firebase setWithPriority error: $e');
    //   return false;
    // }
    print('Firebase setWithPriority disabled for path: $path');
    return true; // Mock success
  }

  /// Transaction operation
  Future<bool> runTransaction(String path, TransactionHandler handler) async {
    // Firebase commented out
    // _ensureInitialized();
    // if (!isInitialized) {
    //   print('Firebase not initialized');
    //   return false;
    // }
    // try {
    //   await _database!.child(path).runTransaction(handler);
    //   return true;
    // } catch (e) {
    //   print('Firebase transaction error: $e');
    //   return false;
    // }
    print('Firebase runTransaction disabled for path: $path');
    return true; // Mock success
  }

  /// Get laboratory data from Firebase
  Future<Map<String, dynamic>?> getLaboratoryData(String laboratoryId) async {
    // Firebase commented out - return mock data for now
    print('Firebase disabled, returning mock laboratory data');

    // Mock laboratory data for testing
    return {
      'id': laboratoryId,
      'name': 'Apollo Diagnostics Center',
      'address': 'Apollo Hospital, Noida, Uttar Pradesh',
      'phone': '+91-9876543210',
      'latitude': 28.4595,
      'longitude': 77.0266,
      'rating': 4.5,
      'services': ['Blood Tests', 'Pathology', 'Radiology'],
      'workingHours': '24/7',
      'isAvailable': true,
    };
  }

  /// Get all available laboratories
  Future<List<Map<String, dynamic>>> getAllLaboratories() async {
    // Firebase commented out - return mock data for now
    print('Firebase disabled, returning mock laboratories list');

    return [
      {
        'id': 'lab_001',
        'name': 'Apollo Diagnostics Center',
        'address': 'Apollo Hospital, Noida, Uttar Pradesh',
        'phone': '+91-9876543210',
        'latitude': 28.4595,
        'longitude': 77.0266,
        'rating': 4.5,
        'services': ['Blood Tests', 'Pathology', 'Radiology'],
        'workingHours': '24/7',
        'isAvailable': true,
      },
      {
        'id': 'lab_002',
        'name': 'Max Healthcare Lab',
        'address': 'Max Hospital, Gurgaon, Haryana',
        'phone': '+91-9876543211',
        'latitude': 28.5355,
        'longitude': 77.3910,
        'rating': 4.3,
        'services': ['Blood Tests', 'Pathology'],
        'workingHours': '6 AM - 10 PM',
        'isAvailable': true,
      },
      {
        'id': 'lab_003',
        'name': 'Fortis Healthcare Lab',
        'address': 'Fortis Hospital, Delhi',
        'phone': '+91-9876543212',
        'latitude': 28.6139,
        'longitude': 77.2090,
        'rating': 4.7,
        'services': ['Blood Tests', 'Pathology', 'Radiology', 'Cardiology'],
        'workingHours': '24/7',
        'isAvailable': true,
      },
    ];
  }
}
