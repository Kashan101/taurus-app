import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:taurus/Components/CustomAppBarWidget/CustomAppBarWidget.dart';
import 'package:taurus/Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import 'package:taurus/Screen/CHWHome/DailyTasksListView/TasksSurveyFormView/taskSurveyFormView.dart';
import 'package:taurus/Screen/CHWHome/SubmittedTasks/submittedTaskDetailViewUI.dart';

import '../../../Model/SubmittedTasksModel/submittedTasksSurveyResponseModel.dart';
import '../../../Service/Api/ApiCallResponse.dart';
import '../../../Service/TasksServices/tasksServices.dart';
import '../DailyTasksListView/TasksSurveyFormView/taskSurveyFormViewUI.dart';

class SubmittedTasksDetailView extends StatefulWidget {
  final String? surveyName;
  final int? surveyId;
  final int? patientId;

  const SubmittedTasksDetailView({super.key, this.surveyName, this.surveyId, this.patientId});

  @override
  State<SubmittedTasksDetailView> createState() => _SubmittedTasksDetailViewState();
}

class _SubmittedTasksDetailViewState extends State<SubmittedTasksDetailView> {
  Future<ApiCallResponse<SubmittedTasksSurveyResponseModel>>? _getSubmittedTaskDetail;

  @override
  void initState() {
    // TODO: implement initState
    _getSubmittedTaskDetail =
        TasksServices().getSubmittedTaskDetail(context, widget.surveyId, widget.patientId);
    super.initState();
  }

  Future<void> _handleRefresh() async {
    setState(() {
      _getSubmittedTaskDetail =
          TasksServices().getSubmittedTaskDetail(context, widget.surveyId, widget.patientId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: _handleRefresh,
      child: CustomBackgroundLayer(
          child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: CustomAppBarWidget(title: widget.surveyName, showBackButton: true),
        body: FutureBuilder<ApiCallResponse<SubmittedTasksSurveyResponseModel>>(
            future: _getSubmittedTaskDetail,
            builder: (context, AsyncSnapshot<ApiCallResponse<SubmittedTasksSurveyResponseModel>> snapshot) {
              if (!snapshot.hasData) {
                return const Center(child: CupertinoActivityIndicator());
              } else {
                return SubmittedTaskDetailViewUI();
              }
            }),
      )),
    );
  }
}
