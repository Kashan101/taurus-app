class DailyActivityResponseModel {
  bool? success;
  Data? data;
  String? error;

  DailyActivityResponseModel({this.success, this.data, this.error});

  DailyActivityResponseModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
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

class Data {
  Prescription? prescription;
  MedicalHistory? medicalHistory;

  Data({this.prescription, this.medicalHistory});

  Data.fromJson(Map<String, dynamic> json) {
    prescription = json['prescription'] != null ? new Prescription.fromJson(json['prescription']) : null;
    medicalHistory =
        json['medicalHistory'] != null ? new MedicalHistory.fromJson(json['medicalHistory']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.prescription != null) {
      data['prescription'] = this.prescription!.toJson();
    }
    if (this.medicalHistory != null) {
      data['medicalHistory'] = this.medicalHistory!.toJson();
    }
    return data;
  }
}

class Prescription {
  int? id;
  int? mhId;
  int? doctorId;
  int? patientId;
  String? diseaseName;
  String? fromDate;
  String? toDate;
  String? detail;
  String? stillUsing;
  String? createdBy;
  String? deletedAt;
  String? createdAt;
  String? updatedAt;
  String? encryptedId;
  List<Items>? items;

  Prescription(
      {this.id,
      this.mhId,
      this.doctorId,
      this.patientId,
      this.diseaseName,
      this.fromDate,
      this.toDate,
      this.detail,
      this.stillUsing,
      this.createdBy,
      this.deletedAt,
      this.createdAt,
      this.updatedAt,
      this.encryptedId,
      this.items});

  Prescription.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    mhId = json['mh_id'];
    doctorId = json['doctor_id'];
    patientId = json['patient_id'];
    diseaseName = json['disease_name'];
    fromDate = json['from_date'];
    toDate = json['to_date'];
    detail = json['detail'];
    stillUsing = json['still_using'];
    createdBy = json['createdBy'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    encryptedId = json['encrypted_id'];
    if (json['items'] != null) {
      items = <Items>[];
      json['items'].forEach((v) {
        items!.add(new Items.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['mh_id'] = this.mhId;
    data['doctor_id'] = this.doctorId;
    data['patient_id'] = this.patientId;
    data['disease_name'] = this.diseaseName;
    data['from_date'] = this.fromDate;
    data['to_date'] = this.toDate;
    data['detail'] = this.detail;
    data['still_using'] = this.stillUsing;
    data['createdBy'] = this.createdBy;
    data['deleted_at'] = this.deletedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['encrypted_id'] = this.encryptedId;
    if (this.items != null) {
      data['items'] = this.items!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Items {
  int? id;
  int? prescriptionId;
  String? cDate;
  String? mName;
  int? days;
  String? mTime;
  String? toBeTaken;
  String? note;
  String? createdBy;
  String? deletedAt;
  String? createdAt;
  String? updatedAt;
  String? encryptedId;

  Items(
      {this.id,
      this.prescriptionId,
      this.cDate,
      this.mName,
      this.days,
      this.mTime,
      this.toBeTaken,
      this.note,
      this.createdBy,
      this.deletedAt,
      this.createdAt,
      this.updatedAt,
      this.encryptedId});

  Items.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    prescriptionId = json['prescription_id'];
    cDate = json['c_date'];
    mName = json['m_name'];
    days = json['days'];
    mTime = json['m_time'];
    toBeTaken = json['to_be_taken'];
    note = json['note'];
    createdBy = json['createdBy'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    encryptedId = json['encrypted_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['prescription_id'] = this.prescriptionId;
    data['c_date'] = this.cDate;
    data['m_name'] = this.mName;
    data['days'] = this.days;
    data['m_time'] = this.mTime;
    data['to_be_taken'] = this.toBeTaken;
    data['note'] = this.note;
    data['createdBy'] = this.createdBy;
    data['deleted_at'] = this.deletedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['encrypted_id'] = this.encryptedId;
    return data;
  }
}

class MedicalHistory {
  int? id;
  int? uid;
  String? diseaseName;
  String? fromDate;
  String? toDate;
  String? detail;
  String? cDate;
  String? mName;
  int? days;
  String? mTime;
  String? toBeTaken;
  String? stillUsing;
  String? note;
  String? createdBy;
  String? deletedAt;
  String? createdAt;
  String? updatedAt;
  String? encryptedId;
  String? voiceAudio;
  String? prescription;

  MedicalHistory(
      {this.id,
      this.uid,
      this.diseaseName,
      this.fromDate,
      this.toDate,
      this.detail,
      this.cDate,
      this.mName,
      this.days,
      this.mTime,
      this.toBeTaken,
      this.stillUsing,
      this.note,
      this.createdBy,
      this.deletedAt,
      this.createdAt,
      this.updatedAt,
      this.encryptedId,
      this.voiceAudio,
      this.prescription});

  MedicalHistory.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    uid = json['uid'];
    diseaseName = json['disease_name'];
    fromDate = json['from_date'];
    toDate = json['to_date'];
    detail = json['detail'];
    cDate = json['c_date'];
    mName = json['m_name'];
    days = json['days'];
    mTime = json['m_time'];
    toBeTaken = json['to_be_taken'];
    stillUsing = json['still_using'];
    note = json['note'];
    createdBy = json['createdBy'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    encryptedId = json['encrypted_id'];
    voiceAudio = json['voice_audio'];
    prescription = json['prescription'];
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
    data['m_time'] = this.mTime;
    data['to_be_taken'] = this.toBeTaken;
    data['still_using'] = this.stillUsing;
    data['note'] = this.note;
    data['createdBy'] = this.createdBy;
    data['deleted_at'] = this.deletedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['encrypted_id'] = this.encryptedId;
    data['voice_audio'] = this.voiceAudio;
    data['prescription'] = this.prescription;
    return data;
  }
}
