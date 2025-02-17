class LogoutRequestModel {
  int? userId;
  String? deviceToken;

  LogoutRequestModel({this.userId, this.deviceToken});

  LogoutRequestModel.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    deviceToken = json['device_token'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['user_id'] = this.userId;
    data['device_token'] = this.deviceToken;
    return data;
  }
}
