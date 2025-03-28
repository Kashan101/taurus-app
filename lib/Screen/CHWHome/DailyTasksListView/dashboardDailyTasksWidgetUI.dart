import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/Text/StaticLocalizeText.dart';
import 'package:taurus/Provider/TasksProvider/tasksProvider.dart';
import 'package:taurus/Screen/CHWHome/DailyTasksListView/buildBookingCard.dart';
import 'package:taurus/Screen/CHWHome/DailyTasksListView/buildSurveyCard.dart';
import 'package:taurus/Screen/CHWHome/DailyTasksListView/dailyTasksListView.dart';
import 'package:taurus/Screen/HealthLiteracyScreen/healthLiteracyView.dart';
import 'package:taurus/Utils/Constants/ColorConstants.dart';

import '../../../Components/CustomCards/customCard.dart';
import '../../../Utils/HelperFunction/HelperFunction.dart';
import '../../PatientHome/Dashboard/UserMessages/GeneralDialogBoxUI.dart';
import '../../PatientHome/RegisterPatientScreens/RegisterPatientView.dart';
import '../VisitsView/addVisitView.dart';

class DashboardDailyTasksWidgetUI extends StatefulWidget {
  const DashboardDailyTasksWidgetUI({super.key});

  @override
  State<DashboardDailyTasksWidgetUI> createState() => _DashboardDailyTasksWidgetUIState();
}

class _DashboardDailyTasksWidgetUIState extends State<DashboardDailyTasksWidgetUI> {
  @override
  Widget build(BuildContext context) {
    return Consumer<TasksProvider>(builder: (context, tasksProvider, child) {
      var dailyTasksList = tasksProvider.newTasksResponseModel?.data
              ?.where((element) => element.task != null && element.task?.sDate != null)
              .toList() ??
          [];
      dailyTasksList.sort((a, b) => b.id!.compareTo(a.id!));
      return Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              StaticLocalizedText(
                'Tasks کام',
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
              ),
              InkWell(
                onTap: () {
                  Navigator.of(context).push(
                    CupertinoPageRoute(builder: (context) {
                      return const DailyTasksListView();
                    }),
                  );
                },
                child: StaticLocalizedText(
                  'View all',
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                  fontColor: ColorConstants.lightGray,
                  decoration: TextDecoration.underline,
                ),
              ),
            ],
          ),
          SizedBox(height: 17.sp),
          SizedBox(
            height: 106.sp,
            child: dailyTasksList.isNotEmpty
                ? ListView.builder(
                    itemCount: dailyTasksList.length,
                    shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, idx) {
                      var dailyTaskData = dailyTasksList[idx];
                      return dailyTaskData.task?.type == 'Booking'
                          ? BuildBookingCard(
                              title: dailyTaskData.task?.title,
                              description: dailyTaskData.task?.desc,
                              startDate: dailyTaskData.task?.sDate,
                              onTap: () {
                                tasksProvider.setTaskId = dailyTaskData.taskId!;
                                Navigator.of(context).push(
                                  CupertinoPageRoute(builder: (context) {
                                    return AddVisitPage();
                                  }),
                                );
                              },
                            )
                          : dailyTaskData.task?.type == 'Survey'
                              ? BuildSurveyCard(
                                  title: dailyTaskData.task?.title,
                                  description: dailyTaskData.task?.desc,
                                  startDate: dailyTaskData.task?.sDate,
                                  endDate: dailyTaskData.task?.eDate,
                                  onTap: () {
                                    tasksProvider.setTaskId = dailyTaskData.taskId!;
                                    Navigator.of(context).push(
                                      CupertinoPageRoute(builder: (context) {
                                        return AddVisitPage();
                                      }),
                                    );
                                  },
                                )
                              : dailyTaskData.task?.type == 'Campaign'
                                  ? CustomCard(
                                      iconData: Icons.campaign,
                                      title: dailyTaskData.task?.title,
                                      description: dailyTaskData.task?.desc,
                                      startDate: dailyTaskData.task?.sDate,
                                      endDate: dailyTaskData.task?.eDate,
                                      onTap: () {
                                        tasksProvider.setTaskId = dailyTaskData.taskId!;
                                        Navigator.of(context).push(
                                          CupertinoPageRoute(builder: (context) {
                                            return AddVisitPage();
                                          }),
                                        );
                                      },
                                    )
                                  : dailyTaskData.task?.type == 'UserRegistration'
                                      ? CustomCard(
                                          iconData: CupertinoIcons.person_add_solid,
                                          title: dailyTaskData.task?.title,
                                          description: dailyTaskData.task?.desc ?? 'Register a new user',
                                          startDate: dailyTaskData.task?.sDate,
                                          endDate: dailyTaskData.task?.eDate,
                                          onTap: () {
                                            Navigator.of(context).push(
                                              CupertinoPageRoute(builder: (context) {
                                                return const RegisterPatientView();
                                              }),
                                            );
                                          },
                                        )
                                      : dailyTaskData.task?.type == 'Knowledge'
                                          ? CustomCard(
                                              iconData: CupertinoIcons.book_fill,
                                              title: dailyTaskData.task?.title,
                                              description: dailyTaskData.task?.desc,
                                              startDate: dailyTaskData.task?.sDate,
                                              endDate: dailyTaskData.task?.eDate,
                                              onTap: () {
                                                Navigator.of(context).push(
                                                  CupertinoPageRoute(builder: (context) {
                                                    return HealthLiteracyView(
                                                      categoryId: dailyTaskData.task?.knowledge?.categoryId,
                                                      categoryName: dailyTaskData.task?.knowledge?.title,
                                                    );
                                                  }),
                                                );
                                              },
                                            )
                                          : CustomCard(
                                              iconData: Icons.task,
                                              title: dailyTaskData.task?.title,
                                              description:
                                                  dailyTaskData.task?.desc ?? dailyTaskData.task?.note,
                                              startDate: dailyTaskData.task?.sDate,
                                              endDate: dailyTaskData.task?.eDate,
                                              onTap: () {
                                                var textStyle = TextStyle(
                                                    fontSize: 12.sp,
                                                    fontWeight: FontWeight.w400,
                                                    color: ColorConstants.lightGray,
                                                    overflow: TextOverflow.ellipsis);
                                                if (HelperFunction().hasTextOverflow(
                                                    dailyTaskData.task?.note, textStyle, 1,
                                                    maxWidth: MediaQuery.sizeOf(context).width)) {
                                                  showDialog(
                                                      context: context,
                                                      builder: (_) {
                                                        return GeneralDialogBoxUI(
                                                          description: dailyTaskData.task?.note,
                                                        );
                                                      });
                                                } else {
                                                  print('No need');
                                                }
                                              },
                                            );
                    })
                : Container(
                    decoration: BoxDecoration(
                        color: ColorConstants.skyBlue.withOpacity(0.41),
                        borderRadius: BorderRadius.circular(9.r)),
                    child: Center(
                      child: StaticLocalizedText(
                        'No tasks for today',
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
          )
        ],
      );
    });
  }
}
