import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sep3/Model/DoctorModel/SpecializationsResponseModel.dart';
import 'package:sep3/Provider/DoctorProvider/DoctorProvider.dart';
import 'package:sep3/Service/Api/ApiCallExceptions.dart';
import 'package:sep3/Service/Api/ApiCallFunctions.dart';
import 'package:sep3/Service/Api/ApiCallResponse.dart';
import 'package:sep3/Utils/Constants/ApiUrl.dart';

class SpecializationsService {
  Future<ApiCallResponse<SpecializationsResponseModel>> getSpecializations(
    BuildContext context,
  ) async {
    try {
      var doctorProvider = Provider.of<DoctorProvider>(context, listen: false);
      var response = await Api().getRequest(ApiUrl.userSpecializations, context, sendToken: true);
      debugPrint("SpecializationsResponse: $response");
      SpecializationsResponseModel responseModel = SpecializationsResponseModel.fromJson(response);
      debugPrint("SpecializationsResponseModel: ${responseModel.toJson()}");
      doctorProvider.setSpecializationsResponse(responseModel);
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
