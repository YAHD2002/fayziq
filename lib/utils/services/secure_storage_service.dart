import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageService {
  static const _storage = FlutterSecureStorage();

  static const String _pinKey = "user_pin";
  static const String _privateKeyKey = "private_key";

  Future<void> savePin(String pin) async {
    await _storage.write(key: _pinKey, value: pin);
  }

  Future<String?> getPin() async {
    return await _storage.read(key: _pinKey);
  }

  Future<void> savePrivateKey(String key) async {
    await _storage.write(key: _privateKeyKey, value: key);
  }

  Future<String?> getPrivateKey() async {
    return await _storage.read(key: _privateKeyKey);
  }

  Future<void> deleteAll() async {
    await _storage.deleteAll();
  }
}