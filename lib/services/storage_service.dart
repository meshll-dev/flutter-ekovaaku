import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/user.dart';
import '../config/constants.dart';

class StorageService {
  static final StorageService _instance = StorageService._internal();
  factory StorageService() => _instance;
  StorageService._internal();

  SharedPreferences? _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Session Token
  Future<void> saveSessionToken(String token) async {
    await _prefs?.setString(AppConstants.keySessionToken, token);
  }

  String? getSessionToken() {
    return _prefs?.getString(AppConstants.keySessionToken);
  }

  Future<void> removeSessionToken() async {
    await _prefs?.remove(AppConstants.keySessionToken);
  }

  // User Data
  Future<void> saveUser(User user) async {
    final userJson = jsonEncode(user.toJson());
    await _prefs?.setString(AppConstants.keyUser, userJson);
  }

  User? getUser() {
    final userJson = _prefs?.getString(AppConstants.keyUser);
    if (userJson != null) {
      return User.fromJson(jsonDecode(userJson));
    }
    return null;
  }

  Future<void> removeUser() async {
    await _prefs?.remove(AppConstants.keyUser);
  }

  // Clear all data
  Future<void> clearAll() async {
    await _prefs?.clear();
  }

  // Generic string storage
  Future<void> saveString(String key, String value) async {
    await _prefs?.setString(key, value);
  }

  String? getString(String key) {
    return _prefs?.getString(key);
  }

  Future<void> remove(String key) async {
    await _prefs?.remove(key);
  }
}
