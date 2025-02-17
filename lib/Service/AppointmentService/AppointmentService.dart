import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sep3/Model/AppointmentModel/AppointmentResponseModel.dart';
import 'package:sep3/Model/AppointmentModel/DoctorOngoingAppointmentsResponseModel.dart';
import 'package:sep3/Model/genericResponseModel.dart';
import 'package:sep3/Provider/AppointmentProvider/AppointmentProvider.dart';
import 'package:sep3/Service/Api/ApiCallExceptions.dart';
import 'package:sep3/Service/Api/ApiCallFunctions.dart';
import 'package:sep3/Service/Api/ApiCallResponse.dart';
import 'package:sep3/Utils/Constants/ApiUrl.dart';
import 'package:sep3/Utils/globalvariables.dart';

class AppointmentService {
  Future<ApiCallResponse<AppointmentResponseModel>> getAppointments(BuildContext context,
      {String? prams,
      bool getAppointmentSlots = false,
      bool getCompleteAppointment = false,
      bool getCancelAppointment = false,
      bool getRecentSessions = false,
      bool isOngoingAppointments = false}) async {
    try {
      var appointmentProvider = Provider.of<AppointmentProvider>(context, listen: false);
      var response = await Api().getRequest(ApiUrl.userAppointment + prams! ?? "", context, sendToken: true);
      debugPrint("AppointmentResponse: $response");
      AppointmentResponseModel responseModel = AppointmentResponseModel.fromJson(response);
      debugPrint("AppointmentResponseModel: ${responseModel.toJson()}");
      appointmentProvider.setAppointmentResponse(responseModel,
          appointmentSlots: getAppointmentSlots,
          getCompleteAppointment: getCompleteAppointment,
          getCancelAppointment: getCancelAppointment,
          getRecentSessions: getRecentSessions,
          isOngoingAppointments: isOngoingAppointments);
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
      print("Error while getting Appointments:: $e");
      return ApiCallResponse.error(e.toString());
    }
  }

  Future<ApiCallResponse<GenericResponseModel>> bookOrCancelAppointment(
      BuildContext context, dynamic body) async {
    try {
      var response = await Api().postRequest(ApiUrl.userAppointment, body, context, sendToken: true);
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
      return ApiCallResponse.error(e.toString());
    }
  }

// Future<ApiCallResponse<DoctorOngoingAppointmentsResponseModel>> getOngoingAppointments(BuildContext context) async {
//   try {
//     var appointmentProvider = Provider.of<AppointmentProvider>(context, listen: false);
//     var response = await Api().getRequest("${ApiUrl.onGoingAppointments}/$userProfileId", context, sendToken: true);
//     debugPrint("DoctorOngoingAppointmentsResponse: $response");
//     DoctorOngoingAppointmentsResponseModel responseModel = DoctorOngoingAppointmentsResponseModel.fromJson(response);
//     debugPrint("DoctorOngoingAppointmentsResponseModel: ${responseModel.toJson()}");
//     appointmentProvider.setOngoingAppointmentsResponse = responseModel;
//     return ApiCallResponse.completed(responseModel);
//   } on BadRequestException {
//     return ApiCallResponse.error('Bad Request Exception');
//   } on UnauthorisedException {
//     return ApiCallResponse.error('The User is Un-authorized');
//   } on RequestNotFoundException {
//     return ApiCallResponse.error('Request Not Found');
//   } on UnAuthorizationException {
//     return ApiCallResponse.error('The User is Un-authorized');
//   } on InternalServerException {
//     return ApiCallResponse.error('Internal Server Error');
//   } on ServerNotFoundException {
//     return ApiCallResponse.error('Server Not Available');
//   } on FetchDataException {
//     return ApiCallResponse.error('An Error occurred while Fetching the Data');
//   } catch (e) {
//     return ApiCallResponse.error(e.toString());
//   }
// }
}
