import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:taurus/Model/TasksModel/TasksResponseModel.dart';
import 'package:taurus/Screen/CHWHome/DailyTasksListView/dashboardDailyTasksWidgetUI.dart';
import 'package:taurus/Screen/PatientHome/Dashboard/UserMessages/dashboardUserMessagesWidgetUI.dart';
import 'package:taurus/Service/TasksServices/tasksServices.dart';
import 'package:taurus/Service/UserMessagesServices/UserMessagesServices.dart';

import '../../../../Model/UserMessagesModel/userMessagesResponseModel.dart';
import '../../../../Service/Api/ApiCallResponse.dart';

class DashboardUserMessagesWidget extends StatefulWidget {
  const DashboardUserMessagesWidget({super.key});

  @override
  State<DashboardUserMessagesWidget> createState() => _DashboardUserMessagesWidgetState();
}

class _DashboardUserMessagesWidgetState extends State<DashboardUserMessagesWidget> {
  Future<ApiCallResponse<UserMessagesResponseModel>>? _getUserMessages;

  @override
  void initState() {
    // TODO: implement initState
    _getUserMessages = UserMessagesServices().getUserMessages(context);
    super.initState();
  }

  Future<void> _handleRefresh() async {
    setState(() {
      _getUserMessages = UserMessagesServices().getUserMessages(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.sizeOf(context);
    return RefreshIndicator(
      onRefresh: _handleRefresh,
      child: FutureBuilder<ApiCallResponse<UserMessagesResponseModel>?>(
          future: _getUserMessages,
          builder: (context, AsyncSnapshot<ApiCallResponse<UserMessagesResponseModel>?> snapshot) {
            if (!snapshot.hasData) {
              return const Center(child: CupertinoActivityIndicator());
            } else if (snapshot.hasError) {
              return SizedBox();
            } else {
              return DashboardUserMessagesWidgetUI(
                handleRefresh: _handleRefresh,
              );
            }
          }),
    );
  }
}
