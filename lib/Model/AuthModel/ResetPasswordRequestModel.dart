class ResetPasswordRequestModel {
  String? phoneNo;
  String? password;
  String? confirmPassword;

  ResetPasswordRequestModel({this.phoneNo, this.password, this.confirmPassword});

  ResetPasswordRequestModel.fromJson(Map<String, dynamic> json) {
    phoneNo = json['phone_no'];
    password = json['password'];
    confirmPassword = json['confirm_password'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['phone_no'] = this.phoneNo;
    data['password'] = this.password;
    data['confirm_password'] = this.confirmPassword;
    return data;
  }
}
