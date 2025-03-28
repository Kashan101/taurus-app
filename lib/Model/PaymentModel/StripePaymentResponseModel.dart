class StripePaymentResponseModel {
  bool? success;
  String? message;
  Data? data;
  int? statusCode;

  StripePaymentResponseModel({this.success, this.message, this.data, this.statusCode});

  StripePaymentResponseModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
    statusCode = json['status code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['status code'] = this.statusCode;
    return data;
  }
}

class Data {
  String? doctor;
  String? transactionId;
  String? feeAmount;
  String? currency;
  String? description;

  Data({this.doctor, this.transactionId, this.feeAmount, this.currency, this.description});

  Data.fromJson(Map<String, dynamic> json) {
    doctor = json['Doctor'];
    transactionId = json['transaction_id'];
    feeAmount = json['Fee Amount'];
    currency = json['currency'];
    description = json['description'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Doctor'] = this.doctor;
    data['transaction_id'] = this.transactionId;
    data['Fee Amount'] = this.feeAmount;
    data['currency'] = this.currency;
    data['description'] = this.description;
    return data;
  }
}
