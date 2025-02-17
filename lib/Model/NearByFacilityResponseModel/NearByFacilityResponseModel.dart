class NearByFacilityResponseModel {
  bool? success;
  List<NearbyFacilityData>? data;
  Error? error;

  NearByFacilityResponseModel({this.success, this.data, this.error});

  NearByFacilityResponseModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <NearbyFacilityData>[];
      json['data'].forEach((v) {
        data!.add(NearbyFacilityData.fromJson(v));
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

class NearbyFacilityData {
  int? id;
  String? title;
  int? districtId;
  int? tehsilId;
  int? areaId;
  String? phoneNo;
  String? lat;
  String? long;
  String? location;
  String? openTime;
  String? closeTime;
  String? manager;
  List<dynamic>? services;
  String? status;
  int? createdBy;
  int? isDeleted;
  String? deletedAt;
  String? createdAt;
  String? updatedAt;
  String? encryptedId;
  File? file;
  District? district;

  NearbyFacilityData(
      {this.id,
      this.title,
      this.districtId,
      this.tehsilId,
      this.areaId,
      this.phoneNo,
      this.lat,
      this.long,
      this.location,
      this.openTime,
      this.closeTime,
      this.manager,
      this.services,
      this.status,
      this.createdBy,
      this.isDeleted,
      this.deletedAt,
      this.createdAt,
      this.updatedAt,
      this.encryptedId,
      this.file,
      this.district});

  NearbyFacilityData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    districtId = json['district_id'];
    tehsilId = json['tehsil_id'];
    areaId = json['area_id'];
    phoneNo = json['phone_no'];
    lat = json['lat'];
    long = json['long'];
    location = json['location'];
    openTime = json['open_time'];
    closeTime = json['close_time'];
    manager = json['manager'];
    services = json['services'];
    status = json['status'];
    createdBy = json['created_by'];
    isDeleted = json['is_deleted'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    encryptedId = json['encrypted_id'];
    file = json['file'] != null ? new File.fromJson(json['file']) : null;
    district = json['district'] != null ? new District.fromJson(json['district']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['district_id'] = this.districtId;
    data['tehsil_id'] = this.tehsilId;
    data['area_id'] = this.areaId;
    data['phone_no'] = this.phoneNo;
    data['lat'] = this.lat;
    data['long'] = this.long;
    data['location'] = this.location;
    data['open_time'] = this.openTime;
    data['close_time'] = this.closeTime;
    data['manager'] = this.manager;
    data['services'] = this.services;
    data['status'] = this.status;
    data['created_by'] = this.createdBy;
    data['is_deleted'] = this.isDeleted;
    data['deleted_at'] = this.deletedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['encrypted_id'] = this.encryptedId;
    if (this.file != null) {
      data['file'] = this.file!.toJson();
    }
    if (this.district != null) {
      data['district'] = this.district!.toJson();
    }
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

class District {
  int? id;
  String? title;
  String? createdBy;
  int? status;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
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
    createdBy = json['createdBy'];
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
    data['createdBy'] = this.createdBy;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    data['encrypted_id'] = this.encryptedId;
    return data;
  }
}
