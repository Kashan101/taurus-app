import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Model/DoctorModel/DoctorDataResponseModel.dart';
import 'package:taurus/Model/DoctorModel/GetDoctorRequestModel.dart';
import 'package:taurus/Model/genericResponseModel.dart';
import 'package:taurus/Provider/DoctorProvider/DoctorProvider.dart';
import 'package:taurus/Service/Api/ApiCallExceptions.dart';
import 'package:taurus/Service/Api/ApiCallFunctions.dart';
import 'package:taurus/Service/Api/ApiCallResponse.dart';
import 'package:taurus/Utils/Constants/ApiUrl.dart';

class DoctorService {
  Future<ApiCallResponse<DoctorDataResponseModel>> getDoctors(
    BuildContext context,
  ) async {
    try {
      var doctorProvider = Provider.of<DoctorProvider>(context, listen: false);
      GetDoctorRequestModel getDoctorRequest = GetDoctorRequestModel(
          fee: doctorProvider.filterFees,
          speciality: doctorProvider.filterSpeciality,
          rating: doctorProvider.filterRating,
          appointmentDate: doctorProvider.filterDate);
      debugPrint("GetDoctorRequestModel: ${getDoctorRequest.toJson()}");

      var response = await Api()
          .getRequest(ApiUrl.userDoctor, context, sendToken: true, body: getDoctorRequest.toJson());
      debugPrint("DoctorDataResponse: $response");
      DoctorDataResponseModel responseModel = DoctorDataResponseModel.fromJson(response);
      debugPrint("DoctorDataResponseModel: ${responseModel.toJson()}");

      doctorProvider.setDoctorDataResponse(responseModel);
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
      print('Error:: ${e.toString()}');
      return ApiCallResponse.error(e.toString());
    }
  }

  Future<ApiCallResponse<GenericResponseModel>> requestADoctor(BuildContext context, dynamic body) async {
    try {
      var response = await Api().postRequest(ApiUrl.requestADoctor, body, context, sendToken: true);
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
      print('Error:: ${e.toString()}');
      return ApiCallResponse.error(e.toString());
    }
  }
}
