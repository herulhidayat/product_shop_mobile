import 'dart:convert';

import 'package:mobile_app_product/models/auth_result.dart';
import 'package:mobile_app_product/models/user_model.dart';
import 'package:mobile_app_product/repositories/auth/auth_services.dart';
import 'package:mobile_app_product/services/api_client.dart';

class RemoteAuthServices implements AuthServices {
  RemoteAuthServices({required ApiClient apiClient}) : _apiClient = apiClient;

  final ApiClient _apiClient;

  @override
  Future<AuthResult> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _apiClient.postResponse(
        '/auth/login',
        body: jsonEncode(<String, dynamic>{
          'email': email,
          'password': password,
        }),
      );

      if (!_isSuccessStatus(response.statusCode)) {
        throw Exception(
          'Failed to login. Status code: ${response.statusCode}.',
        );
      }

      final decoded = jsonDecode(response.body);
      if (decoded is! Map<String, dynamic>) {
        throw const FormatException('Unexpected response body.');
      }

      final accessToken = decoded['access_token']?.toString();
      if (accessToken == null || accessToken.isEmpty) {
        throw const FormatException('Access token missing in response.');
      }

      final tokenType = decoded['token_type']?.toString() ?? 'bearer';
      final payload = _decodeJwtPayload(accessToken);

      final userId = payload['sub']?.toString() ?? email;
      final userName =
          payload['name']?.toString() ?? payload['email']?.toString() ?? email;
      final userEmail = payload['email']?.toString() ?? email;
      final userPhone = payload['phone']?.toString();

      final user = UserModel(
        id: userId,
        name: userName,
        email: userEmail,
        phone: userPhone,
      );

      return AuthResult(
        user: user,
        accessToken: accessToken,
        tokenType: tokenType,
      );
    } on FormatException {
      rethrow;
    } catch (error) {
      throw Exception('Failed to login: $error');
    }
  }

  Map<String, dynamic> _decodeJwtPayload(String token) {
    final parts = token.split('.');
    if (parts.length != 3) {
      return <String, dynamic>{};
    }

    try {
      final normalized = base64Url.normalize(parts[1]);
      final payloadString =
          utf8.decode(base64Url.decode(normalized), allowMalformed: true);
      final decoded = jsonDecode(payloadString);
      if (decoded is Map<String, dynamic>) {
        return decoded;
      }
    } catch (_) {
      // Ignore decoding issues and fallback to empty payload.
    }
    return <String, dynamic>{};
  }

  bool _isSuccessStatus(int statusCode) {
    return statusCode >= 200 && statusCode < 300;
  }
}
