import 'package:flutter/material.dart';
import 'package:taurus/Model/AuthModel/LogoutRequestModel.dart';
import 'package:taurus/Model/genericResponseModel.dart';
import 'package:taurus/Utils/globalvariables.dart';

import '../../Utils/Constants/ApiUrl.dart';
import '../Api/ApiCallExceptions.dart';
import '../Api/ApiCallFunctions.dart';
import '../Api/ApiCallResponse.dart';

class LogoutServices {
  Future<ApiCallResponse<GenericResponseModel>> logoutUser(BuildContext context) async {
    try {
      LogoutRequestModel requestModel = LogoutRequestModel(userId: userProfileId, deviceToken: fcmToken);
      var response = await Api().postRequest(ApiUrl.logout, requestModel.toJson(), context);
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
      return ApiCallResponse.error(e.toString());
    }
  }
}
