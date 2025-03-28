import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Model/UserProfileModel/GetDistrictsResponseModel.dart';
import 'package:taurus/Model/UserProfileModel/FamilyMembersResponseModel.dart';
import 'package:taurus/Provider/LocationProvider/LocationProvider.dart';
import 'package:taurus/Provider/UserProfileProvider/UserProfileProvider.dart';
import 'package:taurus/Service/Api/ApiCallExceptions.dart';
import 'package:taurus/Service/Api/ApiCallFunctions.dart';
import 'package:taurus/Service/Api/ApiCallResponse.dart';
import 'package:taurus/Utils/Constants/ApiUrl.dart';
import 'package:taurus/Utils/globalvariables.dart' as globals;

class FamilyMembersService {
  Future<ApiCallResponse<FamilyMembersResponseModel>> getFamilyMembers(
    BuildContext context,
  ) async {
    try {
      var userProfileProvider = Provider.of<UserProfileProvider>(context, listen: false);
      var response = await Api().getRequest(
          "${ApiUrl.userFamilyMember}?member_id=${globals.userProfileId}", context,
          sendToken: true);
      debugPrint("GetUserFamilyMembersResponse: $response");
      FamilyMembersResponseModel responseModel = FamilyMembersResponseModel.fromJson(response);
      debugPrint("GetUserFamilyMembersResponseModel: ${responseModel.toJson()}");
      userProfileProvider.setUserFamilyMembersResponse(responseModel);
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
