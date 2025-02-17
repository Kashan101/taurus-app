class HealthLiteracyContentResponseModel {
  bool? success;
  List<HealthLiteracyContentData>? data;
  String? error;

  HealthLiteracyContentResponseModel({this.success, this.data, this.error});

  HealthLiteracyContentResponseModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <HealthLiteracyContentData>[];
      json['data'].forEach((v) {
        data!.add(new HealthLiteracyContentData.fromJson(v));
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

class HealthLiteracyContentData {
  int? id;
  int? uid;
  int? categoryId;
  String? title;
  String? type;
  String? desc;
  String? tags;
  String? status;
  int? createdBy;
  int? isDeleted;
  String? deletedAt;
  String? createdAt;
  String? updatedAt;
  File? file;
  String? encryptedId;
  List<String>? splitedTags;

  HealthLiteracyContentData(
      {this.id,
      this.uid,
      this.categoryId,
      this.title,
      this.type,
      this.desc,
      this.tags,
      this.status,
      this.createdBy,
      this.isDeleted,
      this.deletedAt,
      this.createdAt,
      this.updatedAt,
      this.file,
      this.encryptedId,
      this.splitedTags});

  HealthLiteracyContentData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    uid = json['uid'];
    categoryId = json['category_id'];
    title = json['title'];
    type = json['type'];
    desc = json['desc'];
    tags = json['tags'];
    status = json['status'];
    createdBy = json['createdBy'];
    isDeleted = json['is_deleted'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    file = json['file'] != null ? new File.fromJson(json['file']) : null;
    encryptedId = json['encrypted_id'];
    splitedTags = json['splited_tags'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['uid'] = this.uid;
    data['category_id'] = this.categoryId;
    data['title'] = this.title;
    data['type'] = this.type;
    data['desc'] = this.desc;
    data['tags'] = this.tags;
    data['status'] = this.status;
    data['createdBy'] = this.createdBy;
    data['is_deleted'] = this.isDeleted;
    data['deleted_at'] = this.deletedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    if (this.file != null) {
      data['file'] = this.file!.toJson();
    }
    data['encrypted_id'] = this.encryptedId;
    data['splited_tags'] = this.splitedTags;
    return data;
  }
}

class File {
  String? type;
  String? path;
  String? thumbnail;

  File({this.type, this.path, this.thumbnail});

  File.fromJson(Map<String, dynamic> json) {
    type = json['type'];
    path = json['path'];
    thumbnail = json['thumbnail'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['type'] = this.type;
    data['path'] = this.path;
    data['thumbnail'] = this.thumbnail;
    return data;
  }
}
