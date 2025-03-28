import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Model/DoctorModel/GetDoctorPatientResponseModel.dart';
import 'package:taurus/Provider/DoctorProvider/DoctorProvider.dart';
import 'package:taurus/Service/Api/ApiCallExceptions.dart';
import 'package:taurus/Service/Api/ApiCallFunctions.dart';
import 'package:taurus/Service/Api/ApiCallResponse.dart';
import 'package:taurus/Service/SharePreferencesService/SharePreferenceService.dart';
import 'package:taurus/Utils/Constants/ApiUrl.dart';
import 'package:taurus/Utils/Constants/KeysConstants.dart';

class GetDoctorPatientsService {
  Future<ApiCallResponse<GetDoctorPatientResponseModel>> callGetDoctorPatientsService(
    BuildContext context,
  ) async {
    try {
      String? encryptedId = await SharedPreferencesService().getString(KeysConstant.encryptedId);
      var doctorProvider = Provider.of<DoctorProvider>(context, listen: false);
      var response =
          await Api().getRequest(ApiUrl.userDoctorsPatient + "/$encryptedId", context, sendToken: true);
      debugPrint("GetDoctorPatientResponse: $response");
      GetDoctorPatientResponseModel responseModel = GetDoctorPatientResponseModel.fromJson(response);
      debugPrint("GetDoctorPatientResponseModel: ${responseModel.toJson()}");
      doctorProvider.setDoctorPatientResponse(responseModel);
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
      print("Error while getting Doctor Patient:: $e");
      return ApiCallResponse.error(e.toString());
    }
  }
}
