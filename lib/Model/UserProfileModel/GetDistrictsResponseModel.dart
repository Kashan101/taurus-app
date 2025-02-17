class GetDistrictsResponseModel {
  bool? success;
  List<DistrictData>? data;
  dynamic error;

  GetDistrictsResponseModel({this.success, this.data, this.error});

  GetDistrictsResponseModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <DistrictData>[];
      json['data'].forEach((v) {
        data!.add(new DistrictData.fromJson(v));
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

class DistrictData {
  int? id;
  String? title;
  String? createdBy;
  int? status;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  String? encryptedId;

  DistrictData(
      {this.id,
      this.title,
      this.createdBy,
      this.status,
      this.createdAt,
      this.updatedAt,
      this.deletedAt,
      this.encryptedId});

  DistrictData.fromJson(Map<String, dynamic> json) {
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
