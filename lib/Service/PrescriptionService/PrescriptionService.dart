import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Model/PrescriptionModel/PrescriptionResponseModel.dart';
import 'package:taurus/Model/genericResponseModel.dart';
import 'package:taurus/Provider/PrescriptionProvider/PrescriptionProvider.dart';
import 'package:taurus/Service/Api/ApiCallExceptions.dart';
import 'package:taurus/Service/Api/ApiCallFunctions.dart';
import 'package:taurus/Service/Api/ApiCallResponse.dart';
import 'package:taurus/Utils/Constants/ApiUrl.dart';

class PrescriptionService {
  Future<ApiCallResponse<PrescriptionsResponseModel>> getPatientPrescription(BuildContext context,
      {int? id}) async {
    try {
      var prescriptionProvider = Provider.of<PrescriptionProvider>(context, listen: false);
      var response =
          await Api().getRequest("${ApiUrl.userPrescriptions}?patient_id=$id", context, sendToken: true);
      debugPrint("PrescriptionResponse: $response");
      PrescriptionsResponseModel responseModel = PrescriptionsResponseModel.fromJson(response);
      debugPrint("PrescriptionResponseModel: ${responseModel.toJson()}");
      prescriptionProvider.setPrescriptionResponse(responseModel);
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

  Future<ApiCallResponse<GenericResponseModel>> addPrescription(BuildContext context, dynamic body) async {
    try {
      var response = await Api().postRequest(ApiUrl.userPrescriptions, body, context, sendToken: true);
      debugPrint("GenericResponseModel: $response");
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
