import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:doctor_avetarukma/data/network/base_api_service.dart';
import 'package:doctor_avetarukma/data/response/app_exception.dart';
import 'package:doctor_avetarukma/res/app_url/app_url.dart';
import 'package:doctor_avetarukma/view_model/services/auth_storage_services.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';

/// This class implements the BaseApiService and is responsible
/// for making HTTP requests (GET, POST, DELETE, Multipart upload)
/// with proper error handling, optional authorization, and token refresh logic.

class NetworApiService implements BaseApiService {
  @override
  Future<dynamic> getApi({
    required String endPoint,
    bool isAuth = false,
    String? getPayload,
    bool retrying = false,
  }) async {
    dynamic responseJson;
    try {
      final header = isAuth
          ? await _getHeaders(needAuth: isAuth)
          : _defaultHeaders;
      final url = getPayload == null
          ? endPoint
          : Uri.parse(endPoint).resolve(getPayload).toString();

      final response = await http
          .get(Uri.parse(url), headers: header)
          .timeout(const Duration(seconds: 30));

      responseJson = await returnResponse(
        response,
        ({bool retrying = false}) =>
            getApi(endPoint: endPoint, isAuth: isAuth, retrying: retrying),
      );
    } on SocketException {
      throw FectchDataExpection('No Internet Connection');
    }
    return responseJson;
  }

  @override
  Future<dynamic> deleteApi({
    required String endPoint,
    bool isAuth = false,
    String? getPayload,
    bool retrying = false,
  }) async {
    final url = getPayload == null ? endPoint : "$endPoint$getPayload/";

    dynamic responseJson;
    try {
      final header = isAuth
          ? await _getHeaders(needAuth: isAuth)
          : _defaultHeaders;
      final response = await http
          .delete(Uri.parse(url), headers: header)
          .timeout(const Duration(seconds: 10));
      responseJson = returnResponse(
        response,
        ({bool retrying = false}) =>
            deleteApi(endPoint: endPoint, isAuth: isAuth, retrying: retrying),
      );
    } on SocketException {
      throw FectchDataExpection('No Internet Connection');
    }
    return responseJson;
  }

  @override
  Future<dynamic> postApi({
    dynamic payload,
    required String endPoint,
    bool isAuth = false,
    int seconds = 30,
    String? getPayload,
    bool retrying = false,
  }) async {
    dynamic responseJson;

    try {
      final header = isAuth
          ? await _getHeaders(needAuth: isAuth)
          : _defaultHeaders;
      final url = getPayload == null
          ? endPoint
          : Uri.parse(endPoint).resolve(getPayload).toString();

      final response = await http
          .post(Uri.parse(url), body: jsonEncode(payload), headers: header)
          .timeout(Duration(seconds: seconds));
      responseJson = returnResponse(
        response,
        ({bool retrying = false}) => postApi(
          payload: payload,
          endPoint: endPoint,
          isAuth: isAuth,
          retrying: retrying,
        ),
      );
    } on SocketException {
      throw FectchDataExpection('no internet connection');
    } on TimeoutException {
      throw FectchDataExpection('Request time out.please try again');
    } catch (e) {
      throw FectchDataExpection("something went wrong please try again");
    }

    return responseJson;
  }

  @override
  Future<dynamic> uploadMultipartFile({
    required String endPoint,
    required Map<String, String> fields,
    required File file,
    required String fileField,
    bool isAuth = true,
    String? mimeType,
    bool retrying = false, // <-- added
  }) async {
    dynamic responseJson;

    try {
      final request = http.MultipartRequest('POST', Uri.parse(endPoint));

      // Add headers
      final header = isAuth
          ? await _getHeaders(needAuth: isAuth)
          : _defaultHeaders;
      request.headers.addAll(header);

      // Add file
      final multipartFile = await http.MultipartFile.fromPath(
        fileField,
        file.path,
        contentType: mimeType != null ? MediaType.parse(mimeType) : null,
      );
      request.files.add(multipartFile);

      // Add form fields
      request.fields.addAll(fields);

      // Send request
      final response = await request.send();
      final responseData = await http.Response.fromStream(response);

      responseJson = await returnResponse(
        responseData,
        ({bool retrying = false}) => uploadMultipartFile(
          endPoint: endPoint,
          fields: fields,
          file: file,
          fileField: fileField,
          isAuth: isAuth,
          mimeType: mimeType,
          retrying: retrying,
        ),
        retrying: retrying,
      );
    } on SocketException {
      throw FectchDataExpection('No Internet Connection');
    }

    return responseJson;
  }

