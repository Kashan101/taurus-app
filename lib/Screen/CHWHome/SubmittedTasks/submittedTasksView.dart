import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:taurus/Components/CustomAppBarWidget/CustomAppBarWidget.dart';
import 'package:taurus/Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import 'package:taurus/Model/SubmittedTasksModel/submittedTasksResponseModel.dart';
import 'package:taurus/Screen/CHWHome/SubmittedTasks/submittedTasksViewUI.dart';

import '../../../Service/Api/ApiCallResponse.dart';
import '../../../Service/TasksServices/tasksServices.dart';

class SubmittedTasksView extends StatefulWidget {
  const SubmittedTasksView({super.key});

  @override
  State<SubmittedTasksView> createState() => _SubmittedTasksViewState();
}

class _SubmittedTasksViewState extends State<SubmittedTasksView> {
  Future<ApiCallResponse<SubmittedTasksResponseModel>>? _getSubmittedTasks;

  @override
  void initState() {
    // TODO: implement initState
    _getSubmittedTasks = TasksServices().getSubmittedTasks(context);
    super.initState();
  }

  Future<void> _handleRefresh() async {
    setState(() {
      _getSubmittedTasks = TasksServices().getSubmittedTasks(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: _handleRefresh,
      child: CustomBackgroundLayer(
          child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: CustomAppBarWidget(title: 'Submitted Tasks', showBackButton: true),
        body: FutureBuilder<ApiCallResponse<SubmittedTasksResponseModel>>(
            future: _getSubmittedTasks,
            builder: (context, AsyncSnapshot<ApiCallResponse<SubmittedTasksResponseModel>> snapshot) {
              if (!snapshot.hasData) {
                return const Center(child: CupertinoActivityIndicator());
              } else {
                return SubmittedTasksViewUI();
              }
            }),
      )),
    );
  }
}
