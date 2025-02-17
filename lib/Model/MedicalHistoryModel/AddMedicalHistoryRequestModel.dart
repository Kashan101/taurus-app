class AddMedicalHistoryRequestModel {
  int? uid;
  String? diseaseName;
  String? fromDate;
  String? toDate;
  String? detail;
  String? cDate;
  String? mName;
  int? days;
  List<String>? mTimes;
  String? toBeTaken;
  String? note;
  String? stillUsing;
  String? createdBy;
  List<String>? reports;
  String? audio;

  AddMedicalHistoryRequestModel(
      {this.uid,
      this.diseaseName,
      this.fromDate,
      this.toDate,
      this.detail,
      this.cDate,
      this.mName,
      this.days,
      this.mTimes,
      this.toBeTaken,
      this.note,
      this.stillUsing,
      this.createdBy,
      this.reports,
      this.audio});

  AddMedicalHistoryRequestModel.fromJson(Map<String, dynamic> json) {
    uid = json['uid'];
    diseaseName = json['disease_name'];
    fromDate = json['from_date'];
    toDate = json['to_date'];
    detail = json['detail'];
    cDate = json['c_date'];
    mName = json['m_name'];
    days = json['days'];
    mTimes = json['m_times'].cast<String>();
    toBeTaken = json['to_be_taken'];
    note = json['note'];
    stillUsing = json['still_using'];
    createdBy = json['created_by'];
    reports = json['reports'].cast<String>();
    audio = json['audio'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['uid'] = this.uid;
    data['disease_name'] = this.diseaseName;
    data['from_date'] = this.fromDate;
    data['to_date'] = this.toDate;
    data['detail'] = this.detail;
    data['c_date'] = this.cDate;
    data['m_name'] = this.mName;
    data['days'] = this.days;
    data['m_times'] = this.mTimes;
    data['to_be_taken'] = this.toBeTaken;
    data['note'] = this.note;
    data['still_using'] = this.stillUsing;
    data['created_by'] = this.createdBy;
    data['reports'] = this.reports;
    data['audio'] = this.audio;
    return data;
  }
}
