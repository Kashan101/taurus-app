class SubmittedTasksResponseModel {
  bool? success;
  List<SubmittedTaskData>? data;
  Error? error;

  SubmittedTasksResponseModel({this.success, this.data, this.error});

  SubmittedTasksResponseModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <SubmittedTaskData>[];
      json['data'].forEach((v) {
        data!.add(new SubmittedTaskData.fromJson(v));
      });
    }
    error = json['error'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['error'] = this.error;
    return data;
  }
}

class SubmittedTaskData {
  int? id;
  int? formId;
  int? userId;
  int? patientId;
  int? isSubmitted;
  int? isSkipped;
  String? createdAt;
  String? updatedAt;
  String? encryptedFormId;
  Form? form;

  SubmittedTaskData(
      {this.id,
      this.formId,
      this.userId,
      this.patientId,
      this.isSubmitted,
      this.isSkipped,
      this.createdAt,
      this.updatedAt,
      this.encryptedFormId,
      this.form});

  SubmittedTaskData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    formId = json['form_id'];
    userId = json['user_id'];
    patientId = json['patient_id'];
    isSubmitted = json['is_submitted'];
    isSkipped = json['is_skipped'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    encryptedFormId = json['encrypted_form_id'];
    form = json['form'] != null ? new Form.fromJson(json['form']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['form_id'] = this.formId;
    data['user_id'] = this.userId;
    data['patient_id'] = this.patientId;
    data['is_submitted'] = this.isSubmitted;
    data['is_skipped'] = this.isSkipped;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['encrypted_form_id'] = this.encryptedFormId;
    if (this.form != null) {
      data['form'] = this.form!.toJson();
    }
    return data;
  }
}

class Form {
  int? id;
  String? title;
  String? status;
  int? submission;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;
  String? encryptedId;
  String? date;

  Form(
      {this.id,
      this.title,
      this.status,
      this.submission,
      this.deletedAt,
      this.createdAt,
      this.updatedAt,
      this.encryptedId,
      this.date});

  Form.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    status = json['status'];
    submission = json['submission'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    encryptedId = json['encrypted_id'];
    date = json['date'];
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
    return data;
  }
}
