import 'package:mobile_app_product/models/user_model.dart';
import 'package:mobile_app_product/repositories/user/user_services.dart';

class UserRepository {
  UserRepository({required UserServices remoteUserServices})
      : _remoteUserServices = remoteUserServices;

  final UserServices _remoteUserServices;

  Future<List<UserModel>> fetchUsers({
    required int limit,
    required int skip,
  }) async {
    return await _remoteUserServices.fetchUsers(limit: limit, skip: skip);
  }

  Future<UserModel?> createUser(UserModel user) async {
    return await _remoteUserServices.createUser(user);
  }

  Future<UserModel?> updateUser(UserModel user) async {
    return await _remoteUserServices.updateUser(user);
  }

  Future<bool> deleteUser(String id) async {
    return await _remoteUserServices.deleteUser(id);
  }
}
