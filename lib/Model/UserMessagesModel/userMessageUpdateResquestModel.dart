class UserMessageUpdateRequestModel {
  int? uid;
  bool? isView;
  bool? status;

  UserMessageUpdateRequestModel({this.uid, this.isView, this.status});

  UserMessageUpdateRequestModel.fromJson(Map<String, dynamic> json) {
    uid = json['uid'];
    isView = json['is_view'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['uid'] = this.uid;
    data['is_view'] = this.isView;
    data['status'] = this.status;
    return data;
  }
}
