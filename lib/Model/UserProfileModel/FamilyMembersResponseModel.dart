class FamilyMembersResponseModel {
  bool? success;
  List<Data>? data;
  dynamic error;

  FamilyMembersResponseModel({this.success, this.data, this.error});

  FamilyMembersResponseModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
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

class Data {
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
  String? qualificationId;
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
  ProfileFile? file;
  String? rating;

  Data(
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
      this.rating});

  Data.fromJson(Map<String, dynamic> json) {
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
    file = json['file'] != null ? new ProfileFile.fromJson(json['file']) : null;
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

class ProfileFile {
  String? path;
  String? type;

  ProfileFile({this.path, this.type});

  ProfileFile.fromJson(Map<String, dynamic> json) {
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
