import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Model/KnowledgeModel/KnowledgeByAIResponseModel.dart';
import 'package:taurus/Model/KnowledgeModel/KnowledgeCategoryResponseModel.dart';
import 'package:taurus/Provider/KnowledgeProvider/KnowledgeProvider.dart';

import '../../Utils/Constants/ApiUrl.dart';
import '../Api/ApiCallExceptions.dart';
import '../Api/ApiCallFunctions.dart';
import '../Api/ApiCallResponse.dart';

class KnowledgeServices {
  Future<ApiCallResponse<KnowledgeCategoryResponseModel>> getKnowledgeCategories(BuildContext context) async {
    try {
      var response = await Api().getRequest("${ApiUrl.getKnowledgeCategories}?paginate=false", context);
      debugPrint("KnowledgeCategoryResponse: $response");
      KnowledgeCategoryResponseModel responseModel = KnowledgeCategoryResponseModel.fromJson(response);
      debugPrint("KnowledgeCategoryResponseModel: ${responseModel.toJson()}");
      context.read<KnowledgeProvider>().setKnowledgeCategories = responseModel;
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

  Future<ApiCallResponse<KnowledgeByAIResponseModel>> getKnowledgeByAI(
      BuildContext context, String searchKeyword) async {
    try {
      var response =
          await Api().getRequest("${ApiUrl.userHealthLiteracyContent}?ai_search=$searchKeyword", context);
      debugPrint("KnowledgeByAIResponse: $response");
      KnowledgeByAIResponseModel responseModel = KnowledgeByAIResponseModel.fromJson(response);
      debugPrint("KnowledgeByAIResponseModel: ${responseModel.toJson()}");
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
