import 'package:taurus/Model/PatientsModel/PatientDetailedResponseModel.dart';

class PrescriptionsResponseModel {
  bool? success;
  List<PrescriptionData>? data;
  Error? error;

  PrescriptionsResponseModel({this.success, this.data, this.error});

  PrescriptionsResponseModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <PrescriptionData>[];
      json['data'].forEach((v) {
        data!.add(new PrescriptionData.fromJson(v));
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

class PrescriptionData {
  int? id;
  int? doctorId;
  int? patientId;
  List<String>? diseaseNames;
  List<String>? tests;
  int? createdBy;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;
  String? encryptedId;
  List<Items>? items;
  FollowUp? followUp;
  Doctor? doctor;

  PrescriptionData(
      {this.id,
      this.doctorId,
      this.patientId,
      this.diseaseNames,
      this.tests,
      this.createdBy,
      this.deletedAt,
      this.createdAt,
      this.updatedAt,
      this.encryptedId,
      this.items,
      this.followUp,
      this.doctor});

  PrescriptionData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    doctorId = json['doctor_id'];
    patientId = json['patient_id'];
    diseaseNames = json['disease_names'].cast<String>();
    tests = json['tests'].cast<String>();
    createdBy = json['created_by'];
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
    followUp = json['follow_up'] != null ? new FollowUp.fromJson(json['follow_up']) : null;
    doctor = json['doctor'] != null ? new Doctor.fromJson(json['doctor']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['doctor_id'] = this.doctorId;
    data['patient_id'] = this.patientId;
    data['disease_names'] = this.diseaseNames;
    data['tests'] = this.tests;
    data['created_by'] = this.createdBy;
    data['deleted_at'] = this.deletedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['encrypted_id'] = this.encryptedId;
    if (this.items != null) {
      data['items'] = this.items!.map((v) => v.toJson()).toList();
    }
    if (this.followUp != null) {
      data['follow_up'] = this.followUp!.toJson();
    }
    if (this.doctor != null) {
      data['doctor'] = this.doctor!.toJson();
    }
    return data;
  }
}

class Items {
  int? id;
  int? pId;
  String? mName;
  int? days;
  List<String>? mTimes;
  String? toBeTaken;
  dynamic createdBy;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;
  String? encryptedId;

  Items(
      {this.id,
      this.pId,
      this.mName,
      this.days,
      this.mTimes,
      this.toBeTaken,
      this.createdBy,
      this.deletedAt,
      this.createdAt,
      this.updatedAt,
      this.encryptedId});

  Items.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    pId = json['p_id'];
    mName = json['m_name'];
    days = json['days'];
    mTimes = json['m_times'].cast<String>();
    toBeTaken = json['to_be_taken'];
    createdBy = json['created_by'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    encryptedId = json['encrypted_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['p_id'] = this.pId;
    data['m_name'] = this.mName;
    data['days'] = this.days;
    data['m_times'] = this.mTimes;
    data['to_be_taken'] = this.toBeTaken;
    data['created_by'] = this.createdBy;
    data['deleted_at'] = this.deletedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['encrypted_id'] = this.encryptedId;
    return data;
  }
}

class FollowUp {
  int? id;
  int? pId;
  int? doctorId;
  int? patientId;
  String? date;
  String? note;
  String? createdAt;
  String? updatedAt;
  String? encryptedId;

  FollowUp(
      {this.id,
      this.pId,
      this.doctorId,
      this.patientId,
      this.date,
      this.note,
      this.createdAt,
      this.updatedAt,
      this.encryptedId});

  FollowUp.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    pId = json['p_id'];
    doctorId = json['doctor_id'];
    patientId = json['patient_id'];
    date = json['date'];
    note = json['note'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    encryptedId = json['encrypted_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['p_id'] = this.pId;
    data['doctor_id'] = this.doctorId;
    data['patient_id'] = this.patientId;
    data['date'] = this.date;
    data['note'] = this.note;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['encrypted_id'] = this.encryptedId;
    return data;
  }
}

class Doctor {
  int? id;
  int? uid;
  dynamic parentId;
  String? as;
  String? fName;
  String? lName;
  String? cnic;
  String? email;
  String? phoneNo;
  String? dob;
  String? gender;
  int? age;
  dynamic height;
  dynamic weight;
  String? bloodGroup;
  int? qualificationId;
  dynamic address;
  dynamic relation;
  String? shortBio;
  dynamic starRating;
  String? maritalStatus;
  String? createdBy;
  String? districtId;
  String? tehsilId;
  String? areaId;
  List<Interests>? interests;
  dynamic houseNo;
  int? isDeleted;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;
  int? recentAppointmentsCount;
  String? encryptedId;
  String? fullName;
  String? joiningDate;
  String? nameWithArea;
  Reports? file;
  String? rating;

  Doctor(
      {this.id,
      this.uid,
      this.parentId,
      this.as,
      this.fName,
      this.lName,
      this.cnic,
      this.email,
      this.phoneNo,
      this.dob,
      this.gender,
      this.age,
      this.height,
      this.weight,
      this.bloodGroup,
      this.qualificationId,
      this.address,
      this.relation,
      this.shortBio,
      this.starRating,
      this.maritalStatus,
      this.createdBy,
      this.districtId,
      this.tehsilId,
      this.areaId,
      this.interests,
      this.houseNo,
      this.isDeleted,
      this.deletedAt,
      this.createdAt,
      this.updatedAt,
      this.recentAppointmentsCount,
      this.encryptedId,
      this.fullName,
      this.joiningDate,
      this.nameWithArea,
      this.file,
      this.rating});

  Doctor.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    uid = json['uid'];
    parentId = json['parent_id'];
    as = json['as'];
    fName = json['f_name'];
    lName = json['l_name'];
    cnic = json['cnic'];
    email = json['email'];
    phoneNo = json['phone_no'];
    dob = json['dob'];
    gender = json['gender'];
    age = json['age'];
    height = json['height'];
    weight = json['weight'];
    bloodGroup = json['blood_group'];
    qualificationId = json['qualification_id'];
    address = json['address'];
    relation = json['relation'];
    shortBio = json['short_bio'];
    starRating = json['star_rating'];
    maritalStatus = json['marital_status'];
    createdBy = json['created_by'];
    districtId = json['district_id'];
    tehsilId = json['tehsil_id'];
    areaId = json['area_id'];
    if (json['interests'] != null) {
      interests = <Interests>[];
      json['interests'].forEach((v) {
        interests!.add(new Interests.fromJson(v));
      });
    }
    houseNo = json['house_no'];
    isDeleted = json['is_deleted'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    recentAppointmentsCount = json['recent_appointments_count'];
    encryptedId = json['encrypted_id'];
    fullName = json['full_name'];
    joiningDate = json['joining_date'];
    nameWithArea = json['name_with_area'];
    file = json['file'] != null ? new Reports.fromJson(json['file']) : null;
    rating = json['rating'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['uid'] = this.uid;
    data['parent_id'] = this.parentId;
    data['as'] = this.as;
    data['f_name'] = this.fName;
    data['l_name'] = this.lName;
    data['cnic'] = this.cnic;
    data['email'] = this.email;
    data['phone_no'] = this.phoneNo;
    data['dob'] = this.dob;
    data['gender'] = this.gender;
    data['age'] = this.age;
    data['height'] = this.height;
    data['weight'] = this.weight;
    data['blood_group'] = this.bloodGroup;
    data['qualification_id'] = this.qualificationId;
    data['address'] = this.address;
    data['relation'] = this.relation;
    data['short_bio'] = this.shortBio;
    data['star_rating'] = this.starRating;
    data['marital_status'] = this.maritalStatus;
    data['created_by'] = this.createdBy;
    data['district_id'] = this.districtId;
    data['tehsil_id'] = this.tehsilId;
    data['area_id'] = this.areaId;
    if (this.interests != null) {
      data['interests'] = this.interests!.map((v) => v.toJson()).toList();
    }
    data['house_no'] = this.houseNo;
    data['is_deleted'] = this.isDeleted;
    data['deleted_at'] = this.deletedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['recent_appointments_count'] = this.recentAppointmentsCount;
    data['encrypted_id'] = this.encryptedId;
    data['full_name'] = this.fullName;
    data['joining_date'] = this.joiningDate;
    data['name_with_area'] = this.nameWithArea;
    if (this.file != null) {
      data['file'] = this.file!.toJson();
    }
    data['rating'] = this.rating;
    return data;
  }
}
