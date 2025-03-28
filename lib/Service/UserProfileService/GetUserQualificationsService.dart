import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Model/UserProfileModel/GetDistrictsResponseModel.dart';
import 'package:taurus/Model/UserProfileModel/GetUserQualificationsResponseModel.dart';
import 'package:taurus/Provider/UserProfileProvider/UserProfileProvider.dart';
import 'package:taurus/Service/Api/ApiCallExceptions.dart';
import 'package:taurus/Service/Api/ApiCallFunctions.dart';
import 'package:taurus/Service/Api/ApiCallResponse.dart';
import 'package:taurus/Utils/Constants/ApiUrl.dart';

class GetUserQualificationsService {
  Future<ApiCallResponse<GetUserQualificationsResponseModel>> callGetUserQualificationsService(
    BuildContext context,
  ) async {
    try {
      var userProfileProvider = Provider.of<UserProfileProvider>(context, listen: false);
      var response = await Api().getRequest(ApiUrl.userQualifications, context, sendToken: true);
      debugPrint("GetUserQualificationsResponse: $response");
      GetUserQualificationsResponseModel responseModel =
          GetUserQualificationsResponseModel.fromJson(response);
      debugPrint("GetUserQualificationsResponseModel: ${responseModel.toJson()}");
      userProfileProvider.setGetQualificationsResponse(responseModel);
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
