import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:sep3/Components/CustomCards/customCard.dart';
import 'package:sep3/Components/Text/StaticLocalizeText.dart';
import 'package:sep3/Provider/UserMessagesProvider/userMessagesProvider.dart';
import 'package:sep3/Screen/CHWHome/DailyTasksListView/buildSurveyCard.dart';
import 'package:sep3/Screen/PatientHome/Dashboard/UserMessages/GeneralDialogBoxUI.dart';
import 'package:sep3/Screen/PatientHome/Dashboard/UserMessages/userMessagesListView.dart';
import 'package:sep3/Utils/Constants/ColorConstants.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:sep3/Utils/HelperFunction/HelperFunction.dart';
import '../../../../Service/UserMessagesServices/UserMessagesServices.dart';
import '../../../CHWHome/DailyTasksListView/TasksSurveyFormView/taskSurveyFormView.dart';
import '../../../HealthLiteracyScreen/healthLiteracyView.dart';
import '../availableDoctorsListView.dart';

class DashboardUserMessagesWidgetUI extends StatefulWidget {
  final Function()? handleRefresh;

  const DashboardUserMessagesWidgetUI({super.key, this.handleRefresh});

  @override
  State<DashboardUserMessagesWidgetUI> createState() => _DashboardUserMessagesWidgetUIState();
}

class _DashboardUserMessagesWidgetUIState extends State<DashboardUserMessagesWidgetUI> {
  @override
  Widget build(BuildContext context) {
    return Consumer<UserMessagesProvider>(builder: (context, userMessagesProvider, child) {
      var newMessages = userMessagesProvider.userMessagesResponseModel?.data?.newMessages?.toList() ?? [];
      newMessages.sort((a, b) => b.id!.compareTo(a.id!));
      return Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              StaticLocalizedText(
                'Message پیغام',
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
              ),
              InkWell(
                onTap: () {
                  Navigator.of(context).push(
                    CupertinoPageRoute(builder: (context) {
                      return const UserMessagesListView();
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
            child: newMessages.isNotEmpty
                ? ListView.builder(
                    itemCount: newMessages.length,
                    shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, idx) {
                      var newMessagesData = newMessages[idx];
                      return InkWell(
                          onTap: () async {
                            if (newMessagesData.type != 'General') {
                              await UserMessagesServices()
                                  .updateUserMessageStatus(context, newMessagesData.id!, isViewed: true)
                                  .then((value) {
                                if (value.responseData != null && value.responseData!.success!) {
                                  widget.handleRefresh!();
                                }
                              });
                            }

                            if (newMessagesData.type == 'Survey') {
                              Navigator.of(context).push(
                                CupertinoPageRoute(builder: (context) {
                                  return TaskSurveyFormView(
                                    surveyId: newMessagesData.surveyId,
                                    surveyName: newMessagesData.survey?.title,
                                    messageId: newMessagesData.id,
                                  );
                                }),
                              );
                            } else if (newMessagesData.type == 'Knowledge') {
                              Navigator.of(context).push(
                                CupertinoPageRoute(builder: (context) {
                                  return HealthLiteracyView(
                                    categoryId: newMessagesData.knowledge?.categoryId,
                                    categoryName: newMessagesData.knowledge?.title,
                                  );
                                }),
                              );
                            } else if (newMessagesData.type == 'Booking') {
                              Navigator.of(context).push(
                                CupertinoPageRoute(builder: (context) {
                                  return AvailableDoctorListScreen();
                                }),
                              );
                            }
                          },
                          child: newMessagesData.type == 'Survey'
                              ? BuildSurveyCard(
                                  title: 'Survey',
                                  description: newMessagesData.survey?.title,
                                  // startDate: dailyTaskData.task?.sDate,
                                  // endDate: dailyTaskData.task?.eDate,
                                )
                              : newMessagesData.type == 'Knowledge'
                                  ? CustomCard(
                                      title: 'Knowledge',
                                      description: newMessagesData.knowledge?.title,
                                      iconData: Symbols.import_contacts,
                                    )
                                  : newMessagesData.type == 'General'
                                      ? CustomCard(
                                          title: 'General',
                                          description: newMessagesData.text,
                                          iconData: Symbols.e911_emergency_rounded,
                                          onTap: () {
                                            var textStyle = TextStyle(
                                                fontSize: 12.sp,
                                                fontWeight: FontWeight.w400,
                                                color: ColorConstants.lightGray,
                                                overflow: TextOverflow.ellipsis);
                                            if (HelperFunction().hasTextOverflow(
                                                newMessagesData.text, textStyle, 1,
                                                maxWidth: MediaQuery.sizeOf(context).width)) {
                                              showDialog(
                                                  context: context,
                                                  builder: (_) {
                                                    return GeneralDialogBoxUI(
                                                      description: newMessagesData.text,
                                                    );
                                                  });
                                            } else {
                                              print('No need');
                                            }
                                          },
                                        )
                                      : newMessagesData.type == 'Booking'
                                          ? const CustomCard(
                                              title: 'Booking',
                                              description:
                                                  "Your Appointment request is been accepted please book your slot",
                                              iconData: CupertinoIcons.calendar,
                                            )
                                          : SizedBox());
                      // : BuildPollCard(
                      //     title: dailyTaskData.task?.title,
                      //     description: dailyTaskData.task?.desc,
                      //     startDate: dailyTaskData.task?.sDate,
                      //     endDate: dailyTaskData.task?.eDate,
                      //   );
                    })
                : Container(
                    decoration: BoxDecoration(
                        color: ColorConstants.skyBlue.withOpacity(0.41),
                        borderRadius: BorderRadius.circular(9.r)),
                    child: Center(
                      child: StaticLocalizedText(
                        'No messages for today',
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
