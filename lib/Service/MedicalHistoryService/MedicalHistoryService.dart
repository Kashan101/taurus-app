import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Model/MedicalHistoryModel/AddMedicalHistoryResponseModel.dart';
import 'package:taurus/Model/MedicalHistoryModel/MedicalHistoryResponseModel.dart';
import 'package:taurus/Provider/MedicalHistoryProvider/MedicalHistoryProvider.dart';
import 'package:taurus/Provider/UserProfileProvider/UserProfileProvider.dart';
import 'package:taurus/Service/Api/ApiCallExceptions.dart';
import 'package:taurus/Service/Api/ApiCallFunctions.dart';
import 'package:taurus/Service/Api/ApiCallResponse.dart';
import 'package:taurus/Utils/Constants/ApiUrl.dart';

class MedicalHistoryService {
  Future<ApiCallResponse<AddMedicalHistoryResponseModel>> addMedicalHistory(
      BuildContext context, dynamic body) async {
    try {
      var medicalHistoryProvider = Provider.of<MedicalHistoryProvider>(context, listen: false);
      var response = await Api().postRequest(ApiUrl.userMedicalHistories, body, context, sendToken: true);
      debugPrint("MedicalHistoryResponse: $response");
      AddMedicalHistoryResponseModel responseModel = AddMedicalHistoryResponseModel.fromJson(response);
      debugPrint("MedicalHistoryResponseModel: ${responseModel.toJson()}");
      medicalHistoryProvider.setAddMedicalHistoryResponse = responseModel;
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

  Future<ApiCallResponse<MedicalHistoryResponseModel>> getMedicalHistory(BuildContext context,
      {int? id}) async {
    try {
      var userProfileProvider = Provider.of<UserProfileProvider>(context, listen: false);
      var response =
          await Api().getRequest("${ApiUrl.userMedicalHistories}?patient_id=$id", context, sendToken: true);
      debugPrint("MedicalHistoryResponse: $response");
      MedicalHistoryResponseModel responseModel = MedicalHistoryResponseModel.fromJson(response);
      debugPrint("MedicalHistoryResponseModel: ${responseModel.toJson()}");
      userProfileProvider.setMedicalHistoryResponse(responseModel);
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
