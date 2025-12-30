import 'package:mobile_app_product/models/user_model.dart';

class AuthResult {
  const AuthResult({
    required this.user,
    required this.accessToken,
    required this.tokenType,
  });

  final UserModel user;
  final String accessToken;
  final String tokenType;
}
