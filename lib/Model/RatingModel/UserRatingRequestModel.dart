class UserRatingRequestModel {
  int? uid;
  String? msg;
  String? rating;

  UserRatingRequestModel({this.uid, this.msg, this.rating});

  UserRatingRequestModel.fromJson(Map<String, dynamic> json) {
    uid = json['uid'];
    msg = json['msg'];
    rating = json['rating'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['uid'] = this.uid;
    data['msg'] = this.msg;
    data['rating'] = this.rating;
    return data;
  }
}
