import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Model/HouseholdModel/householdStoreResponseModel.dart';
import 'package:taurus/Provider/HouseholdProvider/houselholdProvider.dart';

import '../../Model/HouseholdModel/householdResponseModel.dart';
import '../../Utils/Constants/ApiUrl.dart';
import '../Api/ApiCallExceptions.dart';
import '../Api/ApiCallFunctions.dart';
import '../Api/ApiCallResponse.dart';

class HouseholdServices {
  Future<ApiCallResponse<HouseHoldResponseModel>> getHouseholdList(BuildContext context) async {
    try {
      var response = await Api().getRequest(ApiUrl.getHouseHold, context, sendToken: true);
      debugPrint("HouseHoldResponse: $response");
      HouseHoldResponseModel responseModel = HouseHoldResponseModel.fromJson(response);
      debugPrint("HouseHoldResponseModel: ${responseModel.toJson()}");
      context.read<HouseholdProvider>().setHouseholds = responseModel;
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

  Future<ApiCallResponse<HouseHoldStoreResponseModel>> createHousehold(BuildContext context,
      {required int vcId}) async {
    try {
      var body = {"area_id": vcId};
      var response = await Api().postRequest(ApiUrl.getHouseHold, body, context, sendToken: true);
      debugPrint("HouseHoldResponse: $response");
      HouseHoldStoreResponseModel responseModel = HouseHoldStoreResponseModel.fromJson(response);
      debugPrint("HouseHoldResponseModel: ${responseModel.toJson()}");
      context.read<HouseholdProvider>().setNewHousehold = responseModel;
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
