import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Model/PatientsModel/PatientsResponseModel.dart';
import 'package:taurus/Model/PatientsModel/RegisterPatientResponseModel.dart';
import 'package:taurus/Model/genericResponseModel.dart';
import 'package:taurus/Provider/PatientsProvider/PatientsProvider.dart';
import 'package:taurus/Utils/globalvariables.dart';

import '../../Model/PatientsModel/PatientDetailedResponseModel.dart';
import '../../Utils/Constants/ApiUrl.dart';
import '../Api/ApiCallExceptions.dart';
import '../Api/ApiCallFunctions.dart';
import '../Api/ApiCallResponse.dart';

class PatientServices {
  Future<ApiCallResponse<PatientsResponseModel>> getPatients(BuildContext context) async {
    try {
      var endpoint = userType == 'doctor'
          ? '${ApiUrl.userDoctorsPatient}/$userEncryptedId'
          : "${ApiUrl.getPatients}?chw_id=$userProfileId";
      var response = await Api().getRequest(endpoint, context, sendToken: true);
      debugPrint("GetPatientsResponse: $response");
      PatientsResponseModel responseModel = PatientsResponseModel.fromJson(response);
      debugPrint("GetPatientsResponseModel: ${responseModel.toJson()}");
      context.read<PatientsProvider>().setPatientsResponseModel = responseModel;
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
      print("Error while getting Patient response:: $e");
      return ApiCallResponse.error(e.toString());
    }
  }

  Future<ApiCallResponse<PatientDetailedResponseModel>> getPatientDetailedProfile(BuildContext context,
      {int? patientId}) async {
    try {
      var response =
          await Api().getRequest("${ApiUrl.getPatientDetailedProfile}/$patientId", context, sendToken: true);
      debugPrint("GetPatientsResponse: $response");
      PatientDetailedResponseModel responseModel = PatientDetailedResponseModel.fromJson(response);
      debugPrint("GetPatientsResponseModel: ${responseModel.toJson()}");
      context.read<PatientsProvider>().setPatientDetailedResponseModel = responseModel;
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
      print("Error while getting Patient Detail response:: $e");
      return ApiCallResponse.error(e.toString());
    }
  }

  Future<ApiCallResponse<RegisterPatientResponseModel>> registerNewPatient(
      BuildContext context, var body) async {
    try {
      var response = await Api().postRequest(ApiUrl.registerPatient, body, context, sendToken: true);
      debugPrint("RegisterPatientResponse: $response");
      RegisterPatientResponseModel responseModel = RegisterPatientResponseModel.fromJson(response);
      debugPrint("RegisterPatientResponseModel: ${responseModel.toJson()}");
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
      print('Error while registering new patient: ${e.toString()}');
      return ApiCallResponse.error(e.toString());
    }
  }

  Future<ApiCallResponse<GenericResponseModel>> updatePatientProfile(
      BuildContext context, var body, int patientId) async {
    try {
      var response = await Api()
          .patchRequest("${ApiUrl.updatePatientProfile}/$patientId", body, context, sendToken: true);
      debugPrint("RegisterPatientResponse: $response");
      GenericResponseModel responseModel = GenericResponseModel.fromJson(response);
      debugPrint("RegisterPatientResponseModel: ${responseModel.toJson()}");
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
      print('Error while registering new patient: ${e.toString()}');
      return ApiCallResponse.error(e.toString());
    }
  }
}
