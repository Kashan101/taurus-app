class NotificationsResponseModel {
  bool? success;
  NotificationsData? data;
  Error? error;

  NotificationsResponseModel({this.success, this.data, this.error});

  NotificationsResponseModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? new NotificationsData.fromJson(json['data']) : null;
    error = json['error'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['error'] = this.error;
    return data;
  }
}

class NotificationsData {
  List<Notifications>? notifications;
  int? count;

  NotificationsData({this.notifications, this.count});

  NotificationsData.fromJson(Map<String, dynamic> json) {
    if (json['notifications'] != null) {
      notifications = <Notifications>[];
      json['notifications'].forEach((v) {
        notifications!.add(new Notifications.fromJson(v));
      });
    }
    count = json['count'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.notifications != null) {
      data['notifications'] = this.notifications!.map((v) => v.toJson()).toList();
    }
    data['count'] = this.count;
    return data;
  }
}

class Notifications {
  int? id;
  int? senderId;
  String? receiverIds;
  String? channel;
  String? type;
  String? body;
  int? isRead;
  String? createdAt;
  String? updatedAt;

  Notifications(
      {this.id,
      this.senderId,
      this.receiverIds,
      this.channel,
      this.type,
      this.body,
      this.isRead,
      this.createdAt,
      this.updatedAt});

  Notifications.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    senderId = json['sender_id'];
    receiverIds = json['receiver_ids'];
    channel = json['channel'];
    type = json['type'];
    body = json['body'];
    isRead = json['is_read'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['sender_id'] = this.senderId;
    data['receiver_ids'] = this.receiverIds;
    data['channel'] = this.channel;
    data['type'] = this.type;
    data['body'] = this.body;
    data['is_read'] = this.isRead;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
