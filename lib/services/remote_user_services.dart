import 'dart:convert';

import 'package:mobile_app_product/models/user_model.dart';
import 'package:mobile_app_product/repositories/user/user_services.dart';
import 'package:mobile_app_product/services/api_client.dart';

class RemoteUserServices implements UserServices {
  RemoteUserServices({required ApiClient apiClient}) : _apiClient = apiClient;

  final ApiClient _apiClient;

  @override
  Future<List<UserModel>> fetchUsers({
    required int limit,
    required int skip,
  }) async {
    try {
      final response = await _apiClient.getResponse(
        '/users?limit=$limit&skip=$skip',
      );
      if (response.statusCode != 200) {
        return <UserModel>[];
      }
      final result = jsonDecode(response.body) as Map<String, dynamic>;
      final users = result['users'] as List<dynamic>? ?? <dynamic>[];
      return users
          .map<UserModel>(
            (dynamic item) => UserModel.fromJson(
              item as Map<String, dynamic>,
            ),
          )
          .toList();
    } catch (_) {
      return <UserModel>[];
    }
  }

  @override
  Future<UserModel?> createUser(UserModel user) async {
    try {
      final response = await _apiClient.postResponse(
        '/users/add',
        body: jsonEncode(user.toJson()),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        final result = jsonDecode(response.body) as Map<String, dynamic>;
        return _parseUserOrFallback(result, user);
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  @override
  Future<UserModel?> updateUser(UserModel user) async {
    try {
      final response = await _apiClient.putResponse(
        '/users/${user.id}',
        body: jsonEncode(user.toJson()),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        final result = jsonDecode(response.body) as Map<String, dynamic>;
        return _parseUserOrFallback(result, user);
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  @override
  Future<bool> deleteUser(String id) async {
    try {
      final response = await _apiClient.deleteResponse('/users/$id');
      return response.statusCode == 200 || response.statusCode == 201;
    } catch (_) {
      return false;
    }
  }

  UserModel _parseUserOrFallback(
    Map<String, dynamic> data,
    UserModel fallback,
  ) {
    try {
      return UserModel.fromJson(data);
    } catch (_) {
      return fallback;
    }
  }
}
