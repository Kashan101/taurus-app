import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Model/AppointmentModel/BookAppointmentRequestModel.dart';
import 'package:taurus/Model/AppointmentModel/BookAppointmentResponseModel.dart';
import 'package:taurus/Model/AuthModel/LoginRequestModel.dart';
import 'package:taurus/Model/AuthModel/LoginResponseModel.dart';
import 'package:taurus/Provider/AppointmentProvider/AppointmentProvider.dart';
import 'package:taurus/Provider/AuthProvider/AuthProvider.dart';
import 'package:taurus/Service/Api/ApiCallExceptions.dart';
import 'package:taurus/Service/Api/ApiCallFunctions.dart';
import 'package:taurus/Service/Api/ApiCallResponse.dart';
import 'package:taurus/Service/SharePreferencesService/SharePreferenceService.dart';
import 'package:taurus/Utils/Constants/ApiUrl.dart';
import 'package:taurus/Utils/Constants/KeysConstants.dart';
import 'package:taurus/Utils/globalvariables.dart' as globals;

class BookAppointmentService {
  Future<ApiCallResponse<BookAppointmentResponseModel>> callBookAppointmentService(BuildContext context,
      {String? status, int? appointmentId, int? doctorId, String? reason}) async {
    try {
      var appointmentProvider = Provider.of<AppointmentProvider>(context, listen: false);
      BookAppointmentRequestModel requestModel = BookAppointmentRequestModel(
          appointmentId: appointmentId,
          doctorId: doctorId,
          patientId: globals.userProfileId,
          status: status,
          reason: reason);
      debugPrint("BookAppointmentRequestModel: ${requestModel.toJson()}");
      var response =
          await Api().postRequest(ApiUrl.userAppointment, requestModel.toJson(), context, sendToken: true);
      debugPrint("BookAppointmentResponse: $response");
      BookAppointmentResponseModel responseModel = BookAppointmentResponseModel.fromJson(response);
      debugPrint("BookAppointmentResponseModel: ${responseModel.toJson()}");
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
