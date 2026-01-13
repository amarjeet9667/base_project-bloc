import 'package:base_bloc/core/data/datasources/local_storage.dart';
import 'package:base_bloc/features/auth/data/model/user_model.dart';

abstract class AuthLocalDataSource {
  Future<void> cacheUser(UserModel user);
  Future<UserModel?> getCachedUser();

  Future<void> saveToken(String token);
  Future<String?> getToken();

  Future<void> saveIsLoggedIn(bool value);
  Future<bool> getIsLoggedIn();

  Future<void> logout();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final LocalStorage localStorage; 

  AuthLocalDataSourceImpl({required this.localStorage}); 

  static const TOKEN_KEY = 'TOKEN';
  static const IS_LOGGED_IN_KEY = 'IS_LOGGED_IN';

  UserModel? _cached;

  // User caching (in-memory for simplicity)
  @override
  Future<void> cacheUser(UserModel user) async {
    _cached = user;
  }

  @override
  Future<UserModel?> getCachedUser() async {
    return _cached;
  }

  // Token and login flag
  @override
  Future<void> saveToken(String token) async {
    await localStorage.setString(TOKEN_KEY, token);
  }

  @override
  Future<String?> getToken() async {
    return localStorage.getString(TOKEN_KEY);
  }

  @override
  Future<void> saveIsLoggedIn(bool value) async {
    await localStorage.setBool(IS_LOGGED_IN_KEY, value);
  }

  @override
  Future<bool> getIsLoggedIn() async {
    return localStorage.getBool(IS_LOGGED_IN_KEY);
  }

  @override
  Future<void> logout() async {
    await localStorage.remove(TOKEN_KEY);
    await localStorage.setBool(IS_LOGGED_IN_KEY, false);
  }
}

