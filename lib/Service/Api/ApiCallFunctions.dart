import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/ShowToast/ShowToast.dart';
import 'package:taurus/Provider/AuthProvider/AuthProvider.dart';
import 'package:taurus/Service/Api/ApiCallExceptions.dart';
import 'package:taurus/Service/SharePreferencesService/SharePreferenceService.dart';
import 'package:taurus/Utils/Constants/ApiUrl.dart';
import 'package:taurus/Utils/Constants/KeysConstants.dart';

class Api {
  final Dio _dio = Dio();

  Future<dynamic> getRequest(String apiEndPoint, BuildContext context,
      {bool sendToken = false, dynamic body}) async {
    // dioInterceptors(sendToken: sendToken);
    String apiURLAddress = ApiUrl.apiBaseUrl + apiEndPoint;
    debugPrint("URL: $apiURLAddress");
    String? token = await SharedPreferencesService().getString(KeysConstant.accessToken);
    debugPrint("Token: $token");
    var responseJson;
    try {
      var response = await _dio.get(apiURLAddress,
          options: Options(
              headers: sendToken
                  ? {
                      "accept": "application/json",
                      "Authorization": "Bearer $token",
                    }
                  : {
                      "accept": "application/json",
                    }),
          data: jsonEncode(body));
      responseJson = _returnListResponse(context, response);
      return responseJson;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError) {
        throw const SocketException('No Internet');
      }
      print("Exception ::${e.toString()}");
      if (e.response?.data["message"].runtimeType == String) {
      } else {}
      return null;
    }
  }

  Future<dynamic> postRequest(String apiEndPoint, dynamic body, BuildContext context,
      {bool sendToken = false, int? index, bool uploadDocument = false}) async {
    String apiURLAddress = ApiUrl.apiBaseUrl + apiEndPoint;

    debugPrint("URL: $apiURLAddress");
    String? token = await SharedPreferencesService().getString(KeysConstant.accessToken);
    debugPrint("Token: $token");
    var responseJson;
    try {
      var response = await _dio.post(apiURLAddress,
          options: Options(
            headers: uploadDocument
                ? {
                    'accept': 'application/json',
                    'Content-Type': 'multipart/form-data',
                  }
                : sendToken
                    ? {
                        "accept": "application/json",
                        "Authorization": "Bearer $token",
                      }
                    : {
                        "accept": "application/json",
                      },
            validateStatus: (status) => true,
          ),
          data: uploadDocument ? body : jsonEncode(body));
      responseJson = _returnListResponse(context, response);
      return responseJson;
    } on DioException catch (e) {
      print("Dio Exception:: ${e.toString()}");
      if (e.type == DioExceptionType.connectionError) {
        throw const SocketException('No Internet');
      }
      if (e.response?.data["message"].runtimeType == String) {
      } else {}
      return null;
    }
  }

  Future<dynamic> patchRequest(String apiEndPoint, Map<String, dynamic> body, BuildContext context,
      {bool sendToken = false, int? index}) async {
    String apiURLAddress = ApiUrl.apiBaseUrl + apiEndPoint;

    debugPrint("URL: $apiURLAddress");
    String? token = await SharedPreferencesService().getString(KeysConstant.accessToken);
    debugPrint("Token: $token", wrapWidth: 2048);
    var responseJson;
    try {
      var response = await _dio.patch(apiURLAddress,
          options: Options(
            headers: sendToken
                ? {
                    "accept": "application/json",
                    "Authorization": "Bearer $token",
                  }
                : {
                    "accept": "application/json",
                  },
            validateStatus: (status) => true,
          ),
          data: jsonEncode(body));
      responseJson = _returnListResponse(context, response);
      return responseJson;
    } on DioException catch (e) {
      print("Dio Exception:: ${e.toString()}");
      if (e.type == DioExceptionType.connectionError) {
        throw const SocketException('No Internet');
      }
      if (e.response?.data["message"].runtimeType == String) {
      } else {}
      return null;
    }
  }

  Future<dynamic> deleteRequest(String apiEndPoint, BuildContext context,
      {bool sendToken = true, int? index}) async {
    // dioInterceptors(sendToken: sendToken);
    String apiURLAddress = ApiUrl.apiBaseUrl + apiEndPoint;
    debugPrint("URL: $apiURLAddress");
    var responseJson;
    try {
      var response = await _dio.delete(apiURLAddress,
          options: Options(headers: {
            "Accept": "application/json",
          }));
      responseJson = _returnListResponse(context, response);
      return responseJson;
    } on DioException catch (e) {
      if (e.response?.data["message"].runtimeType == String) {
      } else {}
      return null;
    }
  }
}

dynamic _returnListResponse(BuildContext context, Response<dynamic> response) {
  debugPrint("StatusCode: ${response.statusCode}");
  switch (response.statusCode) {
    case 200:
      var responseJson = response.data;
      return responseJson;
    case 201:
      var responseJson = response.data;
      return responseJson;
    case 400:
      throw BadRequestException(response.data.toString());
    case 401:
      context.read<AuthProvider>().logout(context, alreadyLoggedOut: true);
      ShowToast().showToast(context, 'User has been logged out');
      throw UnauthorisedException(response.data.toString());
    case 404:
      throw RequestNotFoundException(response.data.toString());
    case 403:
      context.read<AuthProvider>().logout(context, alreadyLoggedOut: true);
      ShowToast().showToast(context, 'User has been logged out');
      throw UnAuthorizationException(response.data.toString());
    case 409:
      var responseJson = json.decode(response.data.toString());
      return responseJson;
    case 500:
      print('500 Response:: $response');
      throw InternalServerException(response.data.toString());
    case 503:
      var responseJson = json.decode(response.data.toString());
      return responseJson;
    // throw ServerNotFoundException(response.data.toString());
    default:
      throw FetchDataException(
          'Error occurred while Communication with Server with StatusCode : ${response.statusCode}');
  }
}
