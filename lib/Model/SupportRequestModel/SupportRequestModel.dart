class SupportRequestModel {
  int? uid;
  String? msg;
  String? createdBy;
  String? audio;
  String? image;

  SupportRequestModel({this.uid, this.msg, this.createdBy, this.audio, this.image});

  SupportRequestModel.fromJson(Map<String, dynamic> json) {
    uid = json['uid'];
    msg = json['msg'];
    createdBy = json['created_by'];
    audio = json['audio'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['uid'] = this.uid;
    data['msg'] = this.msg;
    data['created_by'] = this.createdBy;
    data['audio'] = this.audio;
    data['image'] = this.image;
    return data;
  }
}
