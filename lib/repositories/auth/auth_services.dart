import 'package:mobile_app_product/models/auth_result.dart';

abstract class AuthServices {
  Future<AuthResult> login({
    required String email,
    required String password,
  }) async {
    throw UnimplementedError();
  }
}
