import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Model/DoctorModel/GetDoctorSlotResponseModel.dart';
import 'package:taurus/Provider/DoctorProvider/AddSlotProvider.dart';
import 'package:taurus/Service/Api/ApiCallExceptions.dart';
import 'package:taurus/Service/Api/ApiCallFunctions.dart';
import 'package:taurus/Service/Api/ApiCallResponse.dart';
import 'package:taurus/Service/SharePreferencesService/SharePreferenceService.dart';
import 'package:taurus/Utils/Constants/ApiUrl.dart';
import 'package:taurus/Utils/Constants/KeysConstants.dart';

class GetDoctorSlotService {
  Future<ApiCallResponse<GetDoctorSlotResponseModel>> callGetDoctorSlotService(
    BuildContext context,
  ) async {
    try {
      String? encryptedId = await SharedPreferencesService().getString(KeysConstant.encryptedId);
      var addSlotProvider = Provider.of<AddSlotProvider>(context, listen: false);
      var response =
          await Api().getRequest(ApiUrl.userDutyRoasters + "/$encryptedId", context, sendToken: true);
      debugPrint("GetDoctorSlotResponse: $response");
      GetDoctorSlotResponseModel responseModel = GetDoctorSlotResponseModel.fromJson(response);
      debugPrint("GetDoctorSlotResponseModel: ${responseModel.toJson()}");
      addSlotProvider.setDoctorSlotResponse(responseModel);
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
      print("Error while getting Doctor Slots:: $e");
      return ApiCallResponse.error(e.toString());
    }
  }
}
