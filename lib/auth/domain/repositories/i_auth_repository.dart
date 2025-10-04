import 'package:service_client/auth/domain/model/user_model.dart';

abstract class IAuthRepository {
  Future<(bool, String)> login(String email, String password);
  Future<void> logout();
  Future<bool> isSignIn();
  Future<UserModel> getCurrentUser();
}
