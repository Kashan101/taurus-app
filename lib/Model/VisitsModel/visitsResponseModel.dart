import 'package:taurus/Model/AppointmentModel/AppointmentResponseModel.dart';
import 'package:taurus/Model/PatientsModel/PatientDetailedResponseModel.dart';

class VisitsResponseModel {
  bool? success;
  List<VisitsData>? data;
  dynamic error;

  VisitsResponseModel({this.success, this.data, this.error});

  VisitsResponseModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <VisitsData>[];
      json['data'].forEach((v) {
        data!.add(new VisitsData.fromJson(v));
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

class VisitsData {
  int? id;
  int? uid;
  String? houseNo;
  int? taskId;
  String? date;
  String? detail;
  String? createdBy;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;
  String? encryptedId;
  Task? task;
  Patient? patient;

  VisitsData(
      {this.id,
      this.uid,
      this.houseNo,
      this.taskId,
      this.date,
      this.detail,
      this.createdBy,
      this.deletedAt,
      this.createdAt,
      this.updatedAt,
      this.encryptedId,
      this.task,
      this.patient});

  VisitsData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    uid = json['uid'];
    houseNo = json['house_no'];
    taskId = json['task_id'];
    date = json['date'];
    detail = json['detail'];
    createdBy = json['created_by'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    encryptedId = json['encrypted_id'];
    task = json['task'] != null ? new Task.fromJson(json['task']) : null;
    patient = json['patient'] != null ? new Patient.fromJson(json['patient']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['uid'] = this.uid;
    data['house_no'] = this.houseNo;
    data['task_id'] = this.taskId;
    data['date'] = this.date;
    data['detail'] = this.detail;
    data['created_by'] = this.createdBy;
    data['deleted_at'] = this.deletedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['encrypted_id'] = this.encryptedId;
    if (this.task != null) {
      data['task'] = this.task!.toJson();
    }
    if (this.patient != null) {
      data['patient'] = this.patient!.toJson();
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

  // Reports? file;
  String? encryptedId;
  String? session;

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
      this.session});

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
    // file = json['file'] != null ? new Reports.fromJson(json['file']) : null;
    encryptedId = json['encrypted_id'];
    session = json['session'];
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
    return data;
  }
}
