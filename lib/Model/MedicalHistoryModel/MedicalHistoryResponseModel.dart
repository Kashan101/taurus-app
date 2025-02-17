class MedicalHistoryResponseModel {
  bool? success;
  List<MedicalHistoryData>? data;
  String? error;

  MedicalHistoryResponseModel({this.success, this.data, this.error});

  MedicalHistoryResponseModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <MedicalHistoryData>[];
      json['data'].forEach((v) {
        data!.add(new MedicalHistoryData.fromJson(v));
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

class MedicalHistoryData {
  int? id;
  int? uid;
  String? diseaseName;
  String? fromDate;
  String? toDate;
  String? detail;
  String? cDate;
  String? mName;
  int? days;
  List<String>? mTimes;
  String? toBeTaken;
  String? stillUsing;
  String? note;
  String? createdBy;
  String? deletedAt;
  String? createdAt;
  String? updatedAt;
  String? encryptedId;
  List<Reports>? reports;
  Reports? voiceAudio;

  MedicalHistoryData(
      {this.id,
      this.uid,
      this.diseaseName,
      this.fromDate,
      this.toDate,
      this.detail,
      this.cDate,
      this.mName,
      this.days,
      this.mTimes,
      this.toBeTaken,
      this.stillUsing,
      this.note,
      this.createdBy,
      this.deletedAt,
      this.createdAt,
      this.updatedAt,
      this.encryptedId,
      this.reports,
      this.voiceAudio});

  MedicalHistoryData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    uid = json['uid'];
    diseaseName = json['disease_name'];
    fromDate = json['from_date'];
    toDate = json['to_date'];
    detail = json['detail'];
    cDate = json['c_date'];
    mName = json['m_name'];
    days = json['days'];
    mTimes = json['m_times'].cast<String>();
    toBeTaken = json['to_be_taken'];
    stillUsing = json['still_using'];
    note = json['note'];
    createdBy = json['createdBy'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    encryptedId = json['encrypted_id'];
    if (json['reports'] != null) {
      reports = <Reports>[];
      json['reports'].forEach((v) {
        reports!.add(new Reports.fromJson(v));
      });
    }
    voiceAudio = json['voice_audio'] != null ? new Reports.fromJson(json['voice_audio']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['uid'] = this.uid;
    data['disease_name'] = this.diseaseName;
    data['from_date'] = this.fromDate;
    data['to_date'] = this.toDate;
    data['detail'] = this.detail;
    data['c_date'] = this.cDate;
    data['m_name'] = this.mName;
    data['days'] = this.days;
    data['m_times'] = this.mTimes;
    data['to_be_taken'] = this.toBeTaken;
    data['still_using'] = this.stillUsing;
    data['note'] = this.note;
    data['createdBy'] = this.createdBy;
    data['deleted_at'] = this.deletedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['encrypted_id'] = this.encryptedId;
    if (this.reports != null) {
      data['reports'] = this.reports!.map((v) => v.toJson()).toList();
    }
    if (this.voiceAudio != null) {
      data['voice_audio'] = this.voiceAudio!.toJson();
    }
    return data;
  }
}

class Reports {
  String? path;
  String? type;

  Reports({this.path, this.type});

  Reports.fromJson(Map<String, dynamic> json) {
    path = json['path'];
    type = json['type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['path'] = this.path;
    data['type'] = this.type;
    return data;
  }
}
