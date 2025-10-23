import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageHelper {
  static const FlutterSecureStorage _storage = FlutterSecureStorage(
      aOptions: AndroidOptions(
    encryptedSharedPreferences: true,
  ));

  static Future<void> saveString(
      {required String key, required String dataToStore}) async {
    await _storage.write(key: key, value: dataToStore);
  }

  static Future<String?> getString({required String key}) async {
    return (_storage.read(key: key));
  }

  static Future<void> clear(String key) async {
    await _storage.delete(key: key);
  }
}
