import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Model/VisitsModel/visitAddResponseModel.dart';
import 'package:taurus/Model/VisitsModel/visitsResponseModel.dart';
import 'package:taurus/Model/genericResponseModel.dart';
import 'package:taurus/Provider/VisitsProvider/visitsProvider.dart';

import '../../Utils/Constants/ApiUrl.dart';
import '../Api/ApiCallExceptions.dart';
import '../Api/ApiCallFunctions.dart';
import '../Api/ApiCallResponse.dart';

class VisitsServices {
  Future<ApiCallResponse<VisitsResponseModel>> getVisitsList(BuildContext context) async {
    try {
      var response = await Api().getRequest(ApiUrl.getVisits, context, sendToken: true);
      debugPrint("VisitsResponse: $response");
      VisitsResponseModel responseModel = VisitsResponseModel.fromJson(response);
      debugPrint("VisitsResponseModel: ${responseModel.toJson()}");
      context.read<VisitsProvider>().setVisitsList = responseModel;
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
      debugPrint("Visits Error:: ${e.toString()}");
      return ApiCallResponse.error(e.toString());
    }
  }

  Future<ApiCallResponse<VisitAddResponseModel>> addVisit(BuildContext context, var body) async {
    try {
      var response = await Api().postRequest(ApiUrl.addVisit, body, context, sendToken: true);
      debugPrint("VisitAddResponse: $response");
      VisitAddResponseModel responseModel = VisitAddResponseModel.fromJson(response);
      debugPrint("VisitAddResponseModel: ${responseModel.toJson()}");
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
      debugPrint("Add Visit Error:: ${e.toString()}");
      return ApiCallResponse.error(e.toString());
    }
  }
}
