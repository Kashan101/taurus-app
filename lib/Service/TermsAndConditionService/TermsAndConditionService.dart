import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Model/TermsAndCondtiotonsResponseModel/TermsAndCondtiotonsResponseModel.dart';
import 'package:taurus/Provider/TermsAndConditionsProvider/TermsAndConditionsProvider.dart';
import 'package:taurus/Service/Api/ApiCallExceptions.dart';
import 'package:taurus/Service/Api/ApiCallFunctions.dart';
import 'package:taurus/Service/Api/ApiCallResponse.dart';
import 'package:taurus/Utils/Constants/ApiUrl.dart';

class TermsAndConditionsService {
  Future<ApiCallResponse<TermsAndConditionsResponseModel>> getTermsAndConditions(BuildContext context,
      {String? params}) async {
    try {
      var termsProvider = Provider.of<TermsAndConditionsProvider>(context, listen: false);
      var response = await Api().getRequest(ApiUrl.termsAndConditions + params!, context, sendToken: true);
      debugPrint("GetTermsAndConditionsResponse: $response");
      TermsAndConditionsResponseModel termsAndConditionsResponseModel =
          TermsAndConditionsResponseModel.fromJson(response);
      debugPrint("GetTermsAndConditionsResponseModel: ${termsAndConditionsResponseModel.toJson()}");
      termsProvider.termsAndConditions(termsAndConditionsResponseModel);
      return ApiCallResponse.completed(termsAndConditionsResponseModel);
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
