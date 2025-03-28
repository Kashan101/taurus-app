import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Model/FAQResponseModel/FAQResponseModel.dart';
import 'package:taurus/Provider/FAQProvider/FAQProvider.dart';

import '../../Utils/Constants/ApiUrl.dart';
import '../Api/ApiCallExceptions.dart';
import '../Api/ApiCallFunctions.dart';
import '../Api/ApiCallResponse.dart';

class FAQService {
  Future<ApiCallResponse<FAQResponseModel>> getTermsAndConditions(BuildContext context) async {
    try {
      var faqProvider = Provider.of<FAQProvider>(context, listen: false);
      var response = await Api().getRequest(ApiUrl.faq, context, sendToken: true);
      debugPrint("FAQResponse: $response");
      FAQResponseModel faqResponseModel = FAQResponseModel.fromJson(response);
      debugPrint("FAQResponseModel: ${faqResponseModel.toJson()}");
      faqProvider.faq(faqResponseModel);
      return ApiCallResponse.completed(faqResponseModel);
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
