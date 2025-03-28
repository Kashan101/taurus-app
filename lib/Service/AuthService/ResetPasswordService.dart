import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Model/AuthModel/ChangePasswordRequestModel.dart';
import 'package:taurus/Model/AuthModel/ResetPasswordRequestModel.dart';
import 'package:taurus/Model/AuthModel/ResetPasswordResponseModel.dart';
import 'package:taurus/Model/AuthModel/VerifyOTPRequestModel.dart';
import 'package:taurus/Model/AuthModel/VerifyOTPResponseModel.dart';
import 'package:taurus/Model/genericResponseModel.dart';
import 'package:taurus/Provider/AuthProvider/AuthProvider.dart';
import 'package:taurus/Service/Api/ApiCallExceptions.dart';
import 'package:taurus/Service/Api/ApiCallFunctions.dart';
import 'package:taurus/Service/Api/ApiCallResponse.dart';
import 'package:taurus/Utils/Constants/ApiUrl.dart';
import 'package:taurus/Utils/globalvariables.dart';

class ResetPasswordService {
  Future<ApiCallResponse<ResetPasswordResponseModel>> resetPassword(BuildContext context) async {
    try {
      var authProvider = Provider.of<AuthProvider>(context, listen: false);
      ResetPasswordRequestModel requestModel = ResetPasswordRequestModel(
        phoneNo: authProvider.phoneNumberController.text.trim(),
        password: authProvider.passwordController.text,
        confirmPassword: authProvider.confirmPasswordController.text,
      );
      debugPrint("ResetPasswordRequestModel: ${requestModel.toJson()}");
      var response = await Api().postRequest(ApiUrl.resetPassword, requestModel.toJson(), context);
      debugPrint("ResetPasswordResponse: $response");
      ResetPasswordResponseModel responseModel = ResetPasswordResponseModel.fromJson(response);
      debugPrint("ResetPasswordResponseModel: ${responseModel.toJson()}");

      return ApiCallResponse.completed(responseModel);
    } on BadRequestException {
      return ApiCallResponse.error('Bad Request Exception');
    } on UnauthorisedException {
      return ApiCallResponse.error('The User is Un-authorized');
    } on RequestNotFoundException {
      return ApiCallResponse.error('Request Not Found');
    } on UnAuthorizationException {
      return ApiCallResponse.error('The User is Un-authorized');
    } on InternalServerException {
      return ApiCallResponse.error('Internal Server Error');
    } on ServerNotFoundException {
      return ApiCallResponse.error('Server Not Available');
    } on FetchDataException {
      return ApiCallResponse.error('An Error occurred while Fetching the Data');
    } catch (e) {
      return ApiCallResponse.error(e.toString());
    }
  }

  Future<ApiCallResponse<GenericResponseModel>> updatePassword(BuildContext context) async {
    try {
      var authProvider = Provider.of<AuthProvider>(context, listen: false);
      ChangePasswordRequestModel requestModel = ChangePasswordRequestModel(
        oldPassword: authProvider.passwordController.text,
        password: authProvider.confirmPasswordController.text,
      );
      debugPrint("ChangePasswordRequestModel: ${requestModel.toJson()}");
      var response = await Api().patchRequest(
          "${ApiUrl.updatePassword}/$userProfileId", requestModel.toJson(), context,
          sendToken: true);
      debugPrint("GenericResponse: $response");
      GenericResponseModel responseModel = GenericResponseModel.fromJson(response);
      debugPrint("GenericResponseModel: ${responseModel.toJson()}");
      return ApiCallResponse.completed(responseModel);
    } on BadRequestException {
      return ApiCallResponse.error('Bad Request Exception');
    } on UnauthorisedException {
      return ApiCallResponse.error('The User is Un-authorized');
    } on RequestNotFoundException {
      return ApiCallResponse.error('Request Not Found');
    } on UnAuthorizationException {
      return ApiCallResponse.error('The User is Un-authorized');
    } on InternalServerException {
      return ApiCallResponse.error('Internal Server Error');
    } on ServerNotFoundException {
      return ApiCallResponse.error('Server Not Available');
    } on FetchDataException {
      return ApiCallResponse.error('An Error occurred while Fetching the Data');
    } catch (e) {
      print(e);
      return ApiCallResponse.error(e.toString());
    }
  }
}
