class VisitAddResponseModel {
  bool? success;
  Data? data;
  Null? error;

  VisitAddResponseModel({this.success, this.data, this.error});

  VisitAddResponseModel.fromJson(Map<String, dynamic> json) {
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
  String? houseNo;
  String? taskId;
  String? date;
  String? detail;
  int? createdBy;
  String? updatedAt;
  String? createdAt;
  int? id;
  String? encryptedId;

  Data(
      {this.uid,
      this.houseNo,
      this.taskId,
      this.date,
      this.detail,
      this.createdBy,
      this.updatedAt,
      this.createdAt,
      this.id,
      this.encryptedId});

  Data.fromJson(Map<String, dynamic> json) {
    uid = json['uid'];
    houseNo = json['house_no'];
    taskId = json['task_id'];
    date = json['date'];
    detail = json['detail'];
    createdBy = json['created_by'];
    updatedAt = json['updated_at'];
    createdAt = json['created_at'];
    id = json['id'];
    encryptedId = json['encrypted_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['uid'] = this.uid;
    data['house_no'] = this.houseNo;
    data['task_id'] = this.taskId;
    data['date'] = this.date;
    data['detail'] = this.detail;
    data['created_by'] = this.createdBy;
    data['updated_at'] = this.updatedAt;
    data['created_at'] = this.createdAt;
    data['id'] = this.id;
    data['encrypted_id'] = this.encryptedId;
    return data;
  }
}
