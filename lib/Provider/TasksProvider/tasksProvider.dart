import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Model/SurveyFormModel/surveyFormResponseModel.dart';
import 'package:taurus/Model/TasksModel/TasksResponseModel.dart';
import 'package:taurus/Model/TasksModel/surveySubmitRequestModel.dart' as request;
import 'package:taurus/Service/TasksServices/tasksServices.dart';
import 'package:taurus/Service/UserMessagesServices/UserMessagesServices.dart';
import 'package:taurus/Utils/globalvariables.dart';

import '../../Components/ShowToast/ShowToast.dart';
import '../../Model/SubmittedTasksModel/submittedTasksResponseModel.dart';
import '../../Model/SubmittedTasksModel/submittedTasksSurveyResponseModel.dart';
import '../HouseholdProvider/houselholdProvider.dart';
import '../PatientsProvider/PatientsProvider.dart';
import '../VisitsProvider/visitsProvider.dart';

class TasksProvider extends ChangeNotifier {
  TasksResponseModel? _tasksResponseModel;

  TasksResponseModel? get tasksResponseModel => _tasksResponseModel;

  set setTasksResponse(TasksResponseModel responseModel) {
    _tasksResponseModel = responseModel;
    notifyListeners();
  }

  TasksResponseModel? _newTasksResponseModel;

  TasksResponseModel? get newTasksResponseModel => _newTasksResponseModel;

  set setNewTasksResponse(TasksResponseModel responseModel) {
    _newTasksResponseModel = responseModel;
    notifyListeners();
  }

  SurveyFormResponseModel? _surveyFormResponseModel;

  SurveyFormResponseModel? get surveyFormResponseModel => _surveyFormResponseModel;

  set setSurveyFormResponse(SurveyFormResponseModel responseModel) {
    _surveyFormResponseModel = responseModel;
    notifyListeners();
    initializeDynamicFormList();
  }

  SubmittedTasksResponseModel? _submittedTasksResponseModel;

  SubmittedTasksResponseModel? get submittedTaskResponseModel => _submittedTasksResponseModel;

  set setSubmittedTasks(SubmittedTasksResponseModel? responseModel) {
    _submittedTasksResponseModel = responseModel;
    notifyListeners();
  }

  SubmittedTasksSurveyResponseModel? _submittedTasksSurveyResponseModel;

  SubmittedTasksSurveyResponseModel? get submittedTaskSurveyResponseModel =>
      _submittedTasksSurveyResponseModel;

  set setSubmittedTaskSurveyDetail(SubmittedTasksSurveyResponseModel responseModel) {
    _submittedTasksSurveyResponseModel = responseModel;
    notifyListeners();
  }

  int? selectedTaskId;

  set setTaskId(int val) {
    selectedTaskId = val;
  }

  /// Survey Form

  bool isLoading = false;

  set setLoading(val) {
    isLoading = val;
    notifyListeners();
  }

  List<DynamicForm> dynamicList = [];

  initializeDynamicFormList() {
    var questions = surveyFormResponseModel?.data?.questions?.toList() ?? [];
    for (var q in questions) {
      if (q.type == 'radio' || q.type == 'checkbox') {
        dynamicList.add(DynamicForm(questionId: q.id, questionType: q.type, answer: ''));
      } else if (q.type == 'text' || q.type == 'date') {
        dynamicList.add(DynamicForm(questionId: q.id, questionType: q.type, answer: TextEditingController()));
      }
    }
    notifyListeners();
  }

  updateAnswer(dynamic answer, int questionId, String questionTpe) {
    var index = dynamicList.indexWhere((element) => element.questionId == questionId);
    dynamicList[index] = DynamicForm(questionId: questionId, answer: answer, questionType: questionTpe);
    notifyListeners();
  }

