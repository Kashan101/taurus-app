import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Model/TranslationResponseModel/TranslationResponseModel.dart';
import 'package:taurus/Provider/TranslationProvider/TranslationProvider.dart';
import 'package:taurus/Service/Api/ApiCallFunctions.dart';
import 'package:taurus/Service/Api/ApiCallResponse.dart';
import 'package:taurus/Service/HiveServices/HiveBoxes.dart';
import 'package:taurus/Service/HiveServices/hiveServices.dart';
import 'package:taurus/Utils/Constants/ApiUrl.dart';

import '../Api/ApiCallExceptions.dart';

class TranslationService {
  Future<ApiCallResponse<TranslationResponseModel>>? getTranslation(BuildContext context) async {
    TranslationResponseModel? translationResponseModel;

    try {
      var translationProvider = Provider.of<TranslationProvider>(context, listen: false);
      var response = await Api().getRequest(ApiUrl.translation, context);
      debugPrint("TranslationApiResponse:$response");
      translationResponseModel = TranslationResponseModel.fromJson(response);
      debugPrint("TranslationApiModelResponse:${translationResponseModel.toJson()}");
      translationProvider.setTranslations(translationResponseModel);
      HiveService().putData(response, boxName: localizationBox);
      return ApiCallResponse.completed(translationResponseModel);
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
    } on SocketException {
      debugPrint('No Internet Connection');
      var response = await getData(context);
      return response;
    } catch (e) {
      return ApiCallResponse.error(e.toString());
    }
  }

  Future getData(BuildContext context) async {
    await HiveService().openBox();
    var myJson = localizationBox!.toMap();

    if (myJson.isEmpty) {
      print('No Data');
    } else {
      // try{
      TranslationResponseModel responseModel =
          TranslationResponseModel.fromJson(HiveService().parser(myJson)!);

      context.read<TranslationProvider>().setTranslations(responseModel);
      return ApiCallResponse.completed(responseModel);
      // }catch(e){
      //   print(e.toString());
      // }
    }
  }
}
