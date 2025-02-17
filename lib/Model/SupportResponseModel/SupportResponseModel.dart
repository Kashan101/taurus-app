class SupportResponseModel {
  bool? success;
  Data? data;
  String? error;

  SupportResponseModel({this.success, this.data, this.error});

  SupportResponseModel.fromJson(Map<String, dynamic> json) {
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
  String? msg;
  String? updatedAt;
  String? createdAt;
  int? id;
  String? encryptedId;
  List<Attachments>? attachments;

  Data({this.uid, this.msg, this.updatedAt, this.createdAt, this.id, this.encryptedId, this.attachments});

  Data.fromJson(Map<String, dynamic> json) {
    uid = json['uid'];
    msg = json['msg'];
    updatedAt = json['updated_at'];
    createdAt = json['created_at'];
    id = json['id'];
    encryptedId = json['encrypted_id'];
    if (json['attachments'] != null) {
      attachments = <Attachments>[];
      json['attachments'].forEach((v) {
        attachments!.add(new Attachments.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['uid'] = this.uid;
    data['msg'] = this.msg;
    data['updated_at'] = this.updatedAt;
    data['created_at'] = this.createdAt;
    data['id'] = this.id;
    data['encrypted_id'] = this.encryptedId;
    if (this.attachments != null) {
      data['attachments'] = this.attachments!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Attachments {
  String? path;
  String? type;

  Attachments({this.path, this.type});

  Attachments.fromJson(Map<String, dynamic> json) {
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
