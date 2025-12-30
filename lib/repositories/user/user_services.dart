import 'package:mobile_app_product/models/user_model.dart';

abstract class UserServices {
  Future<List<UserModel>> fetchUsers({
    required int limit,
    required int skip,
  }) async {
    throw UnimplementedError();
  }

  Future<UserModel?> createUser(UserModel user) async {
    throw UnimplementedError();
  }

  Future<UserModel?> updateUser(UserModel user) async {
    throw UnimplementedError();
  }

  Future<bool> deleteUser(String id) async {
    throw UnimplementedError();
  }
}
