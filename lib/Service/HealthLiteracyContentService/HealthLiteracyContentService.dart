import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Model/HealthLiteracyContentModel/HealthLiteracyContentResponseModel.dart';
import 'package:taurus/Provider/HealthLiteracyContentProvider/HealthLiteracyContentProvider.dart';
import 'package:taurus/Service/Api/ApiCallExceptions.dart';
import 'package:taurus/Service/Api/ApiCallFunctions.dart';
import 'package:taurus/Service/Api/ApiCallResponse.dart';
import 'package:taurus/Utils/Constants/ApiUrl.dart';

class HealthLiteracyContentService {
  Future<ApiCallResponse<HealthLiteracyContentResponseModel>> getHealthLiteracyContent(BuildContext context,
      {int? categoryId}) async {
    try {
      var healthLiteracyContentProvider = Provider.of<HealthLiteracyContentProvider>(context, listen: false);
      var response = await Api().getRequest(
          "${ApiUrl.userHealthLiteracyContent}?paginate=false${categoryId != null ? "&category_id=$categoryId" : ""}",
          context,
          sendToken: true);
      debugPrint("HealthLiteracyContentResponse: $response");
      HealthLiteracyContentResponseModel responseModel =
          HealthLiteracyContentResponseModel.fromJson(response);
      debugPrint("HealthLiteracyContentResponseModel: ${responseModel.toJson()}");
      healthLiteracyContentProvider.setHealthLiteracyContentResponse(responseModel);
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
