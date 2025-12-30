import 'package:mobile_app_product/models/auth_result.dart';
import 'package:mobile_app_product/repositories/auth/auth_services.dart';

class AuthRepository {
  AuthRepository({required AuthServices remoteAuthServices})
      : _remoteAuthServices = remoteAuthServices;

  final AuthServices _remoteAuthServices;

  Future<AuthResult> login({
    required String email,
    required String password,
  }) async {
    return await _remoteAuthServices.login(email: email, password: password);
  }
}
