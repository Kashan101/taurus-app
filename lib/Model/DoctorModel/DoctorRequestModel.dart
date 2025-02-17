class DoctorRequestModel {
  int? uid;
  String? houseNo;
  int? categoyId;
  String? patientId;
  String? detail;
  bool? isEmergency;
  int? createdBy;
  String? file;

  DoctorRequestModel(
      {this.uid,
      this.houseNo,
      this.categoyId,
      this.patientId,
      this.detail,
      this.isEmergency,
      this.createdBy,
      this.file});

  DoctorRequestModel.fromJson(Map<String, dynamic> json) {
    uid = json['uid'];
    houseNo = json['house_no'];
    categoyId = json['categoy_id'];
    patientId = json['patient_id'];
    detail = json['detail'];
    isEmergency = json['is_emergency'];
    createdBy = json['created_by'];
    file = json['file'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['uid'] = this.uid;
    data['house_no'] = this.houseNo;
    data['categoy_id'] = this.categoyId;
    data['patient_id'] = this.patientId;
    data['detail'] = this.detail;
    data['is_emergency'] = this.isEmergency;
    data['created_by'] = this.createdBy;
    data['file'] = this.file;
    return data;
  }
}
