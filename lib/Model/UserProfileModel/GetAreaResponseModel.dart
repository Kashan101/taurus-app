class GetAreaResponseModel {
  bool? success;
  List<VillageCouncilData>? data;
  dynamic error;

  GetAreaResponseModel({this.success, this.data, this.error});

  GetAreaResponseModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <VillageCouncilData>[];
      json['data'].forEach((v) {
        data!.add(new VillageCouncilData.fromJson(v));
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

class VillageCouncilData {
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
  String? deletedAt;
  String? encryptedId;

  VillageCouncilData(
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

  VillageCouncilData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    tehsilId = json['tehsil_id'];
    districtId = json['district_id'];
    createdBy = json['createdBy'];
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
    data['createdBy'] = this.createdBy;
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
