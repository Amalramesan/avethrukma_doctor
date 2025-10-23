import 'package:doctor_avetarukma/data/network/network_api_service.dart';
import 'package:doctor_avetarukma/models/auth_data_model.dart';
import 'package:doctor_avetarukma/res/app_url/app_url.dart';

class AuthRepository {
  final NetworApiService _apiService = NetworApiService();

  // Login method returns the full LoginResponseModel
  Future<LoginResponseModel> loginUser(String email, String password) async {
    try {
      final response = await _apiService.postApi(
        payload: {'email': email, 'password': password},
        endPoint: AppUrl.login,
        isAuth: false,
      );

      return LoginResponseModel.fromJson(response);
    } catch (e) {
      throw Exception("Login failed: $e");
    }
  }
}
