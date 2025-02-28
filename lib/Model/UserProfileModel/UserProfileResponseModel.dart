class UserProfileResponseModel {
  bool? success;
  UserProfileData? data;
  Error? error;

  UserProfileResponseModel({this.success, this.data, this.error});

  UserProfileResponseModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? new UserProfileData.fromJson(json['data']) : null;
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

class UserProfileData {
  int? id;
  int? uid;
  int? cityId;
  dynamic parentId;
  String? as;
  String? fName;
  String? lName;
  String? state;
  String? country;
  String? city;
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
  ImageFile? file;
  String? rating;
  District? district;
  Tehsil? tehsil;
  Areas? areas;
  Qualification? qualification;

  UserProfileData(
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
      this.encryptedId,
      this.fullName,
      this.joiningDate,
      this.nameWithArea,
      this.file,
      this.rating,
      this.district,
      this.tehsil,
      this.areas,
      this.qualification});

  UserProfileData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    uid = json['uid'];
    cityId = json['city_id'];
    state = json['state'];
    country = json['country'];
    city = json['city'];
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
    file = json['file'] != null ? new ImageFile.fromJson(json['file']) : null;
    rating = json['rating'];
    district = json['district'] != null ? new District.fromJson(json['district']) : null;
    tehsil = json['tehsil'] != null ? new Tehsil.fromJson(json['tehsil']) : null;
    areas = json['areas'] != null ? new Areas.fromJson(json['areas']) : null;
    qualification = json['qualification'] != null ? new Qualification.fromJson(json['qualification']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['uid'] = this.uid;
    data['city_id'] = this.cityId;
    data['state'] = this.state;
    data['city'] = this.city;
    data['country'] = this.country;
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
    if (this.district != null) {
      data['district'] = this.district!.toJson();
    }
    if (this.tehsil != null) {
      data['tehsil'] = this.tehsil!.toJson();
    }
    if (this.areas != null) {
      data['areas'] = this.areas!.toJson();
    }
    if (this.qualification != null) {
      data['qualification'] = this.qualification!.toJson();
    }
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

class ImageFile {
  String? path;
  String? type;

  ImageFile({this.path, this.type});

  ImageFile.fromJson(Map<String, dynamic> json) {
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

class Qualification {
  int? id;
  String? title;
  String? status;
  int? isDeleted;
  Null? deletedAt;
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
