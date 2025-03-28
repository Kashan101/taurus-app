class GetDoctorRequestModel {
  String? rating;
  String? speciality;
  String? appointmentDate;
  int? fee;

  GetDoctorRequestModel({this.rating, this.speciality, this.appointmentDate, this.fee});

  GetDoctorRequestModel.fromJson(Map<String, dynamic> json) {
    rating = json['rating'];
    speciality = json['speciality'];
    appointmentDate = json['appointment_date'];
    fee = json['fee'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['rating'] = this.rating;
    data['speciality'] = this.speciality;
    data['appointment_date'] = this.appointmentDate;
    data['fee'] = this.fee;
    return data;
  }
}
