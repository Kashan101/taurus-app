import '../MedicalHistoryModel/MedicalHistoryResponseModel.dart';

class UserMessagesResponseModel {
  bool? success;
  UserMessagesList? data;
  Error? error;

  UserMessagesResponseModel({this.success, this.data, this.error});

  UserMessagesResponseModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? new UserMessagesList.fromJson(json['data']) : null;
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

class UserMessagesList {
  List<MessagesData>? newMessages;
  List<MessagesData>? earlierMessages;

  UserMessagesList({this.newMessages, this.earlierMessages});

  UserMessagesList.fromJson(Map<String, dynamic> json) {
    if (json['new'] != null) {
      newMessages = <MessagesData>[];
      json['new'].forEach((v) {
        newMessages!.add(new MessagesData.fromJson(v));
      });
    }
    if (json['earlier'] != null) {
      earlierMessages = <MessagesData>[];
      json['earlier'].forEach((v) {
        earlierMessages!.add(new MessagesData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.newMessages != null) {
      data['new'] = this.newMessages!.map((v) => v.toJson()).toList();
    }
    if (this.earlierMessages != null) {
      data['earlier'] = this.earlierMessages!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class MessagesData {
  int? id;
  int? surveyId;
  dynamic knowledgeId;
  int? districtId;
  dynamic tehsilId;
  String? type;
  dynamic text;
  dynamic interestIds;
  int? fromAge;
  int? toAge;
  String? status;
  int? createdBy;
  int? isDeleted;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;
  String? file;
  String? encryptedId;
  int? totalUsers;
  Survey? survey;
  Knowledge? knowledge;

  MessagesData(
      {this.id,
      this.surveyId,
      this.knowledgeId,
      this.districtId,
      this.tehsilId,
      this.type,
      this.text,
      this.interestIds,
      this.fromAge,
      this.toAge,
      this.status,
      this.createdBy,
      this.isDeleted,
      this.deletedAt,
      this.createdAt,
      this.updatedAt,
      this.file,
      this.encryptedId,
      this.totalUsers,
      this.survey,
      this.knowledge});

  MessagesData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    surveyId = json['survey_id'];
    knowledgeId = json['knowledge_id'];
    districtId = json['district_id'];
    tehsilId = json['tehsil_id'];
    type = json['type'];
    text = json['text'];
    interestIds = json['interest_ids'];
    fromAge = json['from_age'];
    toAge = json['to_age'];
    status = json['status'];
    createdBy = json['created_by'];
    isDeleted = json['is_deleted'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    file = json['file'];
    encryptedId = json['encrypted_id'];
    totalUsers = json['total_users'];
    survey = json['survey'] != null ? new Survey.fromJson(json['survey']) : null;
    knowledge = json['knowledge'] != null ? new Knowledge.fromJson(json['knowledge']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['survey_id'] = this.surveyId;
    data['knowledge_id'] = this.knowledgeId;
    data['district_id'] = this.districtId;
    data['tehsil_id'] = this.tehsilId;
    data['type'] = this.type;
    data['text'] = this.text;
    data['interest_ids'] = this.interestIds;
    data['from_age'] = this.fromAge;
    data['to_age'] = this.toAge;
    data['status'] = this.status;
    data['created_by'] = this.createdBy;
    data['is_deleted'] = this.isDeleted;
    data['deleted_at'] = this.deletedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['file'] = this.file;
    data['encrypted_id'] = this.encryptedId;
    data['total_users'] = this.totalUsers;
    if (this.survey != null) {
      data['survey'] = this.survey!.toJson();
    }
    if (this.knowledge != null) {
      data['knowledge'] = this.knowledge!.toJson();
    }
    return data;
  }
}

class Survey {
  int? id;
  String? title;
  String? status;
  int? submission;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;
  String? encryptedId;
  String? date;

  Survey(
      {this.id,
      this.title,
      this.status,
      this.submission,
      this.deletedAt,
      this.createdAt,
      this.updatedAt,
      this.encryptedId,
      this.date});

  Survey.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    status = json['status'];
    submission = json['submission'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    encryptedId = json['encrypted_id'];
    date = json['date'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['status'] = this.status;
    data['submission'] = this.submission;
    data['deleted_at'] = this.deletedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['encrypted_id'] = this.encryptedId;
    data['date'] = this.date;
    return data;
  }
}

class Knowledge {
  int? id;
  dynamic uid;
  int? categoryId;
  String? title;
  String? type;
  String? desc;
  String? tags;
  String? status;
  int? createdBy;
  int? isDeleted;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;
  Reports? file;
  String? encryptedId;
  List<String>? splitedTags;

  Knowledge(
      {this.id,
      this.uid,
      this.categoryId,
      this.title,
      this.type,
      this.desc,
      this.tags,
      this.status,
      this.createdBy,
      this.isDeleted,
      this.deletedAt,
      this.createdAt,
      this.updatedAt,
      this.file,
      this.encryptedId,
      this.splitedTags});

  Knowledge.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    uid = json['uid'];
    categoryId = json['category_id'];
    title = json['title'];
    type = json['type'];
    desc = json['desc'];
    tags = json['tags'];
    status = json['status'];
    createdBy = json['created_by'];
    isDeleted = json['is_deleted'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    file = json['file'] != null ? new Reports.fromJson(json['file']) : null;
    encryptedId = json['encrypted_id'];
    splitedTags = json['splited_tags'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['uid'] = this.uid;
    data['category_id'] = this.categoryId;
    data['title'] = this.title;
    data['type'] = this.type;
    data['desc'] = this.desc;
    data['tags'] = this.tags;
    data['status'] = this.status;
    data['created_by'] = this.createdBy;
    data['is_deleted'] = this.isDeleted;
    data['deleted_at'] = this.deletedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    if (this.file != null) {
      data['file'] = this.file!.toJson();
    }
    data['encrypted_id'] = this.encryptedId;
    data['splited_tags'] = this.splitedTags;
    return data;
  }
}
