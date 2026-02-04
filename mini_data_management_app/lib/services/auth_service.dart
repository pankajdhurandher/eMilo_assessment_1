
import 'dart:convert';
import 'package:mini_data_management_app/services/storage_service.dart';

class AuthService {
  final StorageService _storage = StorageService();

  Future<bool> register(String email, String password) async {
    try {
      String? existingUsersStr = _storage.getString('users_db');
      Map<String, dynamic> usersMap = {};

      if (existingUsersStr != null) {
        usersMap = jsonDecode(existingUsersStr);
      }

      if (usersMap.containsKey(email)) {
        return false;
      }

      usersMap[email] = password;

      await _storage.setString('users_db', jsonEncode(usersMap));
      return true;
    } catch (e) {
      print('Registration Error: $e');
      return false;
    }
  }

  Future<bool> login(String email, String password) async {
    try {
      String? existingUsersStr = _storage.getString('users_db');
      if (existingUsersStr == null) return false;

      Map<String, dynamic> usersMap = jsonDecode(existingUsersStr);

      if (usersMap.containsKey(email) && usersMap[email] == password) {
        await _storage.setBool('isLoggedIn', true);
        
        await _storage.setString('currentUser', email);
        return true;
      }
      return false;
    } catch (e) {
      print('Login Error: $e');
      return false;
    }
  }

  Future<void> logout() async {
    await _storage.setBool('isLoggedIn', false);
    await _storage.remove('currentUser');
  }

  bool isUserLoggedIn() {
    return _storage.getBool('isLoggedIn');
  }
  
  String? getCurrentUser() {
    return _storage.getString('currentUser');
  }
}
