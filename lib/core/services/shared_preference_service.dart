import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class Prefs {
  static const String users = 'users';
  static const String email = 'email';

  Prefs() {
    SharedPreferences.getInstance().then((value) {
      _sharedPreferences = value;
    });
  }

  static SharedPreferences? _sharedPreferences;

  Future<void> init() async {
    _sharedPreferences ??= await SharedPreferences.getInstance();
    print('SharedPreference Initialized');
  }

  String? getString(String key) {
    return _sharedPreferences?.getString(key);
  }

  Future<bool> setString(String key, String value) {
    return _sharedPreferences!.setString(key, value);
  }

  int? getInt(String key) {
    return _sharedPreferences?.getInt(key);
  }

  Future<bool> setInt(String key, int value) {
    return _sharedPreferences!.setInt(key, value);
  }

  bool getBool(String key) {
    return _sharedPreferences?.getBool(key) ?? false;
  }

  Future<bool> setBool(String key, bool value) {
    return _sharedPreferences!.setBool(key, value);
  }

  double? getDouble(String key) {
    return _sharedPreferences?.getDouble(key);
  }

  Future<bool> setDouble(String key, double value) {
    return _sharedPreferences!.setDouble(key, value);
  }

  Future<void> removeKey(String key) {
    return _sharedPreferences!.remove(key);
  }

  ///will clear all the data stored in preference
  void clearPreferencesData() async {
    _sharedPreferences!.clear();
  }

  Future<List<Map<String, String>>> getStoredUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final usersJson = prefs.getString(users);
    if (usersJson != null) {
      List<dynamic> decoded = jsonDecode(usersJson);
      return decoded.map((e) => Map<String, String>.from(e)).toList();
    }
    return [];
  }

  Future<void> saveUsers(List<Map<String, String>> users) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(Prefs.users, jsonEncode(users));
  }
}
