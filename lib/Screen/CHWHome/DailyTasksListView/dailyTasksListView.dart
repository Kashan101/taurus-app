import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taurus/Components/CustomAppBarWidget/CustomAppBarWidget.dart';
import 'package:taurus/Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import 'package:taurus/Screen/CHWHome/DailyTasksListView/dailyTasksListViewUI.dart';
import 'package:taurus/Utils/globalvariables.dart';

import '../../../Components/Buttons/customBackButton.dart';
import '../../../Components/Text/StaticLocalizeText.dart';
import '../../../Model/TasksModel/TasksResponseModel.dart';
import '../../../Service/Api/ApiCallResponse.dart';
import '../../../Service/TasksServices/tasksServices.dart';
import '../../../Utils/Constants/AssetsConstants.dart';
import '../../../Utils/Constants/ColorConstants.dart';

class DailyTasksListView extends StatefulWidget {
  const DailyTasksListView({super.key});

  @override
  State<DailyTasksListView> createState() => _DailyTasksListViewState();
}

class _DailyTasksListViewState extends State<DailyTasksListView> {
  Future<ApiCallResponse<TasksResponseModel>>? _getDailyTasks;

  @override
  void initState() {
    // TODO: implement initState
    _getDailyTasks = TasksServices().getTasksList(context);
    super.initState();
  }

  Future<void> _handleRefresh() async {
    setState(() {
      _getDailyTasks = TasksServices().getTasksList(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.sizeOf(context);
    return CustomBackgroundLayer(
        child: RefreshIndicator(
      onRefresh: _handleRefresh,
      child: Scaffold(
        backgroundColor: ColorConstants.transparent,
        appBar: CustomAppBarWidget(
          title: userType == 'chw' ? 'Tasks' : 'Messages',
          showBackButton: true,
        ),
        body: FutureBuilder<ApiCallResponse<TasksResponseModel>?>(
            future: _getDailyTasks,
            builder: (context, AsyncSnapshot<ApiCallResponse<TasksResponseModel>?> snapshot) {
              if (!snapshot.hasData) {
                return const Center(child: CupertinoActivityIndicator());
              } else if (snapshot.hasError) {
                return SizedBox();
              } else {
                return DailyTasksListViewUI();
              }
            }),
      ),
    ));
  }
}
