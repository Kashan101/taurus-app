import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Model/UserMessagesModel/userMessageUpdateResquestModel.dart';
import 'package:taurus/Model/genericResponseModel.dart';
import 'package:taurus/Provider/UserMessagesProvider/userMessagesProvider.dart';
import 'package:taurus/Utils/globalvariables.dart';

import '../../Model/UserMessagesModel/userMessagesResponseModel.dart';
import '../../Utils/Constants/ApiUrl.dart';
import '../Api/ApiCallExceptions.dart';
import '../Api/ApiCallFunctions.dart';
import '../Api/ApiCallResponse.dart';

class UserMessagesServices {
  Future<ApiCallResponse<UserMessagesResponseModel>> getUserMessages(BuildContext context) async {
    try {
      var response = await Api()
          .getRequest("${ApiUrl.getUserMessages}${"?patient_id=$userProfileId"}", context, sendToken: true);
      debugPrint("UserMessagesResponse: $response");
      UserMessagesResponseModel responseModel = UserMessagesResponseModel.fromJson(response);
      debugPrint("UserMessagesResponseModel: ${responseModel.toJson()}");
      context.read<UserMessagesProvider>().setUserMessages = responseModel;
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
      debugPrint("UserMessages Error:: ${e.toString()}");
      return ApiCallResponse.error(e.toString());
    }
  }

  Future<ApiCallResponse<GenericResponseModel>> updateUserMessageStatus(
      BuildContext context, int userMessageId,
      {bool isViewed = false, bool status = false}) async {
    try {
      UserMessageUpdateRequestModel requestModel =
          UserMessageUpdateRequestModel(uid: userProfileId, isView: isViewed, status: status);

      debugPrint('UserMessages:: ${requestModel.toJson()}');
      var response = await Api().patchRequest(
          "${ApiUrl.getUserMessages}${"/$userMessageId"}", requestModel.toJson(), context,
          sendToken: true);
      debugPrint("GenericResponse: $response");
      GenericResponseModel responseModel = GenericResponseModel.fromJson(response);
      debugPrint("UserMessagesResponseModel: ${responseModel.toJson()}");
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
      debugPrint("UserMessages Error:: ${e.toString()}");
      return ApiCallResponse.error(e.toString());
    }
  }
}
