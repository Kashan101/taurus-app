class FeedbackResponseModel {
  bool? success;
  Data? data;
  String? error;

  FeedbackResponseModel({this.success, this.data, this.error});

  FeedbackResponseModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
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

class Data {
  int? uid;
  String? type;
  String? msg;
  String? updatedAt;
  String? createdAt;
  int? id;
  String? encryptedId;
  File? file;

  Data({this.uid, this.type, this.msg, this.updatedAt, this.createdAt, this.id, this.encryptedId, this.file});

  Data.fromJson(Map<String, dynamic> json) {
    uid = json['uid'];
    type = json['type'];
    msg = json['msg'];
    updatedAt = json['updated_at'];
    createdAt = json['created_at'];
    id = json['id'];
    encryptedId = json['encrypted_id'];
    file = json['file'] != null ? new File.fromJson(json['file']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['uid'] = this.uid;
    data['type'] = this.type;
    data['msg'] = this.msg;
    data['updated_at'] = this.updatedAt;
    data['created_at'] = this.createdAt;
    data['id'] = this.id;
    data['encrypted_id'] = this.encryptedId;
    if (this.file != null) {
      data['file'] = this.file!.toJson();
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
