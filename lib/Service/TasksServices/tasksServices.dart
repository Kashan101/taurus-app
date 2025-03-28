import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Model/SubmittedTasksModel/submittedTasksResponseModel.dart';
import 'package:taurus/Model/SubmittedTasksModel/submittedTasksSurveyResponseModel.dart';
import 'package:taurus/Model/SurveyFormModel/surveyFormResponseModel.dart';
import 'package:taurus/Model/TasksModel/TasksResponseModel.dart';
import 'package:taurus/Model/genericResponseModel.dart';
import 'package:taurus/Provider/TasksProvider/tasksProvider.dart';
import 'package:taurus/Utils/globalvariables.dart';

import '../../Utils/Constants/ApiUrl.dart';
import '../Api/ApiCallExceptions.dart';
import '../Api/ApiCallFunctions.dart';
import '../Api/ApiCallResponse.dart';

class TasksServices {
  Future<ApiCallResponse<TasksResponseModel>> getTasksList(BuildContext context,
      {bool isToday = false}) async {
    try {
      var response = await Api().getRequest(
          "${ApiUrl.getTasks}${isToday ? "?dated=today&chw_id=$userProfileId" : ""}", context,
          sendToken: true);
      debugPrint("TasksResponse: $response");
      TasksResponseModel responseModel = TasksResponseModel.fromJson(response);
      debugPrint("TasksResponseModel: ${responseModel.toJson()}");
      if (isToday) {
        context.read<TasksProvider>().setNewTasksResponse = responseModel;
      } else {
        context.read<TasksProvider>().setTasksResponse = responseModel;
      }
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
      debugPrint("Tasks Error:: ${e.toString()}");
      return ApiCallResponse.error(e.toString());
    }
  }

  Future<ApiCallResponse<SurveyFormResponseModel>> getSurveyForm(BuildContext context, int surveyId) async {
    try {
      var response = await Api().getRequest("${ApiUrl.getSurveyForm}/$surveyId", context, sendToken: true);
      debugPrint("SurveyFormResponse: $response");
      SurveyFormResponseModel responseModel = SurveyFormResponseModel.fromJson(response);
      debugPrint("SurveyFormResponseModel: ${responseModel.toJson()}");
      context.read<TasksProvider>().setSurveyFormResponse = responseModel;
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
      debugPrint("Tasks Error:: ${e.toString()}");
      return ApiCallResponse.error(e.toString());
    }
  }

  Future<ApiCallResponse<GenericResponseModel>> submitSurvey(BuildContext context, dynamic body) async {
    try {
      var response = await Api().postRequest(ApiUrl.submitSurvey, body, context, sendToken: true);
      debugPrint("GenericResponse: $response");
      GenericResponseModel responseModel = GenericResponseModel.fromJson(response);
      debugPrint("GenericResponseModel: ${responseModel.toJson()}");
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
      debugPrint("Tasks Error:: ${e.toString()}");
      return ApiCallResponse.error(e.toString());
    }
  }

  Future<ApiCallResponse<SubmittedTasksResponseModel>> getSubmittedTasks(BuildContext context) async {
    try {
      var response = await Api()
          .getRequest("${ApiUrl.submittedSurvey}?user_id=$userProfileId", context, sendToken: true);
      debugPrint("SubmittedTasksResponse: $response");
      SubmittedTasksResponseModel responseModel = SubmittedTasksResponseModel.fromJson(response);
      debugPrint("SubmittedTasksResponseModel:: ${responseModel.toJson()}");
      context.read<TasksProvider>().setSubmittedTasks = responseModel;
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
      debugPrint("Tasks Error:: ${e.toString()}");
      return ApiCallResponse.error(e.toString());
    }
  }

  Future<ApiCallResponse<SubmittedTasksSurveyResponseModel>> getSubmittedTaskDetail(
      BuildContext context, int? surveyId, int? patientId) async {
    try {
      var response = await Api()
          .getRequest("${ApiUrl.getSurveyForm}/$surveyId?patient_id=$patientId", context, sendToken: true);
      debugPrint("SubmittedTasksSurveyResponse: $response");
      SubmittedTasksSurveyResponseModel responseModel = SubmittedTasksSurveyResponseModel.fromJson(response);
      debugPrint("SubmittedTasksSurveyResponseModel:: ${responseModel.toJson()}");
      context.read<TasksProvider>().setSubmittedTaskSurveyDetail = responseModel;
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
      debugPrint("Tasks Error:: ${e.toString()}");
      return ApiCallResponse.error(e.toString());
    }
  }
}
