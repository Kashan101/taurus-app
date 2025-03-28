import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Model/AuthModel/SendOTPRequestModel.dart';
import 'package:taurus/Model/AuthModel/SendOTPResponseModel.dart';
import 'package:taurus/Model/ChatModel/ChatMessageResponseModel.dart';
import 'package:taurus/Provider/AuthProvider/AuthProvider.dart';
import 'package:taurus/Provider/ChatProvider/ChatProvider.dart';
import 'package:taurus/Service/Api/ApiCallExceptions.dart';
import 'package:taurus/Service/Api/ApiCallFunctions.dart';
import 'package:taurus/Service/Api/ApiCallResponse.dart';
import 'package:taurus/Utils/Constants/ApiUrl.dart';

import '../../Model/ChatModel/ChatResponseModel.dart' show ChatResponseModel;

class ChatService {
  Future<ApiCallResponse<dynamic>> callChatService(BuildContext context,
      {required int? receiverId, required String? message}) async {
    try {
      var chatProvider = Provider.of<ChatProvider>(context, listen: false);
      var request = {
        "receiver_id": receiverId, // user id
        "message": message
      };
      print("RequestBody: ${request}");
      var response = await Api().postRequest(ApiUrl.chatMessage, request, context, sendToken: true);
      debugPrint("ChatResponse: ${jsonEncode(response)}");
      ChatMessageResponseModel responseModel = ChatMessageResponseModel.fromJson(response);
      if (responseModel != null && responseModel.data != null) {
        chatProvider.setChatMessageResponse(responseModel);
      }

      return ApiCallResponse.completed(response);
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
