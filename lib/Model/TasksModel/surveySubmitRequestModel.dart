class SurveySubmitRequestModel {
  int? userId;
  int? taskId;
  int? visitId;
  int? patientId;
  int? formId;
  List<Form>? form;

  SurveySubmitRequestModel({this.userId, this.taskId, this.visitId, this.patientId, this.formId, this.form});

  SurveySubmitRequestModel.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    taskId = json['task_id'];
    visitId = json['visit_id'];
    patientId = json['patient_id'];
    formId = json['form_id'];
    if (json['form'] != null) {
      form = <Form>[];
      json['form'].forEach((v) {
        form!.add(new Form.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['user_id'] = this.userId;
    data['task_id'] = this.taskId;
    data['visit_id'] = this.visitId;
    data['patient_id'] = this.patientId;
    data['form_id'] = this.formId;
    if (this.form != null) {
      data['form'] = this.form!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Form {
  int? questionId;
  dynamic answer;

  Form({this.questionId, this.answer});

  Form.fromJson(Map<String, dynamic> json) {
    questionId = json['question_id'];
    answer = json['answer'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['question_id'] = this.questionId;
    data['answer'] = this.answer;
    return data;
  }
}
