import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/Text/StaticLocalizeText.dart';
import 'package:taurus/Provider/TasksProvider/tasksProvider.dart';
import 'package:taurus/Screen/CHWHome/SubmittedTasks/SubmittedTasksDetailView.dart';
import 'package:taurus/Utils/Constants/ColorConstants.dart';
import 'package:taurus/Utils/HelperFunction/HelperFunction.dart';

class SubmittedTasksViewUI extends StatefulWidget {
  const SubmittedTasksViewUI({super.key});

  @override
  State<SubmittedTasksViewUI> createState() => _SubmittedTasksViewUIState();
}

class _SubmittedTasksViewUIState extends State<SubmittedTasksViewUI> {
  @override
  Widget build(BuildContext context) {
    return Consumer<TasksProvider>(builder: (context, tasksProvider, child) {
      var submittedTasksList = tasksProvider.submittedTaskResponseModel?.data
              ?.where((element) => element.patientId != null)
              .toList() ??
          [];
      return submittedTasksList.isNotEmpty
          ? ListView.builder(
              itemCount: submittedTasksList.length,
              itemBuilder: (context, index) {
                var submittedTaskData = submittedTasksList[index];
                return InkWell(
                  onTap: () {
                    Navigator.of(context).push(
                      CupertinoPageRoute(builder: (context) {
                        return SubmittedTasksDetailView(
                          surveyName: submittedTaskData.form?.title,
                          surveyId: submittedTaskData.form?.id,
                          patientId: submittedTaskData.patientId,
                        );
                      }),
                    );
                  },
                  child: Container(
                    height: 62.sp,
                    margin: EdgeInsets.only(bottom: 16.sp),
                    decoration: BoxDecoration(
                        color: ColorConstants.whiteColor, border: Border.all(color: ColorConstants.chatGrey)),
                    child: ListTile(
                      dense: true,
                      title: StaticLocalizedText(
                        submittedTaskData.form?.title ?? '',
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        fontColor: ColorConstants.appPrimaryColor,
                      ),
                      subtitle: StaticLocalizedText(
                        HelperFunction().formatDate(submittedTaskData.updatedAt!),
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                        fontColor: ColorConstants.lightGray,
                      ),
                      trailing: Container(
                        width: 62.w,
                        height: 21.sp,
                        decoration: BoxDecoration(
                          color: ColorConstants.textFieldBorderColor,
                          borderRadius: BorderRadius.circular(4.r),
                        ),
                        child: Center(
                          child: StaticLocalizedText(
                            'View',
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                            fontColor: ColorConstants.appPrimaryColor,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              })
          : Center(
              child: StaticLocalizedText(
              'No submitted tasks',
              fontSize: 14.sp,
              fontColor: ColorConstants.lightGray,
            ));
    });
  }
}
