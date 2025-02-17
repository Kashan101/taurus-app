class FeedbackRequestModel {
  int? uid;
  String? type;
  String? msg;
  String? createdBy;
  String? audio;
  String? image;

  FeedbackRequestModel({this.uid, this.type, this.msg, this.createdBy, this.audio, this.image});

  FeedbackRequestModel.fromJson(Map<String, dynamic> json) {
    uid = json['uid'];
    type = json['type'];
    msg = json['msg'];
    createdBy = json['createdBy'];
    audio = json['audio'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['uid'] = this.uid;
    data['type'] = this.type;
    data['msg'] = this.msg;
    data['createdBy'] = this.createdBy;
    data['audio'] = this.audio;
    data['image'] = this.image;
    return data;
  }
}
