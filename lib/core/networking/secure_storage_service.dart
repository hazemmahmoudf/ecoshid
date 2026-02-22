import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageService {
  SecureStorageService._();
  static final instance = SecureStorageService._();

  static final _storage = const FlutterSecureStorage();

  static const _accessTokenKey = "access_token";

  // Save
  Future<void> saveAccessToken(String token) async {
    await _storage.write(key: _accessTokenKey, value: token);
  }

  // Read
  Future<String?> readAccessToken() async {
    return await _storage.read(key: _accessTokenKey);
  }

  // Clear
  Future<void> clearTokens() async {
    await _storage.delete(key: _accessTokenKey);
  }
}
