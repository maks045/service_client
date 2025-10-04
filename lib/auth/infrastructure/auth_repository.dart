import 'package:dio/dio.dart';
import 'package:service_client/auth/domain/model/user_model.dart';
import 'package:service_client/auth/domain/repositories/i_auth_repository.dart';

class AuthRepository implements IAuthRepository {
  final Dio _dio;
  AuthRepository(this._dio);

  @override
  Future<UserModel> getCurrentUser() {
    // TODO: implement getCurrentUser
    throw UnimplementedError();
  }

  @override
  Future<bool> isSignIn() {
    // TODO: implement isSignIn
    throw UnimplementedError();
  }

  @override
  Future<(bool, String)> login(String email, String password) {
    // TODO: implement login
    throw UnimplementedError();
  }

  @override
  Future<void> logout() {
    // TODO: implement logout
    throw UnimplementedError();
  }
}
