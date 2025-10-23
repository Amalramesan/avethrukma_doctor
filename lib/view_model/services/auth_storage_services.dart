import 'dart:convert';
import 'package:doctor_avetarukma/models/auth_data_model.dart';
import 'package:doctor_avetarukma/utils/secure_storage.dart';

class AuthDataStorage {
  static const _storageKey = 'auth_data';

  /// ✅ Read from secure storage and decode into DoctorDataModel
  static Future<DoctorDataModel?> getUser() async {
    final data = await SecureStorageHelper.getString(key: _storageKey);
    if (data == null) return null;
    return DoctorDataModel.fromJson(jsonDecode(data));
  }

  /// ✅ Save DoctorDataModel to secure storage as JSON string
  static Future<bool> saveUser(DoctorDataModel data) async {
    try {
      await SecureStorageHelper.saveString(
        key: _storageKey,
        dataToStore: jsonEncode(data.toJson()),
      );
      return true;
    } catch (_) {
      return false;
    }
  }

  /// ✅ Delete user data from secure storage
  static Future<bool> delete() async {
    try {
      await SecureStorageHelper.clear(_storageKey);
      return true;
    } catch (_) {
      return false;
    }
  }

  /// ✅ Update access/refresh tokens while preserving other user data
  static Future<bool> updateTokens({
    required String newAccessToken,
    String? newRefreshToken,
  }) async {
    try {
      final currentUser = await getUser();
      if (currentUser != null) {
        final updatedUser = DoctorDataModel(
          access: newAccessToken,
          refresh: newRefreshToken ?? currentUser.refresh,
          role: currentUser.role,
          doctorId: currentUser.doctorId,
          doctorName: currentUser.doctorName,
        );
        return await saveUser(updatedUser);
      }
      return false;
    } catch (_) {
      return false;
    }
  }
}
