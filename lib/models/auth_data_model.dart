class LoginResponseModel {
  final String status;
  final int statusCode;
  final String message;
  final DoctorDataModel data;

  LoginResponseModel({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(
      status: json['status'] ?? '',
      statusCode: json['status_code'] ?? 0,
      message: json['message'] ?? '',
      data: DoctorDataModel.fromJson(json['data'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() => {
        'status': status,
        'status_code': statusCode,
        'message': message,
        'data': data.toJson(),
      };
}

class DoctorDataModel {
  final String access;
  final String refresh;
  final String role;
  final int doctorId;
  final String doctorName;

  DoctorDataModel({
    required this.access,
    required this.refresh,
    required this.role,
    required this.doctorId,
    required this.doctorName,
  });

  factory DoctorDataModel.fromJson(Map<String, dynamic> json) {
    return DoctorDataModel(
      access: json['access'] ?? '',
      refresh: json['refresh'] ?? '',
      role: json['role'] ?? '',
      doctorId: json['doctor_id'] ?? 0,
      doctorName: json['doctor_name'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'access': access,
        'refresh': refresh,
        'role': role,
        'doctor_id': doctorId,
        'doctor_name': doctorName,
      };
}
