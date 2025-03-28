import 'package:taurus/Model/AppointmentModel.dart';
import 'package:taurus/Model/AppointmentModel/AppointmentResponseModel.dart';
import 'package:taurus/Model/PrescriptionModel/PrescriptionResponseModel.dart';

class PatientDetailedResponseModel {
  bool? success;
  PatientDetailedData? data;
  Error? error;

  PatientDetailedResponseModel({this.success, this.data, this.error});

  PatientDetailedResponseModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? new PatientDetailedData.fromJson(json['data']) : null;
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

class PatientDetailedData {
  int? id;
  int? uid;
  int? cityId;
  String? city;
  String? state;
  String? country;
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
  dynamic qualificationId;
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
  List<AppointmentData>? appointments;
  List<Reports>? reports;
  String? encryptedId;
  String? fullName;
  String? joiningDate;
  String? nameWithArea;
  Reports? file;
  String? rating;
  List<MedicalHistories>? medicalHistories;
  List<PrescriptionData>? patientPrescriptions;
  District? district;
  Tehsil? tehsil;
  Areas? areas;
  dynamic qualification;

  PatientDetailedData(
      {this.id,
      this.uid,
      this.cityId,
      this.city,
      this.state,
      this.country,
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
      this.appointments,
      this.reports,
      this.encryptedId,
      this.fullName,
      this.joiningDate,
      this.nameWithArea,
      this.file,
      this.rating,
      this.medicalHistories,
      this.patientPrescriptions,
      this.district,
      this.tehsil,
      this.areas,
      this.qualification});

  PatientDetailedData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    uid = json['uid'];
    cityId = json['city_id'];
    state = json['state'];
    city = json['city'];
    country = json['country'];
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
    if (json['appointments'] != null) {
      appointments = <AppointmentData>[];
      json['appointments'].forEach((v) {
        appointments!.add(new AppointmentData.fromJson(v));
      });
    }
    if (json['reports'] != null) {
      reports = <Reports>[];
      json['reports'].forEach((v) {
        reports!.add(new Reports.fromJson(v));
      });
    }
    encryptedId = json['encrypted_id'];
    fullName = json['full_name'];
    joiningDate = json['joining_date'];
    nameWithArea = json['name_with_area'];
    file = json['file'] != null ? new Reports.fromJson(json['file']) : null;
    rating = json['rating'];
    if (json['medical_histories'] != null) {
      medicalHistories = <MedicalHistories>[];
      json['medical_histories'].forEach((v) {
        medicalHistories!.add(new MedicalHistories.fromJson(v));
      });
    }
    if (json['patient_prescriptions'] != null) {
      patientPrescriptions = <PrescriptionData>[];
      json['patient_prescriptions'].forEach((v) {
        patientPrescriptions!.add(new PrescriptionData.fromJson(v));
      });
    }
    district = json['district'] != null ? new District.fromJson(json['district']) : null;
    tehsil = json['tehsil'] != null ? new Tehsil.fromJson(json['tehsil']) : null;
    areas = json['areas'] != null ? new Areas.fromJson(json['areas']) : null;
    qualification = json['qualification'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['uid'] = this.uid;
    data['city_id'] = this.cityId;
    data['city'] = this.city;
    data['country'] = this.country;
    data['state'] = this.state;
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
    if (this.appointments != null) {
      data['appointments'] = this.appointments!.map((v) => v.toJson()).toList();
    }
    if (this.reports != null) {
      data['reports'] = this.reports!.map((v) => v.toJson()).toList();
    }
    data['encrypted_id'] = this.encryptedId;
    data['full_name'] = this.fullName;
    data['joining_date'] = this.joiningDate;
    data['name_with_area'] = this.nameWithArea;
    if (this.file != null) {
      data['file'] = this.file!.toJson();
    }
    data['rating'] = this.rating;
    if (this.medicalHistories != null) {
      data['medical_histories'] = this.medicalHistories!.map((v) => v.toJson()).toList();
    }
    if (this.patientPrescriptions != null) {
      data['patient_prescriptions'] = this.patientPrescriptions!.map((v) => v.toJson()).toList();
    }
    if (this.district != null) {
      data['district'] = this.district!.toJson();
    }
    if (this.tehsil != null) {
      data['tehsil'] = this.tehsil!.toJson();
    }
    if (this.areas != null) {
      data['areas'] = this.areas!.toJson();
    }
    data['qualification'] = this.qualification;
    return data;
  }
}

class Interests {
  int? id;
  String? title;
  String? encryptedId;

