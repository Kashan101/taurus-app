import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Model/RequestModel/RequestLogResponseModel.dart';
import 'package:taurus/Provider/RequestLogsProvider/RequestLogsProvider.dart';

import '../../Utils/Constants/ApiUrl.dart';
import '../Api/ApiCallExceptions.dart';
import '../Api/ApiCallFunctions.dart';
import '../Api/ApiCallResponse.dart';

class RequestLogServices {
  Future<ApiCallResponse<RequestLogsResponseModel>> getRequestLogs(BuildContext context) async {
    try {
      var response = await Api().getRequest(ApiUrl.getRequestLogs, context, sendToken: true);
      debugPrint("RequestLogsResponse: $response");
      RequestLogsResponseModel responseModel = RequestLogsResponseModel.fromJson(response);
      debugPrint("RequestLogsResponseModel: ${responseModel.toJson()}");
      context.read<RequestLogsProvider>().setRequestLogs = responseModel;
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
      debugPrint("Error:: ${e.toString()}");
      return ApiCallResponse.error(e.toString());
    }
  }
}
