import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sep3/Model/DoctorModel/DoctorDataResponseModel.dart';
import 'package:sep3/Model/genericResponseModel.dart';
import 'package:sep3/Provider/DoctorProvider/DoctorProvider.dart';
import 'package:sep3/Service/Api/ApiCallExceptions.dart';
import 'package:sep3/Service/Api/ApiCallFunctions.dart';
import 'package:sep3/Service/Api/ApiCallResponse.dart';
import 'package:sep3/Utils/Constants/ApiUrl.dart';

class DoctorService {
  Future<ApiCallResponse<DoctorDataResponseModel>> getDoctors(BuildContext context,
      {required String prams}) async {
    try {
      var response = await Api().getRequest(ApiUrl.userDoctor + prams!, context, sendToken: true);
      debugPrint("DoctorDataResponse: $response");
      DoctorDataResponseModel responseModel = DoctorDataResponseModel.fromJson(response);
      debugPrint("DoctorDataResponseModel: ${responseModel.toJson()}");
      var doctorProvider = Provider.of<DoctorProvider>(context, listen: false);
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
