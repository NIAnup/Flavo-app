import 'package:dio/dio.dart';
import '../../domain/models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> signUp({
    required String firstName,
    required String lastName,
    required String email,
    required String phoneNumber,
    required String password,
    String? profileImagePath,
    String? certificatePath,
    String? identityProofPath,
    String? personImagePath,
  });

  Future<UserModel> signIn({
    required String email,
    required String password,
  });

  Future<void> signOut();

  Future<UserModel?> getCurrentUser();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio dio;

  AuthRemoteDataSourceImpl({required this.dio});

  @override
  Future<UserModel> signUp({
    required String firstName,
    required String lastName,
    required String email,
    required String phoneNumber,
    required String password,
    String? profileImagePath,
    String? certificatePath,
    String? identityProofPath,
    String? personImagePath,
  }) async {
    try {
      // Create FormData for multipart request
      final formData = FormData.fromMap({
        'firstName': firstName,
        'lastName': lastName,
        'email': email,
        'phoneNumber': phoneNumber,
        'password': password,
        if (profileImagePath != null)
          'profileImage': await MultipartFile.fromFile(profileImagePath),
        if (certificatePath != null)
          'certificate': await MultipartFile.fromFile(certificatePath),
        if (identityProofPath != null)
          'identityProof': await MultipartFile.fromFile(identityProofPath),
        if (personImagePath != null)
          'personImage': await MultipartFile.fromFile(personImagePath),
      });

      final response = await dio.post('/auth/signup', data: formData);
      
      if (response.statusCode == 200 || response.statusCode == 201) {
        return UserModel.fromJson(response.data['user']);
      } else {
        throw Exception('Sign up failed: ${response.data['message']}');
      }
    } catch (e) {
      throw Exception('Sign up failed: $e');
    }
  }

  @override
  Future<UserModel> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final response = await dio.post('/auth/signin', data: {
        'email': email,
        'password': password,
      });

      if (response.statusCode == 200) {
        return UserModel.fromJson(response.data['user']);
      } else {
        throw Exception('Sign in failed: ${response.data['message']}');
      }
    } catch (e) {
      throw Exception('Sign in failed: $e');
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await dio.post('/auth/signout');
    } catch (e) {
      throw Exception('Sign out failed: $e');
    }
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    try {
      final response = await dio.get('/auth/me');
      
      if (response.statusCode == 200) {
        return UserModel.fromJson(response.data['user']);
      }
      return null;
    } catch (e) {
      return null;
    }
  }
}
