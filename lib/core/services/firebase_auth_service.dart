import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:get/get.dart';

class FirebaseAuthService extends GetxService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseDatabase _database = FirebaseDatabase.instanceFor(
    app: FirebaseAuth.instance.app,
    databaseURL:
        'https://bloodcollection-9117d-default-rtdb.asia-southeast1.firebasedatabase.app',
  );

  // Current user stream
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Current user
  User? get currentUser => _auth.currentUser;

  // Sign up with email and password
  Future<UserCredential?> signUp({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String phoneNumber,
    String? profileImagePath,
    String? certificatePath,
    String? identityProofPath,
    String? personImagePath,
  }) async {
    try {
      // Create user with email and password
      final UserCredential userCredential =
          await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final User? user = userCredential.user;
      if (user != null) {
        // Save user data to Firebase Realtime Database
        await _database.ref('users/${user.uid}').set({
          'uid': user.uid,
          'email': email,
          'firstName': firstName,
          'lastName': lastName,
          'phoneNumber': phoneNumber,
          'verified': false, // Admin approval required
          'createdAt': ServerValue.timestamp,
          'updatedAt': ServerValue.timestamp,
          'profileImagePath': profileImagePath,
          'certificatePath': certificatePath,
          'identityProofPath': identityProofPath,
          'personImagePath': personImagePath,
          'fcmToken': null, // Will be set when user logs in
          'isOnline': false,
          'lastSeen': ServerValue.timestamp,
        });

        // Update display name
        await user.updateDisplayName('$firstName $lastName');
      }

      return userCredential;
    } catch (e) {
      throw Exception('Sign up failed: $e');
    }
  }

  // Sign in with email and password
  Future<UserCredential?> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final UserCredential userCredential =
          await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final User? user = userCredential.user;
      if (user != null) {
        // Update user's online status and last seen
        await _database.ref('users/${user.uid}').update({
          'isOnline': true,
          'lastSeen': ServerValue.timestamp,
        });
      }

      return userCredential;
    } catch (e) {
      throw Exception('Sign in failed: $e');
    }
  }

  // Sign out
  Future<void> signOut() async {
    try {
      final User? user = _auth.currentUser;
      if (user != null) {
        // Update user's online status
        await _database.ref('users/${user.uid}').update({
          'isOnline': false,
          'lastSeen': ServerValue.timestamp,
        });
      }

      await _auth.signOut();
    } catch (e) {
      throw Exception('Sign out failed: $e');
    }
  }

  // Reset password
  Future<void> resetPassword({required String email}) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } catch (e) {
      throw Exception('Password reset failed: $e');
    }
  }

  // Get user data from Firebase Realtime Database
  Future<Map<String, dynamic>?> getUserData(String uid) async {
    try {
      final snapshot = await _database.ref('users/$uid').get();
      if (snapshot.exists) {
        final data = snapshot.value as Map<dynamic, dynamic>;
        return Map<String, dynamic>.from(data);
      }
      return null;
    } catch (e) {
      throw Exception('Failed to get user data: $e');
    }
  }

  // Stream user data changes
  Stream<Map<String, dynamic>?> streamUserData(String uid) {
    return _database.ref('users/$uid').onValue.map((event) {
      if (event.snapshot.exists) {
        final data = event.snapshot.value as Map<dynamic, dynamic>;
        return Map<String, dynamic>.from(data);
      }
      return null;
    });
  }

  // Update FCM token
  Future<void> updateFCMToken(String uid, String token) async {
    try {
      await _database.ref('users/$uid').update({
        'fcmToken': token,
        'updatedAt': ServerValue.timestamp,
      });
    } catch (e) {
      throw Exception('Failed to update FCM token: $e');
    }
  }

  // Check if user is verified
  Future<bool> isUserVerified(String uid) async {
    try {
      final userData = await getUserData(uid);
      return userData?['verified'] ?? false;
    } catch (e) {
      return false;
    }
  }

  // Update user verification status (Admin only)
  Future<void> updateUserVerification(String uid, bool verified) async {
    try {
      await _database.ref('users/$uid').update({
        'verified': verified,
        'updatedAt': ServerValue.timestamp,
      });
    } catch (e) {
      throw Exception('Failed to update verification status: $e');
    }
  }
}