  submitSurveyForm(BuildContext context, int surveyFormId, int messageId) async {
    setLoading = true;
    var visitsProvider = context.read<VisitsProvider>();
    List<request.Form> formList = [];
    print('DynamicListLength:: ${dynamicList.length}');
    for (var df in dynamicList) {
      if (df.questionType == 'text' || df.questionType == 'date') {
        formList.add(request.Form(questionId: df.questionId, answer: df.answer.text));
      } else if (df.questionType != 'text' || df.questionType != 'date') {
        print("QuestionId:: ${df.questionId}, Answer:: ${df.answer}");
        formList.add(request.Form(questionId: df.questionId, answer: [int.parse(df.answer)]));
      } else {
        return;
      }
    }

    request.SurveySubmitRequestModel requestModel = request.SurveySubmitRequestModel(
        userId: userProfileId, formId: surveyFormId, patientId: userProfileId, form: formList);

    debugPrint("RequestModel:: ${requestModel.toJson()}");

    try {
      var response = await TasksServices().submitSurvey(context, requestModel.toJson());
      if (response.responseData != null && response.responseData!.success!) {
        await UserMessagesServices().updateUserMessageStatus(context, messageId, status: true);
        ShowToast().showToast(context, 'Survey Submitted Successfully');
        resetSurvey();
        Navigator.popUntil(context, (route) => route.isFirst);
      } else {
        if (response.responseData?.error != null) {
          // Map<String, dynamic> error = response.responseData?.error;
          ShowToast().showToast(context, response.responseData?.error.toString(), error: true);
        } else {
          ShowToast().showToast(context, 'Something went wrong', error: true);
        }
      }
    } catch (e) {
      debugPrint(e.toString());
      ShowToast().showToast(context, 'something went wrong');
    } finally {
      setLoading = false;
    }
  }

  submitSurveyFormWithVisit(BuildContext context, int surveyFormId) async {
    setLoading = true;
    var visitsProvider = context.read<VisitsProvider>();
    var houseHoldProvider = context.read<HouseholdProvider>();
    var patientsProvider = context.read<PatientsProvider>();
    var visitsResponse = await visitsProvider.addVisit(context);
    if (visitsResponse != null && visitsResponse.data != null) {
      visitsProvider.resetProvider();
      List<request.Form> formList = [];
      print('DynamicListLength:: ${dynamicList.length}');
      for (var df in dynamicList) {
        if (df.questionType == 'text') {
          print("came in text");
          formList.add(request.Form(questionId: df.questionId, answer: df.answer.text));
        } else if (df.questionType != 'text') {
          print("QuestionId:: ${df.questionId}, Answer:: ${df.answer}");
          formList.add(request.Form(questionId: df.questionId, answer: [int.parse(df.answer)]));
        } else {
          return;
        }
      }

      request.SurveySubmitRequestModel requestModel = request.SurveySubmitRequestModel(
          userId: userProfileId,
          taskId: int.parse(visitsResponse.data!.taskId!),
          patientId: patientsProvider.selectedPatientId,
          visitId: visitsResponse.data?.id,
          formId: surveyFormId,
          form: formList);

      debugPrint("RequestModel:: ${requestModel.toJson()}");

      try {
        var response = await TasksServices().submitSurvey(context, requestModel.toJson());
        if (response.responseData != null && response.responseData!.success!) {
          ShowToast().showToast(context, 'Survey Submitted Successfully');
          houseHoldProvider.setHousehold = null;
          patientsProvider.resetProvider();
          resetSurvey();
          Navigator.popUntil(context, (route) => route.isFirst);
        } else {
          if (response.responseData?.error != null) {
            // Map<String, dynamic> error = response.responseData?.error;
            ShowToast().showToast(context, response.responseData?.error.toString(), error: true);
          } else {
            ShowToast().showToast(context, 'Something went wrong', error: true);
          }
        }
      } catch (e) {
        debugPrint(e.toString());
        ShowToast().showToast(context, 'something went wrong');
      } finally {
        setLoading = false;
      }
    } else {
      setLoading = false;
      ShowToast().showToast(context, 'something went wrong while submitting survey');
    }
  }

  resetSurvey() {
    dynamicList.clear();
    notifyListeners();
  }

  Future<DateTime?> selectDate(BuildContext context, {DateTime? initialDate}) async {
    final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: initialDate ?? DateTime.now(),
        firstDate: DateTime.now(),
        lastDate: DateTime(2101));
    if (picked != null) {
      return picked;
    } else {
      return null;
    }
  }
}

class DynamicForm {
  int? questionId;
  String? questionType;
  dynamic answer;

  DynamicForm({this.questionId, this.questionType, this.answer});
}
