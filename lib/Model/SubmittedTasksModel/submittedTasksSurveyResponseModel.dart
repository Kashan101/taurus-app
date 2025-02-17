import '../SurveyFormModel/surveyFormResponseModel.dart';

class SubmittedTasksSurveyResponseModel {
  bool? success;
  SurveyDetailData? data;
  Error? error;

  SubmittedTasksSurveyResponseModel({this.success, this.data, this.error});

  SubmittedTasksSurveyResponseModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? new SurveyDetailData.fromJson(json['data']) : null;
    error = json['error'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['error'] = this.error;
    return data;
  }
}

class SurveyDetailData {
  int? id;
  String? title;
  String? status;
  int? submission;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;
  List<Answers>? answers;
  String? encryptedId;
  String? date;
  List<SurveyQuestions>? questions;

  SurveyDetailData(
      {this.id,
      this.title,
      this.status,
      this.submission,
      this.deletedAt,
      this.createdAt,
      this.updatedAt,
      this.answers,
      this.encryptedId,
      this.date,
      this.questions});

  SurveyDetailData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    status = json['status'];
    submission = json['submission'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    if (json['answers'] != null) {
      answers = <Answers>[];
      json['answers'].forEach((v) {
        answers!.add(new Answers.fromJson(v));
      });
    }
    encryptedId = json['encrypted_id'];
    date = json['date'];
    if (json['questions'] != null) {
      questions = <SurveyQuestions>[];
      json['questions'].forEach((v) {
        questions!.add(new SurveyQuestions.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['status'] = this.status;
    data['submission'] = this.submission;
    data['deleted_at'] = this.deletedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    if (this.answers != null) {
      data['answers'] = this.answers!.map((v) => v.toJson()).toList();
    }
    data['encrypted_id'] = this.encryptedId;
    data['date'] = this.date;
    if (this.questions != null) {
      data['questions'] = this.questions!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Answers {
  int? id;
  int? userId;
  int? patientId;
  int? taskId;
  int? visitId;
  int? formId;
  int? questionId;
  dynamic optionId;
  dynamic answer;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;

  Answers(
      {this.id,
      this.userId,
      this.patientId,
      this.taskId,
      this.visitId,
      this.formId,
      this.questionId,
      this.optionId,
      this.answer,
      this.deletedAt,
      this.createdAt,
      this.updatedAt});

  Answers.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    patientId = json['patient_id'];
    taskId = json['task_id'];
    visitId = json['visit_id'];
    formId = json['form_id'];
    questionId = json['question_id'];
    optionId = json['option_id'];
    answer = json['answer'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['patient_id'] = this.patientId;
    data['task_id'] = this.taskId;
    data['visit_id'] = this.visitId;
    data['form_id'] = this.formId;
    data['question_id'] = this.questionId;
    data['option_id'] = this.optionId;
    data['answer'] = this.answer;
    data['deleted_at'] = this.deletedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
