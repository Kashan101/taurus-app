class LoginRequestModel {
  String? textInput;
  String? password;
  bool? rememberMe;
  String? deviceToken;

  LoginRequestModel({this.textInput, this.password, this.rememberMe, this.deviceToken});

  LoginRequestModel.fromJson(Map<String, dynamic> json) {
    textInput = json['textInput'];
    password = json['password'];
    rememberMe = json['remember_me'];
    deviceToken = json['deviceToken'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['textInput'] = this.textInput;
    data['password'] = this.password;
    data['remember_me'] = this.rememberMe;
    data['deviceToken'] = this.deviceToken;
    return data;
  }
}
