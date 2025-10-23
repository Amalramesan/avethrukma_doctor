// // appointment_repository.dart

// import 'dart:developer';

// import 'package:doctor_avetarukma/data/network/network_api_service.dart';



// class AppointmentRepository {
//   final NetworApiService _apiService;

//   AppointmentRepository(this._apiService);

//   Future<List<AppointmentModel>> fetchPatientAppointments({
//     required int patientId,
//   }) async {
//     try {
//       final response = await _apiService.getApi(
//         endPoint: AppUrl.apppointmentlists,
//         isAuth: true,
//         getPayload: "?patient_id=$patientId",
//       );

//       log("Appointment History API response: $response");

//       if (response is Map<String, dynamic> && response.containsKey('data')) {
//         final appointmentResponse = AppointmentResponse.fromJson(response);
//         return appointmentResponse.data;
//       } else {
//         throw Exception("Unexpected response format: $response");
//       }
//     } catch (e) {
//       log("Error fetching appointments: $e");
//       rethrow;
//     }
//   }
// }
