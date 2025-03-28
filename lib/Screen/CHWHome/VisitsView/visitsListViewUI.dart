import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:grouped_list/grouped_list.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/ShowToast/ShowToast.dart';
import 'package:taurus/Provider/VisitsProvider/visitsProvider.dart';
import 'package:taurus/Screen/CHWHome/VisitsView/visitDetailView.dart';

import '../../../Components/Buttons/CustomFillButton.dart';
import '../../../Components/CustomOutlineTextField/CustomOutlineTextField.dart';
import '../../../Components/Text/StaticLocalizeText.dart';
import '../../../Utils/Constants/ColorConstants.dart';
import '../../../Utils/HelperFunction/HelperFunction.dart';
import '../DailyTasksListView/TasksSurveyFormView/taskSurveyFormView.dart';

class VisitsListViewUI extends StatefulWidget {
  final bool isFromTasks;
  final int? taskId;

  const VisitsListViewUI({super.key, this.isFromTasks = false, this.taskId});

  @override
  State<VisitsListViewUI> createState() => _VisitsListViewUIState();
}

class _VisitsListViewUIState extends State<VisitsListViewUI> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.sizeOf(context);
    return Consumer<VisitsProvider>(builder: (context, visitsProvider, child) {
      var visitsList = visitsProvider.filteredVisitsList;
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.sp),
        child: Column(
          children: [
            CustomOutlineTextFormField(
              controller: visitsProvider.searchController,
              hintText: 'Enter title',
              borderSideColor: ColorConstants.appPrimaryColor.withOpacity(0.19),
              borderRadius: 10.r,
              hintStyle: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w400),
              suffixIcon: SizedBox(
                height: 12.sp,
                width: 12.sp,
                child: const Icon(
                  CupertinoIcons.search,
                  color: ColorConstants.appPrimaryColor,
                ),
              ),
              onChanged: (val) {
                visitsProvider.searchController.text = val;
                visitsProvider.setFilteredVisitsList();
              },
            ),
            SizedBox(
              height: 18.sp,
            ),
            Expanded(
              child: visitsList.isNotEmpty
                  ? GroupedListView(
                      shrinkWrap: true,
                      order: GroupedListOrder.DESC,
                      elements: visitsList,
                      padding: EdgeInsets.only(bottom: 80.sp),
                      groupBy: (element) => element.date,
                      groupSeparatorBuilder: (String? groupByValue) => Padding(
                        padding: EdgeInsets.symmetric(vertical: 10.sp),
                        child: StaticLocalizedText(
                          HelperFunction().formatDate(groupByValue!, shortDate: true),
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      itemBuilder: (context, index) {
                        var visitData = index;
                        return Padding(
                            padding: EdgeInsets.only(bottom: 10.sp),
                            child: InkWell(
                              // onTap: () {
                              //   if (widget.isFromTasks) {
                              //     if (widget.taskId != null && widget.taskId == visitData.task?.id) {
                              //       visitsProvider.setVisitId = visitData.id;
                              //       if (visitData.task?.type == 'Survey') {
                              //         Navigator.of(context).push(
                              //           CupertinoPageRoute(builder: (context) {
                              //             return TaskSurveyFormView(
                              //               surveyId: visitData.task?.surveyId,
                              //               surveyName: visitData.task?.title,
                              //             );
                              //           }),
                              //         );
                              //       } else if (visitData.task?.type == 'Booking') {}
                              //     } else {
                              //       ShowToast().showToast(context, 'select the highlighted visit', error: true);
                              //     }
                              //   }
                              // },
                              child: Container(
                                width: size.width,
                                // height: 57.sp,
                                decoration: BoxDecoration(
                                  color: ColorConstants.transparent,
                                  borderRadius: BorderRadius.circular(12.r),
                                  border: Border.all(
                                      color: widget.taskId != null && widget.taskId == visitData.task?.id
                                          ? ColorConstants.appPrimaryColor
                                          : ColorConstants.appPrimaryColor.withOpacity(0.16)),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 12.sp),
                                  child: Row(
                                    children: [
                                      CircleAvatar(
                                        radius: 16.r,
                                        backgroundImage:
                                            visitData.patient != null && visitData.patient?.file != null
                                                ? Image.network(visitData.patient!.file!.path!).image
                                                : null,
                                      ),
                                      SizedBox(
                                        width: 23.w,
                                      ),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            StaticLocalizedText(
                                              '${visitData.houseNo}-${visitData.patient?.fullName}',
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w400,
                                              fontColor: ColorConstants.appPrimaryColor,
                                            ),
                                            SizedBox(
                                              height: 5.sp,
                                            ),
                                            StaticLocalizedText(
                                              visitData.task?.title ?? '',
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w400,
                                              fontColor: ColorConstants.lightGray,
                                            ),
                                          ],
                                        ),
                                      ),
                                      // Spacer(),
                                      CustomFilledButton(
                                        width: 45.w,
                                        height: 17.sp,
                                        title: "View",
                                        btnColor: ColorConstants.skyBlue.withOpacity(0.22),
                                        borderRadius: BorderRadius.circular(50.r),
                                        fontSize: 9.sp,
                                        fontWeight: FontWeight.w400,
                                        textColor: ColorConstants.appPrimaryColor,
                                        onPressed: () {
                                          Navigator.of(context).push(CupertinoPageRoute(builder: (context) {
                                            return VisitDetailView(
                                              visitData: visitData,
                                            );
                                          }));
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ));
                      },
                    )
                  : Center(
                      child: StaticLocalizedText(
                        "No visits",
                        fontSize: 14.sp,
                        fontColor: ColorConstants.lightGray,
                      ),
                    ),
            ),
          ],
        ),
      );
    });
  }
}
