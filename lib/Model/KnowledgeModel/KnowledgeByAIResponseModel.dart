class KnowledgeByAIResponseModel {
  bool? success;
  List<String>? data;
  Error? error;

  KnowledgeByAIResponseModel({this.success, this.data, this.error});

  KnowledgeByAIResponseModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'].cast<String>();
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
