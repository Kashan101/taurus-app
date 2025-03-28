import 'package:taurus/Model/MedicalHistoryModel/MedicalHistoryResponseModel.dart';

class KnowledgeCategoryResponseModel {
  bool? success;
  List<KnowledgeCategoryData>? data;
  Error? error;

  KnowledgeCategoryResponseModel({this.success, this.data, this.error});

  KnowledgeCategoryResponseModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <KnowledgeCategoryData>[];
      json['data'].forEach((v) {
        data!.add(new KnowledgeCategoryData.fromJson(v));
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

class KnowledgeCategoryData {
  int? id;
  String? title;
  String? createdBy;
  String? createdAt;
  String? updatedAt;
  dynamic deletedAt;
  String? encryptedId;
  Reports? file;

  KnowledgeCategoryData(
      {this.id,
      this.title,
      this.createdBy,
      this.createdAt,
      this.updatedAt,
      this.deletedAt,
      this.encryptedId,
      this.file});

  KnowledgeCategoryData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    createdBy = json['created_by'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    encryptedId = json['encrypted_id'];
    file = json['file'] != null ? new Reports.fromJson(json['file']) : null;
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
    if (this.file != null) {
      data['file'] = this.file!.toJson();
    }
    return data;
  }
}
