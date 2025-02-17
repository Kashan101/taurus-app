import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sep3/Model/AuthModel/LoginRequestModel.dart';
import 'package:sep3/Model/AuthModel/LoginResponseModel.dart';
import 'package:sep3/Provider/AuthProvider/AuthProvider.dart';
import 'package:sep3/Service/Api/ApiCallExceptions.dart';
import 'package:sep3/Service/Api/ApiCallFunctions.dart';
import 'package:sep3/Service/Api/ApiCallResponse.dart';
import 'package:sep3/Service/SharePreferencesService/SharePreferenceService.dart';
import 'package:sep3/Utils/Constants/ApiUrl.dart';
import 'package:sep3/Utils/Constants/KeysConstants.dart';
import 'package:sep3/Utils/globalvariables.dart' as globals;

import '../../Utils/globalvariables.dart';

class LoginService {
  Future<ApiCallResponse<LoginResponseModel>> callLoginService(
    BuildContext context,
  ) async {
    try {
      var loginProvider = Provider.of<AuthProvider>(context, listen: false);
      LoginRequestModel requestModel = LoginRequestModel(
          phoneNo: loginProvider.phoneNumberController.text,
          password: loginProvider.passwordController.text,
          rememberMe: false,
          deviceToken: fcmToken);
      debugPrint("LoginRequestModel: ${requestModel.toJson()}");
      var response = await Api().postRequest(ApiUrl.login, requestModel.toJson(), context);
      debugPrint("LoginResponse: $response");
      LoginResponseModel responseModel = LoginResponseModel.fromJson(response);
      debugPrint("LoginResponseModel: ${responseModel.toJson()}");
      loginProvider.setLoginResponse(responseModel);
      if (responseModel.success == true && responseModel.data != null) {
        loginProvider.resetAll();
        SharedPreferencesService().setString(KeysConstant.accessToken, responseModel.data?.token);
        SharedPreferencesService()
            .setString(KeysConstant.encryptedId, responseModel.data?.profile?.encryptedId);
        SharedPreferencesService().setString(KeysConstant.userId, "${responseModel.data?.id}");
        SharedPreferencesService()
            .setString(KeysConstant.userProfileId, "${responseModel.data?.profile?.id}");
        globals.userProfileId = responseModel.data?.profile?.id;
        globals.userEncryptedId = responseModel.data?.profile?.encryptedId;
        globals.userType = responseModel.data?.profile?.as?.toLowerCase();
        SharedPreferencesService()
            .setString(KeysConstant.userType, "${responseModel.data?.profile?.as?.toLowerCase()}");
      }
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
}
