class SendOTPRequestModel {
  String? phoneNo;

  SendOTPRequestModel({this.phoneNo});

  SendOTPRequestModel.fromJson(Map<String, dynamic> json) {
    phoneNo = json['phone_no'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['phone_no'] = this.phoneNo;
    return data;
  }
}
