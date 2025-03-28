import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Model/UserProfileModel/GetAreaResponseModel.dart';
import 'package:taurus/Provider/LocationProvider/LocationProvider.dart';
import 'package:taurus/Service/Api/ApiCallExceptions.dart';
import 'package:taurus/Service/Api/ApiCallFunctions.dart';
import 'package:taurus/Service/Api/ApiCallResponse.dart';
import 'package:taurus/Utils/Constants/ApiUrl.dart';

class GetAreaDataService {
  Future<ApiCallResponse<GetAreaResponseModel>> callGetAreaDataService(BuildContext context,
      {int? tehsilId}) async {
    try {
      var locationProvider = Provider.of<LocationProvider>(context, listen: false);
      var response = await Api().getRequest(
          "${ApiUrl.getAreas}?paginate=false${tehsilId != null ? '&tehsil_id=$tehsilId' : ''}", context,
          sendToken: true);
      debugPrint("GetAreaResponse: $response");
      GetAreaResponseModel responseModel = GetAreaResponseModel.fromJson(response);
      debugPrint("GetAreaResponseModel: ${responseModel.toJson()}");
      locationProvider.setGetAreaResponse(responseModel);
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
