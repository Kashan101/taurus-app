import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sep3/Model/UserProfileModel/GetDistrictsResponseModel.dart';
import 'package:sep3/Provider/LocationProvider/LocationProvider.dart';
import 'package:sep3/Provider/UserProfileProvider/UserProfileProvider.dart';
import 'package:sep3/Service/Api/ApiCallExceptions.dart';
import 'package:sep3/Service/Api/ApiCallFunctions.dart';
import 'package:sep3/Service/Api/ApiCallResponse.dart';
import 'package:sep3/Utils/Constants/ApiUrl.dart';

class GetDistrictsDataService {
  Future<ApiCallResponse<GetDistrictsResponseModel>> callGetDistrictsDataService(
    BuildContext context,
  ) async {
    try {
      var locationProvider = Provider.of<LocationProvider>(context, listen: false);
      var response =
          await Api().getRequest(ApiUrl.getDistricts + "?paginate=false", context, sendToken: true);
      debugPrint("GetDistrictsResponse: $response");
      GetDistrictsResponseModel responseModel = GetDistrictsResponseModel.fromJson(response);
      debugPrint("GetDistrictsResponseModel: ${responseModel.toJson()}");
      locationProvider.setGetDistrictsResponse(responseModel);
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
