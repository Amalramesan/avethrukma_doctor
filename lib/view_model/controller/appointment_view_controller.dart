// import 'package:avetarukma/data/repository/appointment_repository.dart';
// import 'package:flutter/material.dart';
// import 'package:avetarukma/models/appointment_list.dart';

// class AppointmentViewModel extends ChangeNotifier {
//   final AppointmentRepository _repo;

//   AppointmentViewModel(this._repo);

//   List<AppointmentModel> _appointments = [];
//   List<AppointmentModel> get appointments => _appointments;

//   bool _isLoading = false;
//   bool get isLoading => _isLoading;

//   String? _error;
//   String? get error => _error;

//   // Changed to named parameter with required keyword
//   Future<void> fetchAppointments({required int patientId}) async {
//     _isLoading = true;
//     notifyListeners();

//     try {
//       _appointments = await _repo.fetchPatientAppointments(patientId: patientId);
//       _error = null;
//     } catch (e) {
//       _appointments = [];
//       _error = 'Failed to load appointments';
//     }

//     _isLoading = false;
//     notifyListeners();
//   }
// }
