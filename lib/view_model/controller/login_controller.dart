import 'package:doctor_avetarukma/data/repository/auth_repository.dart';
import 'package:doctor_avetarukma/models/auth_data_model.dart';
import 'package:doctor_avetarukma/view_model/services/auth_storage_services.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LoginController with ChangeNotifier {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final AuthRepository _authRepository = AuthRepository();

  bool isLoading = false;

  void _setIsLoading(bool val) {
    isLoading = val;
    notifyListeners();
  }

  Future<void> login({required BuildContext context}) async {
    if (!isFormvalid()) return;

    _setIsLoading(true);

    try {
      debugPrint("🔐 Attempting login...");
      final LoginResponseModel response = await _authRepository.loginUser(
        emailController.text.trim(),
        passwordController.text.trim(),
      );

      debugPrint("✅ Login response received: ${response.toJson()}");

      // Save only the DoctorDataModel part
      final DoctorDataModel doctorData = response.data;

      final success = await AuthDataStorage.saveUser(doctorData);

      if (!success) {
        throw Exception("❌ Failed to save user data.");
      }

      if (context.mounted) {
        _showMessage(context, "Login successful");
        context.goNamed('home');
      }
    } catch (e, stack) {
      debugPrint("❌ Login failed: $e");
      debugPrint("$stack");

      if (context.mounted) {
        _showMessage(context, "Invalid email or password");
      }
    } finally {
      _setIsLoading(false);
    }
  }

  void _showMessage(BuildContext context, String message) {
    if (context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
    }
  }

  bool isFormvalid() {
    return formKey.currentState?.validate() ?? false;
  }
}
