import 'package:flutter/material.dart';
import 'package:sep3/Model/RatingModel/UserRatingRequestModel.dart';
import 'package:sep3/Model/RatingModel/UserRatingResponseModel.dart';
import 'package:sep3/Service/Api/ApiCallExceptions.dart';
import 'package:sep3/Service/Api/ApiCallFunctions.dart';
import 'package:sep3/Service/Api/ApiCallResponse.dart';
import 'package:sep3/Utils/Constants/ApiUrl.dart';

class RatingService {
  Future<ApiCallResponse<UserRatingResponseModel>> callRatingService(BuildContext context,
      {String? rating, int? doctorId, String? comment}) async {
    try {
      UserRatingRequestModel requestModel =
          UserRatingRequestModel(uid: doctorId, rating: rating, msg: comment);
      debugPrint("UserRatingRequestModel: ${requestModel.toJson()}");
      var response =
          await Api().postRequest(ApiUrl.userRating, requestModel.toJson(), context, sendToken: true);
      debugPrint("UserRatingResponse: $response");
      UserRatingResponseModel responseModel = UserRatingResponseModel.fromJson(response);
      debugPrint("UserRatingResponseModel: ${responseModel.toJson()}");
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
