class HouseHoldResponseModel {
  bool? success;
  List<HouseHoldData>? data;
  Error? error;

  HouseHoldResponseModel({this.success, this.data, this.error});

  HouseHoldResponseModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <HouseHoldData>[];
      json['data'].forEach((v) {
        data!.add(new HouseHoldData.fromJson(v));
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

class HouseHoldData {
  int? id;
  String? vc;
  int? vcNo;
  String? houseNo;
  dynamic createdBy;
  String? createdAt;
  String? updatedAt;
  String? encryptedId;

  HouseHoldData(
      {this.id,
      this.vc,
      this.vcNo,
      this.houseNo,
      this.createdBy,
      this.createdAt,
      this.updatedAt,
      this.encryptedId});

  HouseHoldData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    vc = json['vc'];
    vcNo = json['vc_no'];
    houseNo = json['house_no'];
    createdBy = json['created_by'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    encryptedId = json['encrypted_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['vc'] = this.vc;
    data['vc_no'] = this.vcNo;
    data['house_no'] = this.houseNo;
    data['created_by'] = this.createdBy;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['encrypted_id'] = this.encryptedId;
    return data;
  }

  static List<HouseHoldData> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => HouseHoldData.fromJson(json)).toList();
  }
}
