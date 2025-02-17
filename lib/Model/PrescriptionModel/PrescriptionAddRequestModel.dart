class PrescriptionAddRequestModel {
  int? doctorId;
  int? patientId;
  int? appointmentId;
  List<String>? diseaseNames;
  List<String>? tests;
  List<PrescriptionItems>? prescriptionItems;
  FollowUp? followUp;
  String? createdBy;

  PrescriptionAddRequestModel(
      {this.doctorId,
      this.patientId,
      this.appointmentId,
      this.diseaseNames,
      this.tests,
      this.prescriptionItems,
      this.followUp,
      this.createdBy});

  PrescriptionAddRequestModel.fromJson(Map<String, dynamic> json) {
    doctorId = json['doctor_id'];
    patientId = json['patient_id'];
    appointmentId = json['appointment_id'];
    diseaseNames = json['disease_names'].cast<String>();
    tests = json['tests'].cast<String>();
    if (json['prescription_items'] != null) {
      prescriptionItems = <PrescriptionItems>[];
      json['prescription_items'].forEach((v) {
        prescriptionItems!.add(new PrescriptionItems.fromJson(v));
      });
    }
    followUp = json['follow_up'] != null ? new FollowUp.fromJson(json['follow_up']) : null;
    createdBy = json['createdBy'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['doctor_id'] = this.doctorId;
    data['patient_id'] = this.patientId;
    data['appointment_id'] = this.appointmentId;
    data['disease_names'] = this.diseaseNames;
    data['tests'] = this.tests;
    if (this.prescriptionItems != null) {
      data['prescription_items'] = this.prescriptionItems!.map((v) => v.toJson()).toList();
    }
    if (this.followUp != null) {
      data['follow_up'] = this.followUp!.toJson();
    }
    data['createdBy'] = this.createdBy;
    return data;
  }
}

class PrescriptionItems {
  String? mName;
  int? days;
  List<String>? mTimes;
  String? toBeTaken;
  int? createdBy;

  PrescriptionItems({this.mName, this.days, this.mTimes, this.toBeTaken, this.createdBy});

  PrescriptionItems.fromJson(Map<String, dynamic> json) {
    mName = json['m_name'];
    days = json['days'];
    mTimes = json['m_times'].cast<String>();
    toBeTaken = json['to_be_taken'];
    createdBy = json['createdBy'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['m_name'] = this.mName;
    data['days'] = this.days;
    data['m_times'] = this.mTimes;
    data['to_be_taken'] = this.toBeTaken;
    data['createdBy'] = this.createdBy;
    return data;
  }
}

class FollowUp {
  String? date;
  String? note;

  FollowUp({this.date, this.note});

  FollowUp.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    note = json['note'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['date'] = this.date;
    data['note'] = this.note;
    return data;
  }
}
