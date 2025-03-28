import 'package:taurus/Model/MedicalHistoryModel/MedicalHistoryResponseModel.dart' as report;

import '../UserMessagesModel/userMessagesResponseModel.dart';

class TasksResponseModel {
  bool? success;
  List<TasksData>? data;
  Error? error;

  TasksResponseModel({this.success, this.data, this.error});

  TasksResponseModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <TasksData>[];
      json['data'].forEach((v) {
        data!.add(new TasksData.fromJson(v));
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

class TasksData {
  int? id;
  int? taskId;
  int? uid;
  dynamic detail;
  dynamic date;
  String? status;
  String? eDate;
  int? createdBy;
  int? isDeleted;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;
  String? encryptedId;
  Task? task;

  TasksData(
      {this.id,
      this.taskId,
      this.uid,
      this.detail,
      this.date,
      this.status,
      this.eDate,
      this.createdBy,
      this.isDeleted,
      this.deletedAt,
      this.createdAt,
      this.updatedAt,
      this.encryptedId,
      this.task});

  TasksData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    taskId = json['task_id'];
    uid = json['uid'];
    detail = json['detail'];
    date = json['date'];
    status = json['status'];
    eDate = json['e_date'];
    createdBy = json['created_by'];
    isDeleted = json['is_deleted'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    encryptedId = json['encrypted_id'];
    task = json['task'] != null ? new Task.fromJson(json['task']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['task_id'] = this.taskId;
    data['uid'] = this.uid;
    data['detail'] = this.detail;
    data['date'] = this.date;
    data['status'] = this.status;
    data['e_date'] = this.eDate;
    data['created_by'] = this.createdBy;
    data['is_deleted'] = this.isDeleted;
    data['deleted_at'] = this.deletedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['encrypted_id'] = this.encryptedId;
    if (this.task != null) {
      data['task'] = this.task!.toJson();
    }
    return data;
  }
}

class Task {
  int? id;
  dynamic campaignId;
  dynamic surveyId;
  int? districtId;
  int? tehsilId;
  String? type;
  String? title;
  String? sDate;
  String? eDate;
  dynamic note;
  String? desc;
  String? status;
  int? createdBy;
  int? isDeleted;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;

  // report.Reports? file;
  String? encryptedId;
  String? session;
  Campaign? campaign;
  Knowledge? knowledge;

  Task(
      {this.id,
      this.campaignId,
      this.surveyId,
      this.districtId,
      this.tehsilId,
      this.type,
      this.title,
      this.sDate,
      this.eDate,
      this.note,
      this.desc,
      this.status,
      this.createdBy,
      this.isDeleted,
      this.deletedAt,
      this.createdAt,
      this.updatedAt,
      // this.file,
      this.encryptedId,
      this.session,
      this.campaign,
      this.knowledge});

  Task.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    campaignId = json['campaign_id'];
    surveyId = json['survey_id'];
    districtId = json['district_id'];
    tehsilId = json['tehsil_id'];
    type = json['type'];
    title = json['title'];
    sDate = json['s_date'];
    eDate = json['e_date'];
    note = json['note'];
    desc = json['desc'];
    status = json['status'];
    createdBy = json['created_by'];
    isDeleted = json['is_deleted'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    // file = json['file'] != null ? new report.Reports.fromJson(json['file']) : null;
    encryptedId = json['encrypted_id'];
    session = json['session'];
    campaign = json['campaign'] != null ? new Campaign.fromJson(json['campaign']) : null;
    knowledge = json['knowledge'] != null ? new Knowledge.fromJson(json['knowledge']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['campaign_id'] = this.campaignId;
    data['survey_id'] = this.surveyId;
    data['district_id'] = this.districtId;
    data['tehsil_id'] = this.tehsilId;
    data['type'] = this.type;
    data['title'] = this.title;
    data['s_date'] = this.sDate;
    data['e_date'] = this.eDate;
    data['note'] = this.note;
    data['desc'] = this.desc;
    data['status'] = this.status;
    data['created_by'] = this.createdBy;
    data['is_deleted'] = this.isDeleted;
    data['deleted_at'] = this.deletedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    // if (this.file != null) {
    //   data['file'] = this.file!.toJson();
    // }
    data['encrypted_id'] = this.encryptedId;
    data['session'] = this.session;
    if (this.campaign != null) {
      data['campaign'] = this.campaign!.toJson();
    }
    if (this.knowledge != null) {
      data['knowledge'] = this.knowledge!.toJson();
    }
    return data;
  }
}

class Campaign {
  int? id;
  int? districtId;
  int? tehsilId;
  String? title;
  String? startDate;
  String? endDate;
  dynamic description;
  String? status;
  int? createdBy;
  int? isDeleted;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;
  report.Reports? file;
  String? encryptedId;
  String? session;

  Campaign(
      {this.id,
      this.districtId,
      this.tehsilId,
      this.title,
      this.startDate,
      this.endDate,
      this.description,
      this.status,
      this.createdBy,
      this.isDeleted,
      this.deletedAt,
      this.createdAt,
      this.updatedAt,
      this.file,
      this.encryptedId,
      this.session});

  Campaign.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    districtId = json['district_id'];
    tehsilId = json['tehsil_id'];
    title = json['title'];
    startDate = json['start_date'];
    endDate = json['end_date'];
    description = json['description'];
    status = json['status'];
    createdBy = json['created_by'];
    isDeleted = json['is_deleted'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    file = json['file'] != null ? new report.Reports.fromJson(json['file']) : null;
    encryptedId = json['encrypted_id'];
    session = json['session'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['district_id'] = this.districtId;
    data['tehsil_id'] = this.tehsilId;
    data['title'] = this.title;
    data['start_date'] = this.startDate;
    data['end_date'] = this.endDate;
    data['description'] = this.description;
    data['status'] = this.status;
    data['created_by'] = this.createdBy;
    data['is_deleted'] = this.isDeleted;
    data['deleted_at'] = this.deletedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    if (this.file != null) {
      data['file'] = this.file!.toJson();
    }
    data['encrypted_id'] = this.encryptedId;
    data['session'] = this.session;
    return data;
  }
}
