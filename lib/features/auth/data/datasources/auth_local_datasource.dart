import 'package:shared_preferences/shared_preferences.dart';
import 'package:ecommerce_app/core/constants/app_constants.dart';
import 'package:ecommerce_app/core/error/exceptions.dart';

abstract class AuthLocalDataSource {
  Future<void> cacheAuthData({
    required String userId,
    required String email,
    required String role,
  });
  Future<void> clearAuthData();
  Future<bool> isLoggedIn();
  Future<String?> getUserId();
  Future<String?> getUserRole();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {

  AuthLocalDataSourceImpl({required this.sharedPreferences});
  final SharedPreferences sharedPreferences;

  @override
  Future<void> cacheAuthData({
    required String userId,
    required String email,
    required String role,
  }) async {
    try {
      await Future.wait([
        sharedPreferences.setBool(AppConstants.keyIsLoggedIn, true),
        sharedPreferences.setString(AppConstants.keyUserId, userId),
        sharedPreferences.setString(AppConstants.keyUserEmail, email),
        sharedPreferences.setString(AppConstants.keyUserRole, role),
      ]);
    } catch (e) {
      throw CacheException('Failed to cache auth data: $e');
    }
  }

  @override
  Future<void> clearAuthData() async {
    try {
      await sharedPreferences.clear();
    } catch (e) {
      throw CacheException('Failed to clear auth data: $e');
    }
  }

  @override
  Future<bool> isLoggedIn() async {
    try {
      return sharedPreferences.getBool(AppConstants.keyIsLoggedIn) ?? false;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<String?> getUserId() async {
    try {
      return sharedPreferences.getString(AppConstants.keyUserId);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<String?> getUserRole() async {
    try {
      return sharedPreferences.getString(AppConstants.keyUserRole);
    } catch (e) {
      return null;
    }
  }
}