import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';
import '../datasources/auth_local_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<UserEntity> signUp({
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
      final userModel = await remoteDataSource.signUp(
        firstName: firstName,
        lastName: lastName,
        email: email,
        phoneNumber: phoneNumber,
        password: password,
        profileImagePath: profileImagePath,
        certificatePath: certificatePath,
        identityProofPath: identityProofPath,
        personImagePath: personImagePath,
      );

      // Cache user data locally
      await localDataSource.cacheUser(userModel);

      return userModel;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<UserEntity> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final userModel = await remoteDataSource.signIn(
        email: email,
        password: password,
      );

      // Cache user data locally
      await localDataSource.cacheUser(userModel);

      return userModel;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await remoteDataSource.signOut();
      await localDataSource.clearUser();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<UserEntity?> getCurrentUser() async {
    try {
      // Try to get user from local cache first
      final cachedUser = await localDataSource.getCachedUser();
      if (cachedUser != null) {
        return cachedUser;
      }

      // If no cached user, try to get from remote
      final remoteUser = await remoteDataSource.getCurrentUser();
      if (remoteUser != null) {
        await localDataSource.cacheUser(remoteUser);
        return remoteUser;
      }

      return null;
    } catch (e) {
      return null;
    }
  }

  @override
  Future<bool> isSignedIn() async {
    try {
      final cachedUser = await localDataSource.getCachedUser();
      return cachedUser != null;
    } catch (e) {
      return false;
    }
  }
}
