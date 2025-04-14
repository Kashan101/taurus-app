class ChatResponseModel {
  String? message;
  int? senderId;
  bool? isMessageSend;
  User? user;
  int? receiverId;

  ChatResponseModel({this.message, this.senderId, this.user, this.receiverId, this.isMessageSend});

  ChatResponseModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    senderId = json['sender_id'];
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
    receiverId = json['receiver_id'];
    isMessageSend = json['isMessageSend'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    data['sender_id'] = this.senderId;
    data['isMessageSend'] = this.isMessageSend;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    data['receiver_id'] = this.receiverId;
    return data;
  }
}

class User {
  String? fName;
  String? lName;
  String? email;

  User({this.fName, this.lName, this.email});

  User.fromJson(Map<String, dynamic> json) {
    fName = json['f_name'];
    lName = json['l_name'];
    email = json['email'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['f_name'] = this.fName;
    data['l_name'] = this.lName;
    data['email'] = this.email;
    return data;
  }
}
