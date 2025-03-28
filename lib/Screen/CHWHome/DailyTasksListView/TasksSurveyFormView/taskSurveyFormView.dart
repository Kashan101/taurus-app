import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Provider/TasksProvider/tasksProvider.dart';
import 'package:taurus/Screen/CHWHome/DailyTasksListView/TasksSurveyFormView/taskSurveyFormViewUI.dart';

import '../../../../Components/CustomAppBarWidget/CustomAppBarWidget.dart';
import '../../../../Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import '../../../../Model/SurveyFormModel/surveyFormResponseModel.dart';
import '../../../../Service/Api/ApiCallResponse.dart';
import '../../../../Service/TasksServices/tasksServices.dart';
import '../../../../Utils/Constants/ColorConstants.dart';

class TaskSurveyFormView extends StatefulWidget {
  final int? surveyId;
  final String? surveyName;
  final int? messageId;

  const TaskSurveyFormView({super.key, this.surveyId, this.surveyName, this.messageId});

  @override
  State<TaskSurveyFormView> createState() => _TaskSurveyFormViewState();
}

class _TaskSurveyFormViewState extends State<TaskSurveyFormView> {
  Future<ApiCallResponse<SurveyFormResponseModel>>? _getSurveyForm;

  @override
  void initState() {
    // TODO: implement initState
    _getSurveyForm = TasksServices().getSurveyForm(context, widget.surveyId!);
    super.initState();
  }

  Future<void> _handleRefresh() async {
    setState(() {
      _getSurveyForm = TasksServices().getSurveyForm(context, widget.surveyId!);
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (val) {
        if (val) {
          return;
        }
        context.read<TasksProvider>().resetSurvey();
        Navigator.pop(context, true);
      },
      child: CustomBackgroundLayer(
          child: RefreshIndicator(
        onRefresh: _handleRefresh,
        child: Scaffold(
          backgroundColor: ColorConstants.transparent,
          appBar: CustomAppBarWidget(
              title: widget.surveyName,
              showBackButton: true,
              onBack: () {
                context.read<TasksProvider>().resetSurvey();
                Navigator.pop(context, true);
              }),
          body: FutureBuilder<ApiCallResponse<SurveyFormResponseModel>?>(
              future: _getSurveyForm,
              builder: (context, AsyncSnapshot<ApiCallResponse<SurveyFormResponseModel>?> snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CupertinoActivityIndicator());
                } else if (snapshot.hasError) {
                  return SizedBox();
                } else {
                  return TaskSurveyFormViewUI(
                    messageId: widget.messageId,
                  );
                }
              }),
        ),
      )),
    );
  }
}
