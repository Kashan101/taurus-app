class AddVisitRequestModel {
  int? uid;
  String? houseNo;
  String? taskId;
  int? patientId;
  String? date;
  String? detail;
  int? createdBy;
  String? lat;
  String? lng;

  AddVisitRequestModel(
      {this.uid,
      this.houseNo,
      this.taskId,
      this.patientId,
      this.date,
      this.detail,
      this.createdBy,
      this.lat,
      this.lng});

  AddVisitRequestModel.fromJson(Map<String, dynamic> json) {
    uid = json['uid'];
    houseNo = json['house_no'];
    taskId = json['task_id'];
    patientId = json['patient_id'];
    date = json['date'];
    detail = json['detail'];
    createdBy = json['created_by'];
    lat = json['lat'];
    lng = json['lng'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['uid'] = this.uid;
    data['house_no'] = this.houseNo;
    data['task_id'] = this.taskId;
    data['patient_id'] = this.patientId;
    data['date'] = this.date;
    data['detail'] = this.detail;
    data['created_by'] = this.createdBy;
    data['lat'] = this.lat;
    data['lng'] = this.lng;
    return data;
  }
}
