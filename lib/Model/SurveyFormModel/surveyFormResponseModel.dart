class SurveyFormResponseModel {
  bool? success;
  SurveyFormData? data;
  Error? error;

  SurveyFormResponseModel({this.success, this.data, this.error});

  SurveyFormResponseModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? new SurveyFormData.fromJson(json['data']) : null;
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

class SurveyFormData {
  int? id;
  String? title;
  String? status;
  int? submission;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;
  String? encryptedId;
  String? date;
  List<SurveyQuestions>? questions;

  SurveyFormData(
      {this.id,
      this.title,
      this.status,
      this.submission,
      this.deletedAt,
      this.createdAt,
      this.updatedAt,
      this.encryptedId,
      this.date,
      this.questions});

  SurveyFormData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    status = json['status'];
    submission = json['submission'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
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
    data['encrypted_id'] = this.encryptedId;
    data['date'] = this.date;
    if (this.questions != null) {
      data['questions'] = this.questions!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class SurveyQuestions {
  int? id;
  int? formId;
  String? title;
  String? type;
  int? hasOptions;
  int? isRequired;
  List<Options>? options;

  SurveyQuestions(
      {this.id, this.formId, this.title, this.type, this.hasOptions, this.isRequired, this.options});

  SurveyQuestions.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    formId = json['form_id'];
    title = json['title'];
    type = json['type'];
    hasOptions = json['has_options'];
    isRequired = json['is_required'];
    if (json['options'] != null) {
      options = <Options>[];
      json['options'].forEach((v) {
        options!.add(new Options.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['form_id'] = this.formId;
    data['title'] = this.title;
    data['type'] = this.type;
    data['has_options'] = this.hasOptions;
    data['is_required'] = this.isRequired;
    if (this.options != null) {
      data['options'] = this.options!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Options {
  int? id;
  int? questionId;
  String? title;
  Null? deletedAt;
  String? createdAt;
  String? updatedAt;

  Options({this.id, this.questionId, this.title, this.deletedAt, this.createdAt, this.updatedAt});

  Options.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    questionId = json['question_id'];
    title = json['title'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['question_id'] = this.questionId;
    data['title'] = this.title;
    data['deleted_at'] = this.deletedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
