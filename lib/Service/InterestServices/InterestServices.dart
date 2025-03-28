import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Model/InterestsModel/InterestsResponseModel.dart';
import 'package:taurus/Provider/InterestsProvider/InterestsProvider.dart';

import '../../Utils/Constants/ApiUrl.dart';
import '../Api/ApiCallExceptions.dart';
import '../Api/ApiCallFunctions.dart';
import '../Api/ApiCallResponse.dart';

class InterestServices {
  Future<ApiCallResponse<InterestsResponseModel>> getInterestLists(BuildContext context) async {
    try {
      var response = await Api().getRequest(ApiUrl.getInterest, context);
      debugPrint("InterestResponse: $response");
      InterestsResponseModel responseModel = InterestsResponseModel.fromJson(response);
      debugPrint("InterestResponseModel: ${responseModel.toJson()}");
      context.read<InterestsProvider>().setInterestsList = responseModel;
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
