class SpecializationsResponseModel {
  bool? success;
  List<SpecializationData>? data;
  String? error;

  SpecializationsResponseModel({this.success, this.data, this.error});

  SpecializationsResponseModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <SpecializationData>[];
      json['data'].forEach((v) {
        data!.add(new SpecializationData.fromJson(v));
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

class SpecializationData {
  int? id;
  String? title;
  String? status;
  int? isDeleted;
  String? deletedAt;
  String? createdAt;
  String? updatedAt;
  String? encryptedId;

  SpecializationData(
      {this.id,
      this.title,
      this.status,
      this.isDeleted,
      this.deletedAt,
      this.createdAt,
      this.updatedAt,
      this.encryptedId});

  SpecializationData.fromJson(Map<String, dynamic> json) {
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
