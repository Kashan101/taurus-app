class GetTehsilResponseModel {
  bool? success;
  List<TehsilData>? data;
  dynamic error;

  GetTehsilResponseModel({this.success, this.data, this.error});

  GetTehsilResponseModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <TehsilData>[];
      json['data'].forEach((v) {
        data!.add(new TehsilData.fromJson(v));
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

class TehsilData {
  int? id;
  String? districtId;
  String? createdBy;
  String? title;
  int? status;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  String? encryptedId;
  District? district;

  TehsilData(
      {this.id,
      this.districtId,
      this.createdBy,
      this.title,
      this.status,
      this.createdAt,
      this.updatedAt,
      this.deletedAt,
      this.encryptedId,
      this.district});

  TehsilData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    districtId = json['district_id'];
    createdBy = json['createdBy'];
    title = json['title'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    encryptedId = json['encrypted_id'];
    district = json['district'] != null ? new District.fromJson(json['district']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['district_id'] = this.districtId;
    data['createdBy'] = this.createdBy;
    data['title'] = this.title;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    data['encrypted_id'] = this.encryptedId;
    if (this.district != null) {
      data['district'] = this.district!.toJson();
    }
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
