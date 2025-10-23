import 'package:doctor_avetarukma/data/network/network_api_service.dart';
import 'package:doctor_avetarukma/res/app_url/app_url.dart';

class AppointmentRepository {
  final NetworApiService _apiService = NetworApiService();
  //dashboard datas
  Future<Map<String, dynamic>> fetchCardDetails() async {
    final resposne = await _apiService.getApi(
      endPoint: AppUrl.dashboard,
      isAuth: true,
    );
    return Map<String, dynamic>.from(resposne['data']);
  }
}
