import 'package:flutter/cupertino.dart';
import 'package:taurus/Model/genericResponseModel.dart';

import '../../Utils/Constants/ApiUrl.dart';
import '../Api/ApiCallExceptions.dart';
import '../Api/ApiCallFunctions.dart';
import '../Api/ApiCallResponse.dart';

class SupportService {
  Future<ApiCallResponse<GenericResponseModel>> submitSupportRequest(
      BuildContext context, dynamic body) async {
    try {
      var response = await Api().postRequest(ApiUrl.submitSupport, body, context, sendToken: true);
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
      debugPrint("Error:: ${e.toString()}");
      return ApiCallResponse.error(e.toString());
    }
  }
}