  //response
  Future<dynamic> returnResponse(
    http.Response response,
    Future<dynamic> Function({bool retrying}) retryRequest, {
    bool retrying = false,
  }) async {
    dynamic decoded;
    try {
      decoded = jsonDecode(response.body);
    } catch (_) {
      decoded = {"message": "Invalid response format"};
    }

    switch (response.statusCode) {
      case 200:
      case 201:
        log('Success: $decoded');
        return decoded;

      case 400:
        log('400 Bad Request: $decoded');

        // String extractFirstErrorMessage(Map<String, dynamic> errorMap) {
        //   if (errorMap.containsKey("errors") &&
        //       errorMap["errors"] is Map<String, dynamic>) {
        //     Map<String, dynamic> errors = errorMap["errors"];
        //     for (var entry in errors.entries) {
        //       var value = entry.value;
        //       if (value is List && value.isNotEmpty) {
        //         return value.first.toString();
        //       } else if (value is String) {
        //         return value;
        //       }
        //     }
        //   }

        //   return errorMap["message"] ?? "Bad request";
        // }

       // throw FectchDataExpection(extractFirstErrorMessage(decoded));

      case 401:
        log('401 Unauthorized');
        if (!retrying && await refreshToken()) {
          return await retryRequest(retrying: true); // retry only once
        } else {
          throw FectchDataExpection("Unauthorized. Token refresh failed.");
        }

      case 404:
        log('404 Not Found: $decoded');

        // Check if it's the specific "no reports" case
        final message = decoded["message"]?.toString().toLowerCase() ?? "";

        if (message.contains("no reports")) {
          return []; // or return null depending on your model
        }

        throw FectchDataExpection(decoded["message"] ?? "Not found");

      default:
        log('Error [${response.statusCode}]: $decoded');
        throw FectchDataExpection(
          'Error occurred while communicating with server [${response.statusCode}]',
        );
    }
  }

  Future<bool> refreshToken() async {
    final user = await AuthDataStorage.getUser();
    final refresh = user?.refresh;

    if (refresh == null || refresh.isEmpty) return false;

    try {
      final response = await http
          .post(
            Uri.parse("${AppUrl.base}/token-refresh/"),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'refresh': refresh}),
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        final newAccess = data['access'];
        final newRefresh = data['refresh'];

        final success = await AuthDataStorage.updateTokens(
          newAccessToken: newAccess,
          newRefreshToken: newRefresh,
        );

        if (success) {
          log("Token refreshed successfully");
          return true;
        } else {
          log("Failed to save updated tokens");
        }
      } else {
        log("Token refresh failed: ${response.body}");
      }
    } on TimeoutException {
      log("Refresh token request timed out");
    } catch (e) {
      log(" Exception during token refresh: $e");
    }

    await AuthDataStorage.delete();
    return false;
  }

  //headers
  final Map<String, String> _defaultHeaders = {
    "Content-Type": "application/json",
    "Accept": "application/json",
  };

  Future<Map<String, String>> _getHeaders({bool needAuth = false}) async {
    Map<String, String> headers = Map.from(_defaultHeaders);

    if (needAuth) {
      final user = await AuthDataStorage.getUser();
      final token = user?.access;

      if (token != null && token.isNotEmpty) {
        headers['Authorization'] = 'Bearer $token';
      }
    }

    return headers;
  }
}
