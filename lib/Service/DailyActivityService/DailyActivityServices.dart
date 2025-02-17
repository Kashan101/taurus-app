// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:sep3/Model/DailyActivityModel/DailyActivityResponseModel.dart';
// import 'package:sep3/Provider/UserProfileProvider/UserProfileProvider.dart';
// import 'package:sep3/Service/Api/ApiCallExceptions.dart';
// import 'package:sep3/Service/Api/ApiCallFunctions.dart';
// import 'package:sep3/Service/Api/ApiCallResponse.dart';
// import 'package:sep3/Utils/Constants/ApiUrl.dart';
// import 'package:sep3/Utils/globalvariables.dart' as globals;
//
// class DailyActivityServices {
//   Future<ApiCallResponse<DailyActivityResponseModel>> callDailyActivityServices(
//     BuildContext context,
//   ) async {
//     try {
//       var userProfileProvider = Provider.of<UserProfileProvider>(context, listen: false);
//       var response =
//           await Api().getRequest(ApiUrl.userDailyActivity + "/${globals.userProfileId}", context, sendToken: true);
//       debugPrint("DailyActivityResponse: $response");
//       DailyActivityResponseModel responseModel = DailyActivityResponseModel.fromJson(response);
//       debugPrint("DailyActivityResponseModel: ${responseModel.toJson()}");
//       userProfileProvider.setUserDailyActivityResponse(responseModel);
//       return ApiCallResponse.completed(responseModel);
//     } on BadRequestException {
//       return ApiCallResponse.error('Bad Request Exception');
//     } on UnauthorisedException {
//       return ApiCallResponse.error('The User is Un-authorized');
//     } on RequestNotFoundException {
//       return ApiCallResponse.error('Request Not Found');
//     } on UnAuthorizationException {
//       return ApiCallResponse.error('The User is Un-authorized');
//     } on InternalServerException {
//       return ApiCallResponse.error('Internal Server Error');
//     } on ServerNotFoundException {
//       return ApiCallResponse.error('Server Not Available');
//     } on FetchDataException {
//       return ApiCallResponse.error('An Error occurred while Fetching the Data');
//     } catch (e) {
//       return ApiCallResponse.error(e.toString());
//     }
//   }
// }
