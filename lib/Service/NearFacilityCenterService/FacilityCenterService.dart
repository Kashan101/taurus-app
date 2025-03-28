import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Model/NearByFacilityResponseModel/NearByFacilityResponseModel.dart';
import 'package:taurus/Provider/NearFacilityProvider/NearFacilityCenterProvider.dart';
import 'package:taurus/Provider/UserProfileProvider/UserProfileProvider.dart';

import '../../Utils/Constants/ApiUrl.dart';
import '../Api/ApiCallExceptions.dart';
import '../Api/ApiCallFunctions.dart';
import '../Api/ApiCallResponse.dart';

class FacilityCenterService {
  Future<ApiCallResponse<NearByFacilityResponseModel>> getFacilityCenter(BuildContext context) async {
    try {
      var facilityCenterProvider = Provider.of<NearFacilityCenterProvider>(context, listen: false);
      var userProfileProvider = Provider.of<UserProfileProvider>(context, listen: false);
      var response = await Api().getRequest(
          "${ApiUrl.nearFacilityCenter}?area_id=${userProfileProvider.getUserProfile()?.areaId}", context,
          sendToken: true);
      debugPrint("Near Facility Center APi Response: $response");
      NearByFacilityResponseModel nearByFacilityResponseModel =
          NearByFacilityResponseModel.fromJson(response);
      debugPrint("NearByFacilityResponseModel: ${nearByFacilityResponseModel.toJson()}");
      facilityCenterProvider.setFacilityCenter(nearByFacilityResponseModel);
      return ApiCallResponse.completed(nearByFacilityResponseModel);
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
