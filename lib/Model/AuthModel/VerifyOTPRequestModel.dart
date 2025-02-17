class VerifyOTPRequestModel {
  String? phoneNo;
  String? otp;

  VerifyOTPRequestModel({this.phoneNo, this.otp});

  VerifyOTPRequestModel.fromJson(Map<String, dynamic> json) {
    phoneNo = json['phone_no'];
    otp = json['otp'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['phone_no'] = this.phoneNo;
    data['otp'] = this.otp;
    return data;
  }
}
