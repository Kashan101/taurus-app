class StripePaymentRequestModel {
  String? token;
  int? dutyRoasterId;
  int? doctorId;
  int? fee;

  StripePaymentRequestModel({this.token, this.dutyRoasterId, this.doctorId, this.fee});

  StripePaymentRequestModel.fromJson(Map<String, dynamic> json) {
    token = json['token'];
    dutyRoasterId = json['duty_roaster_id'];
    doctorId = json['doctor_id'];
    fee = json['fee'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['token'] = this.token;
    data['duty_roaster_id'] = this.dutyRoasterId;
    data['doctor_id'] = this.doctorId;
    data['fee'] = this.fee;
    return data;
  }
}
