class LoginRequestModel {
  String? phoneNo;
  String? password;
  bool? rememberMe;
  String? deviceToken;

  LoginRequestModel({this.phoneNo, this.password, this.rememberMe, this.deviceToken});

  LoginRequestModel.fromJson(Map<String, dynamic> json) {
    phoneNo = json['phone_no'];
    password = json['password'];
    rememberMe = json['remember_me'];
    deviceToken = json['device_token'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['phone_no'] = this.phoneNo;
    data['password'] = this.password;
    data['remember_me'] = this.rememberMe;
    data['device_token'] = this.deviceToken;
    return data;
  }
}
