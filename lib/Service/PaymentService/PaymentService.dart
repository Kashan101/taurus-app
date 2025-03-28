import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Model/AuthModel/SendOTPRequestModel.dart';
import 'package:taurus/Model/AuthModel/SendOTPResponseModel.dart';
import 'package:taurus/Model/PaymentModel/StripePaymentRequestModel.dart';
import 'package:taurus/Model/PaymentModel/StripePaymentResponseModel.dart';
import 'package:taurus/Provider/AuthProvider/AuthProvider.dart';
import 'package:taurus/Service/Api/ApiCallExceptions.dart';
import 'package:taurus/Service/Api/ApiCallFunctions.dart';
import 'package:taurus/Service/Api/ApiCallResponse.dart';
import 'package:taurus/Utils/Constants/ApiUrl.dart';

class StripePaymentService {
  Future<ApiCallResponse<StripePaymentResponseModel>> callStripePaymentService(BuildContext context,
      {required int doctorId, required String token, required int appointmentId, required int fee}) async {
    try {
      StripePaymentRequestModel requestModel =
          StripePaymentRequestModel(token: token, doctorId: doctorId, dutyRoasterId: appointmentId, fee: fee);
      debugPrint("StripePaymentRequestModel: ${requestModel.toJson()}");
      var response =
          await Api().postRequest(ApiUrl.userPayment, requestModel.toJson(), context, sendToken: true);
      debugPrint("StripePaymentResponse: $response");
      StripePaymentResponseModel responseModel = StripePaymentResponseModel.fromJson(response);
      debugPrint("StripePaymentResponseModel: ${responseModel.toJson()}");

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
