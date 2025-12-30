import 'package:flutter/material.dart';
import 'package:mobile_app_product/models/auth_result.dart';
import 'package:mobile_app_product/models/user_model.dart';
import 'package:mobile_app_product/repositories/auth/auth_repositories.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthViewModel extends ChangeNotifier {
  AuthViewModel({
    required AuthRepository authRepository,
    required SharedPreferences preferences,
  })  : _authRepository = authRepository,
        _preferences = preferences,
        _token = preferences.getString(_tokenKey),
        _tokenType = preferences.getString(_tokenTypeKey);

  static const String _tokenKey = 'auth_token';
  static const String _tokenTypeKey = 'auth_token_type';

  final AuthRepository _authRepository;
  final SharedPreferences _preferences;

  UserModel? _user;
  String? _token;
  String? _tokenType;
  String? _errorMessage;
  bool _isLoading = false;

  UserModel? get user => _user;
  String? get token => _token;
  String? get tokenType => _tokenType;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _token != null && _token!.isNotEmpty;

  Future<bool> login({
    required String email,
    required String password,
  }) async {
    if (_isLoading) {
      return false;
    }
    _setLoading(true);
    _errorMessage = null;
    notifyListeners();

    try {
      final AuthResult result = await _authRepository.login(
        email: email,
        password: password,
      );

      _user = result.user;
      _token = result.accessToken;
      _tokenType = result.tokenType;
      await _preferences.setString(_tokenKey, result.accessToken);
      await _preferences.setString(_tokenTypeKey, result.tokenType);

      _setLoading(false);
      notifyListeners();
      return true;
    } on Exception catch (error) {
      _errorMessage = error.toString();
      _setLoading(false);
      notifyListeners();
      return false;
    }
  }

  Future<void> logout() async {
    _user = null;
    _token = null;
    _tokenType = null;
    await _preferences.remove(_tokenKey);
    await _preferences.remove(_tokenTypeKey);
    notifyListeners();
  }

  void clearError() {
    if (_errorMessage != null) {
      _errorMessage = null;
      notifyListeners();
    }
  }

  void _setLoading(bool value) {
    _isLoading = value;
  }
}
