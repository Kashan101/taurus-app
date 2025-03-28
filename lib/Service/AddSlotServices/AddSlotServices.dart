import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Model/DoctorModel/AddSlotRequestModel.dart';
import 'package:taurus/Model/DoctorModel/AddSlotResponseModel.dart';
import 'package:taurus/Provider/DoctorProvider/AddSlotProvider.dart';
import 'package:taurus/Service/Api/ApiCallExceptions.dart';
import 'package:taurus/Service/Api/ApiCallFunctions.dart';
import 'package:taurus/Service/Api/ApiCallResponse.dart';
import 'package:taurus/Utils/Constants/ApiUrl.dart';
import 'package:taurus/Utils/HelperFunction/HelperFunction.dart';
import 'package:taurus/Utils/globalvariables.dart' as globals;

class AddSlotService {
  Future<ApiCallResponse<AddSlotResponseModel>> addDutyRoasterSlots(
      BuildContext context, dynamic body) async {
    try {
      var response = await Api().postRequest(ApiUrl.userDutyRoasters, body, context, sendToken: true);
      debugPrint("AddSlotResponse: $response");
      AddSlotResponseModel responseModel = AddSlotResponseModel.fromJson(response);
      debugPrint("AddSlotResponseModel: ${responseModel.toJson()}");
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

// Future<ApiCallResponse<AddSlotResponseModel>> callBookAppointmentService(BuildContext context,
//     {String? status, int? appointmentId, int? doctorId, String? reason}) async {
//   try {
//     var addSlotProvider = Provider.of<AddSlotProvider>(context, listen: false);
//     List<AppointmentsTime>? appointments = HelperFunction().generateTimeSlots(
//         "${HelperFunction().changeDateTimeFormat("HH:mm", "${addSlotProvider.selectedFromSlotTime}")}",
//         "${HelperFunction().changeDateTimeFormat("HH:mm", "${addSlotProvider.selectedToSlotTime}")}",
//         int.parse(addSlotProvider.selectedSession!));
//     List<DutyRoasters>? dutyRoastersList = [];
//     // if (addSlotProvider.cannotRemovesTheseDates != [] && addSlotProvider.cannotRemovesTheseDates.isNotEmpty) {
//     //   List<DateTime> selectedDates = addSlotProvider.selectedDates;
//     //   for (var dates in addSlotProvider.cannotRemovesTheseDates) {
//     //     if (selectedDates.contains(dates)) {
//     //       selectedDates.remove(dates);
//     //     }
//     //   }
//     //
//     //   for (var dates in selectedDates) {
//     //     dutyRoastersList.add(
//     //         DutyRoasters(date: HelperFunction().changeDateTimeFormat("dd MMM yyyy", "$dates"), appointments: appointments));
//     //   }
//     // } else {
//     //   for (var dates in addSlotProvider.selectedDates) {
//     //     dutyRoastersList.add(
//     //         DutyRoasters(date: HelperFunction().changeDateTimeFormat("dd MMM yyyy", "$dates"), appointments: appointments));
//     //   }
//     // }
//
//     AddDutyRoasterSlotRequestModel requestModel = AddDutyRoasterSlotRequestModel(
//         createdBy: globals.userEncryptedId,
//         doctorId: globals.userEncryptedId,
//         sTime: HelperFunction().changeDateTimeFormat("HH:mm", "${addSlotProvider.selectedFromSlotTime}"),
//         eTime: HelperFunction().changeDateTimeFormat("HH:mm", "${addSlotProvider.selectedToSlotTime}"),
//         session: addSlotProvider.selectedSession,
//         dutyRoasters: dutyRoastersList);
//     debugPrint("AddSlotRequestModel: ${requestModel.toJson()}");
//     var response = await Api().postRequest(ApiUrl.userDutyRoasters, requestModel.toJson(), context, sendToken: true);
//     debugPrint("AddSlotResponse: $response");
//     AddSlotResponseModel responseModel = AddSlotResponseModel.fromJson(response);
//     debugPrint("AddSlotResponseModel: ${responseModel.toJson()}");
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
