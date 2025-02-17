import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:provider/provider.dart';
import 'package:sep3/Provider/UserMessagesProvider/userMessagesProvider.dart';
import 'package:sep3/Screen/PatientHome/Dashboard/availableDoctorsListView.dart';
import 'package:sep3/Service/UserMessagesServices/UserMessagesServices.dart';

import '../../../../Components/CustomCards/customCard.dart';
import '../../../../Components/Text/StaticLocalizeText.dart';
import '../../../../Model/UserMessagesModel/userMessagesResponseModel.dart';
import '../../../../Utils/Constants/ColorConstants.dart';
import '../../../CHWHome/DailyTasksListView/TasksSurveyFormView/taskSurveyFormView.dart';
import '../../../CHWHome/DailyTasksListView/buildSurveyCard.dart';
import '../../../HealthLiteracyScreen/healthLiteracyView.dart';

class UserMessagesListViewUI extends StatefulWidget {
  final Function()? handleRefresh;

  const UserMessagesListViewUI({super.key, this.handleRefresh});

  @override
  State<UserMessagesListViewUI> createState() => _UserMessagesListViewUIState();
}

class _UserMessagesListViewUIState extends State<UserMessagesListViewUI> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.sizeOf(context);
    return Consumer<UserMessagesProvider>(builder: (context, userMessagesProvider, child) {
      var newMessages = userMessagesProvider.userMessagesResponseModel?.data?.newMessages?.toList() ?? [];
      newMessages.sort((a, b) => b.id!.compareTo(a.id!));
      var earlierMessages =
          userMessagesProvider.userMessagesResponseModel?.data?.earlierMessages?.toList() ?? [];
      earlierMessages.sort((a, b) => b.id!.compareTo(a.id!));
      return newMessages.isNotEmpty || earlierMessages.isNotEmpty
          ? Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: ListView(
                shrinkWrap: true,
                children: [
                  SizedBox(
                    height: 20.sp,
                  ),
                  newMessages.isNotEmpty
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            StaticLocalizedText(
                              'New نئی',
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                            ),
                            SizedBox(
                              height: 11.sp,
                            ),
                            ListView.builder(
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                itemCount: newMessages.length,
                                itemBuilder: (context, index) {
                                  var newMessagesData = newMessages[index];
                                  return _buildMessagesCard(newMessagesData);
                                }),
                          ],
                        )
                      : SizedBox(),
                  earlierMessages.isNotEmpty
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            StaticLocalizedText(
                              'Earlier قبل ازیں',
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                            ),
                            SizedBox(
                              height: 11.sp,
                            ),
                            ListView.builder(
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                itemCount: earlierMessages.length,
                                itemBuilder: (context, index) {
                                  var earlierMessagesData = earlierMessages[index];
                                  return _buildMessagesCard(earlierMessagesData, isEarlier: true);
                                }),
                          ],
                        )
                      : SizedBox()
                ],
              ),
            )
          : Center(
              child: StaticLocalizedText(
                "No messages",
                fontSize: 14.sp,
                fontColor: ColorConstants.lightGray,
              ),
            );
    });
  }

  Widget _buildMessagesCard(MessagesData messagesData, {bool isEarlier = false}) {
    return Padding(
      padding: EdgeInsets.only(bottom: 10.sp),
      child: InkWell(
          onTap: () async {
            if (!isEarlier) {
              if (messagesData.type != 'General') {
                await UserMessagesServices()
                    .updateUserMessageStatus(context, messagesData.id!, isViewed: true)
                    .then((value) {
                  if (value.responseData != null && value.responseData!.success!) {
                    widget.handleRefresh!();
                  }
                });
              }
            }
            if (messagesData.type == 'Survey') {
              Navigator.of(context).push(
                CupertinoPageRoute(builder: (context) {
                  return TaskSurveyFormView(
                    surveyId: messagesData.surveyId,
                    surveyName: messagesData.survey?.title,
                    messageId: messagesData.id,
                  );
                }),
              );
            } else if (messagesData.type == 'Knowledge') {
              Navigator.of(context).push(
                CupertinoPageRoute(builder: (context) {
                  return HealthLiteracyView(
                    categoryId: messagesData.knowledge?.categoryId,
                    categoryName: messagesData.knowledge?.title,
                  );
                }),
              );
            } else if (messagesData.type == 'Booking') {
              Navigator.of(context).push(
                CupertinoPageRoute(builder: (context) {
                  return AvailableDoctorListScreen();
                }),
              );
            }
          },
          child: messagesData.type == 'Survey'
              ? BuildSurveyCard(
                  isPrimary: false,
                  title: 'Survey',
                  description: messagesData.survey?.title,
                  // startDate: dailyTaskData.task?.sDate,
                  // endDate: dailyTaskData.task?.eDate,
                )
              : messagesData.type == 'Knowledge'
                  ? CustomCard(
                      isPrimary: false,
                      title: 'Knowledge',
                      description: messagesData.knowledge?.title,
                      iconData: Symbols.import_contacts,
                    )
                  : messagesData.type == 'General'
                      ? CustomCard(
                          isPrimary: false,
                          title: 'General',
                          description: messagesData.text,
                          iconData: Symbols.e911_emergency_rounded,
                        )
                      : messagesData.type == 'Booking'
                          ? CustomCard(
                              isPrimary: false,
                              title: 'Booking',
                              description: "Your Appointment request is been accepted please book your slot",
                              iconData: CupertinoIcons.calendar,
                            )
                          : SizedBox()),
    );
  }
}
