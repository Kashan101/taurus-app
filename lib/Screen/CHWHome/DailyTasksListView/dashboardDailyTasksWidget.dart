import 'package:flutter/cupertino.dart';
import 'package:sep3/Model/TasksModel/TasksResponseModel.dart';
import 'package:sep3/Screen/CHWHome/DailyTasksListView/dashboardDailyTasksWidgetUI.dart';
import 'package:sep3/Service/TasksServices/tasksServices.dart';

import '../../../Service/Api/ApiCallResponse.dart';

class DashboardDailyTasksWidget extends StatefulWidget {
  const DashboardDailyTasksWidget({super.key});

  @override
  State<DashboardDailyTasksWidget> createState() => _DashboardDailyTasksWidgetState();
}

class _DashboardDailyTasksWidgetState extends State<DashboardDailyTasksWidget> {
  Future<ApiCallResponse<TasksResponseModel>>? _getDailyTasks;

  @override
  void initState() {
    // TODO: implement initState
    _getDailyTasks = TasksServices().getTasksList(context, isToday: true);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.sizeOf(context);
    return FutureBuilder<ApiCallResponse<TasksResponseModel>?>(
        future: _getDailyTasks,
        builder: (context, AsyncSnapshot<ApiCallResponse<TasksResponseModel>?> snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CupertinoActivityIndicator());
          } else if (snapshot.hasError) {
            return SizedBox();
          } else {
            return DashboardDailyTasksWidgetUI();
          }
        });
  }
}
