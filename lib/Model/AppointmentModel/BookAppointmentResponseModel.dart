class BookAppointmentResponseModel {
  bool? success;
  String? data;
  String? error;

  BookAppointmentResponseModel({this.success, this.data, this.error});

  BookAppointmentResponseModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'];
    error = json['error'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['data'] = this.data;
    data['error'] = this.error;
    return data;
  }
}
