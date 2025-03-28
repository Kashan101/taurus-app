import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Model/UserProfileModel/UserProfileResponseModel.dart';
import 'package:taurus/Provider/UserProfileProvider/UserProfileProvider.dart';
import 'package:taurus/Service/Api/ApiCallExceptions.dart';
import 'package:taurus/Service/Api/ApiCallFunctions.dart';
import 'package:taurus/Service/Api/ApiCallResponse.dart';
import 'package:taurus/Utils/Constants/ApiUrl.dart';

import '../FamilyMemberServices/FamilyMembersService.dart';

class GetUserProfileService {
  Future<ApiCallResponse<UserProfileResponseModel>> callGetUserProfileService(
    BuildContext context,
  ) async {
    try {
      var userProfileProvider = Provider.of<UserProfileProvider>(context, listen: false);
      var response = await Api().postRequest(ApiUrl.getUserProfile, {}, context, sendToken: true);
      debugPrint("UserProfileResponse: $response");
      UserProfileResponseModel responseModel = UserProfileResponseModel.fromJson(response);
      debugPrint("UserProfileResponseModel: ${responseModel.toJson()}");
      userProfileProvider.setUserProfileResponse(context, responseModel);
      await FamilyMembersService().getFamilyMembers(context);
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
      print('UserProfileServiceError:: ${e.toString()}');
      return ApiCallResponse.error(e.toString());
    }
  }
}
