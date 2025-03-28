import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Model/AuthModel/SendOTPRequestModel.dart';
import 'package:taurus/Model/AuthModel/SendOTPResponseModel.dart';
import 'package:taurus/Model/AuthModel/VerifyOTPRequestModel.dart';
import 'package:taurus/Model/AuthModel/VerifyOTPResponseModel.dart';
import 'package:taurus/Provider/AuthProvider/AuthProvider.dart';
import 'package:taurus/Service/Api/ApiCallExceptions.dart';
import 'package:taurus/Service/Api/ApiCallFunctions.dart';
import 'package:taurus/Service/Api/ApiCallResponse.dart';
import 'package:taurus/Utils/Constants/ApiUrl.dart';

class VerifyOTPService {
  Future<ApiCallResponse<VerifyOTPResponseModel>> callVerifyOTPService(BuildContext context) async {
    try {
      var loginProvider = Provider.of<AuthProvider>(context, listen: false);
      VerifyOTPRequestModel requestModel = VerifyOTPRequestModel(
        phoneNo: loginProvider.phoneNumberController?.text,
        otp: loginProvider.pinController.text,
      );
      debugPrint("SendOTPRequestModel: ${requestModel.toJson()}");
      var response = await Api().postRequest(ApiUrl.verifyOtp, requestModel.toJson(), context);
      debugPrint("VerifyOTPResponse: $response");
      VerifyOTPResponseModel responseModel = VerifyOTPResponseModel.fromJson(response);
      debugPrint("VerifyOTPResponseModel: ${responseModel.toJson()}");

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
