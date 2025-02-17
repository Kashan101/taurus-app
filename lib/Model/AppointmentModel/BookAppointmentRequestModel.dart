class BookAppointmentRequestModel {
  int? doctorId;
  int? patientId;
  int? appointmentId;
  String? status;
  String? reason;
  int? visitId;

  BookAppointmentRequestModel(
      {this.doctorId, this.patientId, this.appointmentId, this.status, this.reason, this.visitId});

  BookAppointmentRequestModel.fromJson(Map<String, dynamic> json) {
    doctorId = json['doctor_id'];
    patientId = json['patient_id'];
    appointmentId = json['appointment_id'];
    status = json['status'];
    reason = json['reason'];
    visitId = json['visit_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['doctor_id'] = this.doctorId;
    data['patient_id'] = this.patientId;
    data['appointment_id'] = this.appointmentId;
    data['status'] = this.status;
    data['reason'] = this.reason;
    data['visit_id'] = this.visitId;
    return data;
  }
}
