// appointment_model.dart

class AppointmentResponse {
  final String status;
  final int statusCode;
  final String message;
  final List<AppointmentModel> data;

  AppointmentResponse({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory AppointmentResponse.fromJson(Map<String, dynamic> json) {
    return AppointmentResponse(
      status: json['status'],
      statusCode: json['status_code'],
      message: json['message'],
      data: List<AppointmentModel>.from(
        json['data'].map((x) => AppointmentModel.fromJson(x)),
      ),
    );
  }

  Map<String, dynamic> toJson() => {
        'status': status,
        'status_code': statusCode,
        'message': message,
        'data': List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class AppointmentModel {
  final int id;
  final String patientName;
  final int patientId;
  final String patientImage;
  final String patientPhone;
  final String patientGender;
  final String patientAge;
  final String patientBloodGroup;
  final String doctorName;
  final int doctorId;
  final String startTime;
  final String endTime;
  final String startTime12hr;
  final String endTime12hr;
  final String appointmentDate;
  final bool paymentStatus;
  final String dayOfWeek;
  final bool isDoctorAvailable;
  final bool isActive;
  final String appointmentStatus;
  final String notes;
  final String treatment;
  final String appointmentUniqueId;
  final double refundAmount;
  final String refundStatus;
  final int paymentId;

  AppointmentModel({
    required this.id,
    required this.patientName,
    required this.patientId,
    required this.patientImage,
    required this.patientPhone,
    required this.patientGender,
    required this.patientAge,
    required this.patientBloodGroup,
    required this.doctorName,
    required this.doctorId,
    required this.startTime,
    required this.endTime,
    required this.startTime12hr,
    required this.endTime12hr,
    required this.appointmentDate,
    required this.paymentStatus,
    required this.dayOfWeek,
    required this.isDoctorAvailable,
    required this.isActive,
    required this.appointmentStatus,
    required this.notes,
    required this.treatment,
    required this.appointmentUniqueId,
    required this.refundAmount,
    required this.refundStatus,
    required this.paymentId,
  });

  factory AppointmentModel.fromJson(Map<String, dynamic> json) {
    return AppointmentModel(
      id: json['id'],
      patientName: json['patient_name'],
      patientId: json['patient_id'],
      patientImage: json['patient_image'] ?? '',
      patientPhone: json['patient_phone'],
      patientGender: json['patient_gender'],
      patientAge: json['patient_age'],
      patientBloodGroup: json['patient_blood_group'] ?? '',
      doctorName: json['doctor_name'],
      doctorId: json['doctor_id'],
      startTime: json['start_time'],
      endTime: json['end_time'],
      startTime12hr: json['start_time_12hr'],
      endTime12hr: json['end_time_12hr'],
      appointmentDate: json['appointment_date'],
      paymentStatus: json['payment_status'],
      dayOfWeek: json['day_of_week'],
      isDoctorAvailable: json['isdoctor_available'],
      isActive: json['is_active'],
      appointmentStatus: json['appointment_status'],
      notes: json['notes'],
      treatment: json['treatment'],
      appointmentUniqueId: json['appointment_unique_id'],
      refundAmount: (json['refund_amount'] as num).toDouble(),
      refundStatus: json['refund_status'],
      paymentId: json['payment_id'],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'patient_name': patientName,
        'patient_id': patientId,
        'patient_image': patientImage,
        'patient_phone': patientPhone,
        'patient_gender': patientGender,
        'patient_age': patientAge,
        'patient_blood_group': patientBloodGroup,
        'doctor_name': doctorName,
        'doctor_id': doctorId,
        'start_time': startTime,
        'end_time': endTime,
        'start_time_12hr': startTime12hr,
        'end_time_12hr': endTime12hr,
        'appointment_date': appointmentDate,
        'payment_status': paymentStatus,
        'day_of_week': dayOfWeek,
        'isdoctor_available': isDoctorAvailable,
        'is_active': isActive,
        'appointment_status': appointmentStatus,
        'notes': notes,
        'treatment': treatment,
        'appointment_unique_id': appointmentUniqueId,
        'refund_amount': refundAmount,
        'refund_status': refundStatus,
        'payment_id': paymentId,
      };
}
