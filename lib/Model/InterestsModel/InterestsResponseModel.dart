class InterestsResponseModel {
  bool? success;
  List<InterestsData>? data;
  Error? error;

  InterestsResponseModel({this.success, this.data, this.error});

  InterestsResponseModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <InterestsData>[];
      json['data'].forEach((v) {
        data!.add(new InterestsData.fromJson(v));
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

class InterestsData {
  int? id;
  String? title;
  String? createdBy;
  String? createdAt;
  String? updatedAt;
  dynamic deletedAt;
  String? encryptedId;

  InterestsData(
      {this.id,
      this.title,
      this.createdBy,
      this.createdAt,
      this.updatedAt,
      this.deletedAt,
      this.encryptedId});

  InterestsData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    createdBy = json['created_by'];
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
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    data['encrypted_id'] = this.encryptedId;
    return data;
  }
}
