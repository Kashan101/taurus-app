class AppointmentResponseModel {
  bool? success;
  List<AppointmentData>? data;
  dynamic error;

  AppointmentResponseModel({this.success, this.data, this.error});

  AppointmentResponseModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <AppointmentData>[];
      json['data'].forEach((v) {
        data!.add(new AppointmentData.fromJson(v));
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

class AppointmentData {
  int? id;
  int? dutyRoasterId;
  int? doctorId;
  int? patientId;
  String? date;
  dynamic totalFee;
  String? sTime;
  String? eTime;
  String? reason;
  String? cancelledBy;
  String? status;
  int? createdBy;
  int? isDeleted;
  String? deletedAt;
  String? createdAt;
  String? updatedAt;
  String? encryptedId;
  Doctor? doctor;
  Patient? patient;

  AppointmentData(
      {this.id,
      this.dutyRoasterId,
      this.doctorId,
      this.patientId,
      this.date,
      this.totalFee,
      this.patient,
      this.sTime,
      this.eTime,
      this.reason,
      this.cancelledBy,
      this.status,
      this.createdBy,
      this.isDeleted,
      this.deletedAt,
      this.createdAt,
      this.updatedAt,
      this.encryptedId,
      this.doctor});

  AppointmentData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    dutyRoasterId = json['duty_roaster_id'];
    doctorId = json['doctor_id'];
    patientId = json['patient_id'];
    date = json['date'];
    totalFee = json['total_fee'];
    sTime = json['s_time'];
    eTime = json['e_time'];
    reason = json['reason'];
    cancelledBy = json['cancelled_by'];
    status = json['status'];
    createdBy = json['createdBy'];
    isDeleted = json['is_deleted'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    encryptedId = json['encrypted_id'];
    doctor = json['doctor'] != null ? new Doctor.fromJson(json['doctor']) : null;
    patient = json['patient'] != null ? new Patient.fromJson(json['patient']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['duty_roaster_id'] = this.dutyRoasterId;
    data['doctor_id'] = this.doctorId;
    data['patient_id'] = this.patientId;
    data['date'] = this.date;
    data['total_fee'] = this.totalFee;
    data['s_time'] = this.sTime;
    data['e_time'] = this.eTime;
    data['reason'] = this.reason;
    data['cancelled_by'] = this.cancelledBy;
    data['status'] = this.status;
    data['createdBy'] = this.createdBy;
    data['is_deleted'] = this.isDeleted;
    data['deleted_at'] = this.deletedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['encrypted_id'] = this.encryptedId;
    if (this.doctor != null) {
      data['doctor'] = this.doctor!.toJson();
    }
    if (this.patient != null) {
      data['patient'] = this.patient!.toJson();
    }
    return data;
  }
}

class Doctor {
  int? id;
  int? uid;
  int? parentId;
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
  String? address;
  String? relation;
  String? shortBio;
  String? starRating;
  String? maritalStatus;
  String? createdBy;
  String? districtId;
  String? tehsilId;
  String? areaId;
  int? isDeleted;
  String? deletedAt;
  String? createdAt;
  String? updatedAt;
  String? encryptedId;
  String? fullName;
  String? joiningDate;
  String? nameWithArea;
  File? file;
  String? rating;
  Qualification? qualification;
  List<Specializations>? specializations;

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
      this.isDeleted,
      this.deletedAt,
      this.createdAt,
      this.updatedAt,
      this.encryptedId,
      this.fullName,
      this.joiningDate,
      this.nameWithArea,
      this.file,
      this.rating,
      this.qualification,
      this.specializations});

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
    createdBy = json['createdBy'];
    districtId = json['district_id'];
    tehsilId = json['tehsil_id'];
    areaId = json['area_id'];
    isDeleted = json['is_deleted'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    encryptedId = json['encrypted_id'];
    fullName = json['full_name'];
    joiningDate = json['joining_date'];
    nameWithArea = json['name_with_area'];
    file = json['file'] != null ? new File.fromJson(json['file']) : null;
    rating = json['rating'];
    qualification = json['qualification'] != null ? new Qualification.fromJson(json['qualification']) : null;
    if (json['specializations'] != null) {
      specializations = <Specializations>[];
      json['specializations'].forEach((v) {
        specializations!.add(new Specializations.fromJson(v));
      });
    }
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
    data['createdBy'] = this.createdBy;
    data['district_id'] = this.districtId;
    data['tehsil_id'] = this.tehsilId;
    data['area_id'] = this.areaId;
    data['is_deleted'] = this.isDeleted;
    data['deleted_at'] = this.deletedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['encrypted_id'] = this.encryptedId;
    data['full_name'] = this.fullName;
    data['joining_date'] = this.joiningDate;
    data['name_with_area'] = this.nameWithArea;
    if (this.file != null) {
      data['file'] = this.file!.toJson();
    }
    data['rating'] = this.rating;
    if (this.qualification != null) {
      data['qualification'] = this.qualification!.toJson();
    }
    if (this.specializations != null) {
      data['specializations'] = this.specializations!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Patient {
  int? id;
  int? uid;
  int? parentId;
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
  String? address;
  String? relation;
  String? shortBio;
  String? starRating;
  String? maritalStatus;
  String? createdBy;
  String? districtId;
  String? tehsilId;
  String? areaId;
  String? houseNo;
  int? isDeleted;
  String? deletedAt;
  String? createdAt;
  String? updatedAt;
  String? encryptedId;
  String? fullName;
  String? joiningDate;
  String? nameWithArea;
  File? file;
  String? rating;

  Patient(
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
      this.houseNo,
      this.isDeleted,
      this.deletedAt,
      this.createdAt,
      this.updatedAt,
      this.encryptedId,
      this.fullName,
      this.joiningDate,
      this.nameWithArea,
      this.file,
      this.rating});

  Patient.fromJson(Map<String, dynamic> json) {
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
    createdBy = json['createdBy'];
    districtId = json['district_id'];
    tehsilId = json['tehsil_id'];
    areaId = json['area_id'];
    houseNo = json['house_no'];
    isDeleted = json['is_deleted'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    encryptedId = json['encrypted_id'];
    fullName = json['full_name'];
    joiningDate = json['joining_date'];
    nameWithArea = json['name_with_area'];
    file = json['file'] != null ? new File.fromJson(json['file']) : null;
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
    data['createdBy'] = this.createdBy;
    data['district_id'] = this.districtId;
    data['tehsil_id'] = this.tehsilId;
    data['area_id'] = this.areaId;
    data['house_no'] = this.houseNo;
    data['is_deleted'] = this.isDeleted;
    data['deleted_at'] = this.deletedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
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

class File {
  String? path;
  String? type;

  File({this.path, this.type});

  File.fromJson(Map<String, dynamic> json) {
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

class Qualification {
  int? id;
  String? title;
  String? status;
  int? isDeleted;
  String? deletedAt;
  String? createdAt;
  String? updatedAt;
  String? encryptedId;

  Qualification(
      {this.id,
      this.title,
      this.status,
      this.isDeleted,
      this.deletedAt,
      this.createdAt,
      this.updatedAt,
      this.encryptedId});

  Qualification.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    status = json['status'];
    isDeleted = json['is_deleted'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    encryptedId = json['encrypted_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['status'] = this.status;
    data['is_deleted'] = this.isDeleted;
    data['deleted_at'] = this.deletedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['encrypted_id'] = this.encryptedId;
    return data;
  }
}

class Specializations {
  int? id;
  String? title;
  String? status;
  int? isDeleted;
  String? deletedAt;
  String? createdAt;
  String? updatedAt;
  String? encryptedId;
  Pivot? pivot;

  Specializations(
      {this.id,
      this.title,
      this.status,
      this.isDeleted,
      this.deletedAt,
      this.createdAt,
      this.updatedAt,
      this.encryptedId,
      this.pivot});

  Specializations.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    status = json['status'];
    isDeleted = json['is_deleted'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    encryptedId = json['encrypted_id'];
    pivot = json['pivot'] != null ? new Pivot.fromJson(json['pivot']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['status'] = this.status;
    data['is_deleted'] = this.isDeleted;
    data['deleted_at'] = this.deletedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['encrypted_id'] = this.encryptedId;
    if (this.pivot != null) {
      data['pivot'] = this.pivot!.toJson();
    }
    return data;
  }
}

class Pivot {
  int? doctorId;
  int? specializationId;

  Pivot({this.doctorId, this.specializationId});

  Pivot.fromJson(Map<String, dynamic> json) {
    doctorId = json['doctor_id'];
    specializationId = json['specialization_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['doctor_id'] = this.doctorId;
    data['specialization_id'] = this.specializationId;
    return data;
  }
}
