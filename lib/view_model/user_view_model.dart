import 'package:flutter/material.dart';
import 'package:mobile_app_product/models/user_model.dart';
import 'package:mobile_app_product/repositories/user/user_repositories.dart';

class UserViewModel extends ChangeNotifier {
  UserViewModel({required UserRepository userRepository})
      : _userRepository = userRepository;

  final UserRepository _userRepository;

  List<UserModel> listUser = <UserModel>[];

  bool loadingOnGetList = false;
  bool loadingOnCreate = false;
  bool loadingOnUpdate = false;
  bool loadingOnDelete = false;

  int limit = 20;
  bool hasMore = true;

  Future<void> getUserList() async {
    loadingOnGetList = true;
    notifyListeners();
    final result = await _userRepository.fetchUsers(limit: limit, skip: 0);
    if (result.length < limit) {
      hasMore = false;
    }
    listUser = result;
    loadingOnGetList = false;
    notifyListeners();
  }

  Future<void> loadMoreUser() async {
    if (!hasMore || loadingOnGetList) {
      return;
    }
    final result = await _userRepository.fetchUsers(
      limit: limit,
      skip: listUser.length,
    );
    if (result.length < limit) {
      hasMore = false;
    }
    listUser.addAll(result);
    notifyListeners();
  }

  Future<void> refreshUserList() async {
    hasMore = true;
    await getUserList();
  }

  Future<void> addUser(
    UserModel user, {
    required VoidCallback onSuccess,
    required VoidCallback onError,
  }) async {
    loadingOnCreate = true;
    notifyListeners();
    final result = await _userRepository.createUser(user);
    if (result != null) {
      listUser.insert(0, result);
      onSuccess();
    } else {
      onError();
    }
    loadingOnCreate = false;
    notifyListeners();
  }

  Future<void> updateUser(
    UserModel user, {
    required VoidCallback onSuccess,
    required VoidCallback onError,
  }) async {
    loadingOnUpdate = true;
    notifyListeners();
    final result = await _userRepository.updateUser(user);
    if (result != null) {
      final index = listUser.indexWhere((item) => item.id == user.id);
      if (index != -1) {
        listUser[index] = result;
      }
      onSuccess();
    } else {
      onError();
    }
    loadingOnUpdate = false;
    notifyListeners();
  }

  Future<void> deleteUser(
    String id, {
    required VoidCallback onSuccess,
    required VoidCallback onError,
  }) async {
    loadingOnDelete = true;
    notifyListeners();
    final result = await _userRepository.deleteUser(id);
    if (result) {
      listUser.removeWhere((item) => item.id == id);
      onSuccess();
    } else {
      onError();
    }
    loadingOnDelete = false;
    notifyListeners();
  }

  UserModel selectUserEdit(String id) {
    return listUser.singleWhere((item) => item.id == id);
  }
}
