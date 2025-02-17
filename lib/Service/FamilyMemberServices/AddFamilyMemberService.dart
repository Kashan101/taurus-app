import 'package:flutter/material.dart';
import 'package:sep3/Model/UserProfileModel/CreateAndUpdateUserProfileResponseModel.dart';
import 'package:sep3/Service/Api/ApiCallExceptions.dart';
import 'package:sep3/Service/Api/ApiCallFunctions.dart';
import 'package:sep3/Service/Api/ApiCallResponse.dart';
import 'package:sep3/Utils/Constants/ApiUrl.dart';

class AddFamilyMemberService {
  Future<ApiCallResponse<UpdateUserProfileResponseModel>> addFamilyMember(
      BuildContext context, dynamic body) async {
    try {
      var response = await Api().postRequest(ApiUrl.userFamilyMember, body, context, sendToken: true);
      debugPrint("UpdateUserProfileResponse: $response");
      UpdateUserProfileResponseModel responseModel = UpdateUserProfileResponseModel.fromJson(response);
      debugPrint("UpdateUserProfileResponseModel: ${responseModel.toJson()}");
      // await GetUserProfileService().callGetUserProfileService(context);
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
