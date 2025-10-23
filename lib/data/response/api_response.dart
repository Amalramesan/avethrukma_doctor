

import 'package:doctor_avetarukma/data/response/status.dart';

/// A class used to represent the state of an API call (loading, success, or error)
class ApiResponse<T> {
  final Status status;
  final T? data;
  final String? message;

  ApiResponse._({required this.status, this.data, this.message});

  factory ApiResponse.loading() => ApiResponse._(status: Status.loading);

  factory ApiResponse.completed(T data) =>
      ApiResponse._(status: Status.completed, data: data);

  factory ApiResponse.error(String message) =>
      ApiResponse._(status: Status.error, message: message);

  @override
  String toString() {
    return 'Status: $status\nMessage: $message\nData: $data';
  }
}
