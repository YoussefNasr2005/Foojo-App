import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  static const FlutterSecureStorage _storage = FlutterSecureStorage();

  // static const String _tokenKey = 'token';
  static const String _emailKey = 'email';
  static const String _passwordKey = 'password';
  static const String _nameKey = 'name';

  static Future<void> saveUser({
    required String name,
    required String email,
    required String password,
  }) async {
    await _storage.write(key: _nameKey, value: name);
    await _storage.write(key: _emailKey, value: email);
    await _storage.write(key: _passwordKey, value: password);
  }

  static Future<String?> getName() async {
    return await _storage.read(key: _nameKey);
  }

  static Future<String?> getEmail() async {
    return await _storage.read(key: _emailKey);
  }

  static Future<String?> getPassword() async {
    return await _storage.read(key: _passwordKey);
  }

  static Future<void> clearUser() async {
    await _storage.delete(key: _nameKey);
    await _storage.delete(key: _emailKey);
    await _storage.delete(key: _passwordKey);
    // await _storage.delete(key: _tokenKey);
  }

  static Future<UserModel?> getUserModel() async {
    final name = await getName();
    final email = await getEmail();
    final password = await getPassword();

    if (name == null || email == null || password == null) return null;

    return UserModel(name: name, email: email, pass: password);
  }
}

class UserModel {
  final String name;
  final String email;
  final String pass;

  UserModel({required this.name, required this.email, required this.pass});
}
