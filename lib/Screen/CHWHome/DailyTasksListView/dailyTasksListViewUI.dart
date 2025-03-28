import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:grouped_list/grouped_list.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Provider/TasksProvider/tasksProvider.dart';
import 'package:taurus/Screen/CHWHome/DailyTasksListView/buildSurveyCard.dart';
import 'package:taurus/Screen/CHWHome/VisitsView/addVisitView.dart';
import 'package:taurus/Screen/PatientHome/RegisterPatientScreens/RegisterPatientView.dart';
import 'package:taurus/Utils/HelperFunction/HelperFunction.dart';
import 'package:taurus/Utils/globalvariables.dart';

import '../../../Components/CustomCards/customCard.dart';
import '../../../Components/Text/StaticLocalizeText.dart';
import '../../../Utils/Constants/ColorConstants.dart';
import '../../HealthLiteracyScreen/healthLiteracyView.dart';
import 'buildBookingCard.dart';
import 'buildPollCard.dart';

class DailyTasksListViewUI extends StatefulWidget {
  const DailyTasksListViewUI({super.key});

  @override
  State<DailyTasksListViewUI> createState() => _DailyTasksListViewUIState();
}

class _DailyTasksListViewUIState extends State<DailyTasksListViewUI> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.sizeOf(context);
    return Consumer<TasksProvider>(builder: (context, tasksProvider, child) {
      var dailyTasksList = tasksProvider.tasksResponseModel?.data
              ?.where((element) => element.task != null && element.task?.sDate != null)
              .toList() ??
          [];
      dailyTasksList.sort((a, b) => b.id!.compareTo(a.id!));
      return dailyTasksList.isNotEmpty
          ? Padding(
              padding: EdgeInsets.symmetric(horizontal: 21.w, vertical: 10.sp),
              child: GroupedListView(
                order: GroupedListOrder.DESC,
                shrinkWrap: true,
                elements: dailyTasksList,
                groupBy: (element) => element.task?.sDate,
                groupSeparatorBuilder: (String? groupByValue) => Padding(
                  padding: EdgeInsets.symmetric(vertical: 10.sp),
                  child: StaticLocalizedText(
                    HelperFunction().formatDate(groupByValue!, shortStyle: true),
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                itemBuilder: (context, index) {
                  var dailyTaskData = index;
                  return Padding(
                    padding: EdgeInsets.only(bottom: 10.sp),
                    child: dailyTaskData.task?.type == 'Booking'
                        ? BuildBookingCard(
                            isPrimary: false,
                            title: dailyTaskData.task?.title,
                            description: dailyTaskData.task?.desc,
                            startDate: dailyTaskData.task?.sDate,
                            onTap: () {
                              tasksProvider.setTaskId = dailyTaskData.taskId!;
                              Navigator.of(context).push(
                                CupertinoPageRoute(builder: (context) {
                                  return const AddVisitPage();
                                }),
                              );
                            },
                          )
                        : dailyTaskData.task?.type == 'Survey'
                            ? BuildSurveyCard(
                                isPrimary: false,
                                title: dailyTaskData.task?.title,
                                description: dailyTaskData.task?.desc,
                                startDate: dailyTaskData.task?.sDate,
                                endDate: dailyTaskData.task?.eDate,
                                onTap: () {
                                  tasksProvider.setTaskId = dailyTaskData.taskId!;
                                  Navigator.of(context).push(
                                    CupertinoPageRoute(builder: (context) {
                                      return const AddVisitPage();
                                    }),
                                  );
                                },
                              )
                            : dailyTaskData.task?.type == 'Campaign'
                                ? CustomCard(
                                    isPrimary: false,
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
                                        isPrimary: false,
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
                                            isPrimary: false,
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
                                            isPrimary: false,
                                            iconData: Icons.task,
                                            title: dailyTaskData.task?.title,
                                            description: dailyTaskData.task?.desc ?? dailyTaskData.task?.note,
                                            startDate: dailyTaskData.task?.sDate,
                                            endDate: dailyTaskData.task?.eDate,
                                          ),
                  );
                },
              ))
          : Center(
              child: StaticLocalizedText(
                "No tasks",
                fontSize: 14.sp,
                fontColor: ColorConstants.lightGray,
              ),
            );
    });
  }
}