  Interests({this.id, this.title, this.encryptedId});

  Interests.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    encryptedId = json['encrypted_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['encrypted_id'] = this.encryptedId;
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

class MedicalHistories {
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
  int? createdBy;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;
  String? encryptedId;
  List<Reports>? reports;
  dynamic voiceAudio;
  dynamic prescription;

  // List<Null>? audios;
  // List<Null>? prescriptions;

  MedicalHistories({
    this.id,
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
    this.voiceAudio,
    this.prescription,
    // this.audios,
    // this.prescriptions
  });

  MedicalHistories.fromJson(Map<String, dynamic> json) {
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
    createdBy = json['created_by'];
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
    voiceAudio = json['voice_audio'];
    prescription = json['prescription'];
    // if (json['audios'] != null) {
    //   audios = <Null>[];
    //   json['audios'].forEach((v) {
    //     audios!.add(new Null.fromJson(v));
    //   });
    // }
    // if (json['prescriptions'] != null) {
    //   prescriptions = <Null>[];
    //   json['prescriptions'].forEach((v) {
    //     prescriptions!.add(new Null.fromJson(v));
    //   });
    // }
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
    data['created_by'] = this.createdBy;
    data['deleted_at'] = this.deletedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['encrypted_id'] = this.encryptedId;
    if (this.reports != null) {
      data['reports'] = this.reports!.map((v) => v.toJson()).toList();
    }
    data['voice_audio'] = this.voiceAudio;
    data['prescription'] = this.prescription;
    // if (this.audios != null) {
    //   data['audios'] = this.audios!.map((v) => v.toJson()).toList();
    // }
    // if (this.prescriptions != null) {
    //   data['prescriptions'] =
    //       this.prescriptions!.map((v) => v.toJson()).toList();
    // }
    return data;
  }
}

class PatientPrescriptions {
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
  Doctor? doctor;

  PatientPrescriptions(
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
      this.doctor});

  PatientPrescriptions.fromJson(Map<String, dynamic> json) {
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
    if (this.doctor != null) {
      data['doctor'] = this.doctor!.toJson();
    }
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

class District {
  int? id;
  String? title;
  String? createdBy;
  int? status;
  String? createdAt;
  String? updatedAt;
  dynamic deletedAt;
  String? encryptedId;

  District(
      {this.id,
      this.title,
      this.createdBy,
      this.status,
      this.createdAt,
      this.updatedAt,
      this.deletedAt,
      this.encryptedId});

  District.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    createdBy = json['created_by'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    encryptedId = json['encrypted_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['created_by'] = this.createdBy;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    data['encrypted_id'] = this.encryptedId;
    return data;
  }
}

class Tehsil {
  int? id;
  String? districtId;
  String? createdBy;
  String? title;
  int? status;
  String? createdAt;
  String? updatedAt;
  dynamic deletedAt;
  String? encryptedId;

  Tehsil(
      {this.id,
      this.districtId,
      this.createdBy,
      this.title,
      this.status,
      this.createdAt,
      this.updatedAt,
      this.deletedAt,
      this.encryptedId});

  Tehsil.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    districtId = json['district_id'];
    createdBy = json['created_by'];
    title = json['title'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    encryptedId = json['encrypted_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['district_id'] = this.districtId;
    data['created_by'] = this.createdBy;
    data['title'] = this.title;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    data['encrypted_id'] = this.encryptedId;
    return data;
  }
}

class Areas {
  int? id;
  String? tehsilId;
  String? districtId;
  String? createdBy;
  String? title;
  String? lat;
  String? long;
  int? status;
  String? createdAt;
  String? updatedAt;
  dynamic deletedAt;
  String? encryptedId;

  Areas(
      {this.id,
      this.tehsilId,
      this.districtId,
      this.createdBy,
      this.title,
      this.lat,
      this.long,
      this.status,
      this.createdAt,
      this.updatedAt,
      this.deletedAt,
      this.encryptedId});

  Areas.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    tehsilId = json['tehsil_id'];
    districtId = json['district_id'];
    createdBy = json['created_by'];
    title = json['title'];
    lat = json['lat'];
    long = json['long'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    encryptedId = json['encrypted_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['tehsil_id'] = this.tehsilId;
    data['district_id'] = this.districtId;
    data['created_by'] = this.createdBy;
    data['title'] = this.title;
    data['lat'] = this.lat;
    data['long'] = this.long;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    data['encrypted_id'] = this.encryptedId;
    return data;
  }
}
