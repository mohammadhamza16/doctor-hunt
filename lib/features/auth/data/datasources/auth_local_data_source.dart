import 'package:hive/hive.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';

abstract class AuthLocalDataSource {
  Future<void> cacheUser(UserModel user);
  Future<UserModel?> getCachedUser();
  Future<void> clearCache();
  Future<bool> isUserLoggedIn();
  Future<void> saveAuthToken(String token);
  Future<String?> getAuthToken();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final Box box;
  final SharedPreferences sharedPreferences;

  static const String _userKey = 'cached_user';
  static const String _tokenKey = 'auth_token';
  static const String _isLoggedInKey = 'is_logged_in';

  AuthLocalDataSourceImpl(this.box, this.sharedPreferences);

  @override
  Future<void> cacheUser(UserModel user) async {
    await box.put(_userKey, user.toJson());
    await sharedPreferences.setBool(_isLoggedInKey, true);
  }

  @override
  Future<UserModel?> getCachedUser() async {
    final userData = box.get(_userKey);
    if (userData != null) {
      return UserModel.fromJson(Map<String, dynamic>.from(userData));
    }
    return null;
  }

  @override
  Future<void> clearCache() async {
    await box.delete(_userKey);
    await sharedPreferences.remove(_tokenKey);
    await sharedPreferences.setBool(_isLoggedInKey, false);
  }

  @override
  Future<bool> isUserLoggedIn() async {
    return sharedPreferences.getBool(_isLoggedInKey) ?? false;
  }

  @override
  Future<void> saveAuthToken(String token) async {
    await sharedPreferences.setString(_tokenKey, token);
  }

  @override
  Future<String?> getAuthToken() async {
    return sharedPreferences.getString(_tokenKey);
  }
}
