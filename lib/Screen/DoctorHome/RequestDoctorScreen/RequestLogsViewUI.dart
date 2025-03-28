import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/Text/StaticLocalizeText.dart';
import 'package:taurus/Provider/DoctorProvider/DoctorProvider.dart';
import 'package:taurus/Provider/RequestLogsProvider/RequestLogsProvider.dart';
import 'package:taurus/Utils/Constants/ColorConstants.dart';
import 'package:taurus/Utils/HelperFunction/HelperFunction.dart';

import 'RequestLogDetailView.dart';

class RequestLogsViewUI extends StatefulWidget {
  const RequestLogsViewUI({super.key});

  @override
  State<RequestLogsViewUI> createState() => _RequestLogsViewUIState();
}

class _RequestLogsViewUIState extends State<RequestLogsViewUI> {
  @override
  Widget build(BuildContext context) {
    return Consumer2<RequestLogsProvider, DoctorProvider>(
        builder: (context, requestLogsProvider, doctorProvider, child) {
      var requestLogsList = requestLogsProvider.requestLogsResponseModel?.data?.toList() ?? [];
      return requestLogsList.isNotEmpty
          ? ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: requestLogsList.length,
              itemBuilder: (context, index) {
                var requestLogData = requestLogsList[index];
                return Container(
                  height: 57.sp,
                  decoration:
                      BoxDecoration(border: Border(bottom: BorderSide(color: ColorConstants.borderColor))),
                  child: ListTile(
                    onTap: () {
                      Navigator.of(context).push(
                        CupertinoPageRoute(builder: (context) {
                          return RequestLogDetailView(
                            requestLogData: requestLogData,
                          );
                        }),
                      );
                    },
                    contentPadding: EdgeInsets.symmetric(horizontal: 20.w),
                    tileColor: ColorConstants.whiteColor,
                    title: Row(
                      children: [
                        StaticLocalizedText(
                          "${doctorProvider.getSpecializationById(requestLogData.categoyId!)?.title ?? ""}-",
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w500,
                          fontColor: ColorConstants.blackColor,
                        ),
                        StaticLocalizedText(
                          requestLogData.houseNo ?? '',
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w500,
                          fontColor: ColorConstants.skyBlue,
                        ),
                      ],
                    ),
                    trailing: StaticLocalizedText(
                      HelperFunction().formatDate(requestLogData.createdAt!, shortDate: true),
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w400,
                      fontColor: ColorConstants.appDarkPrimaryColor,
                    ),
                  ),
                );
              })
          : Center(
              child: StaticLocalizedText(
                'No request logs',
                fontSize: 14.sp,
                fontColor: ColorConstants.lightGray,
              ),
            );
    });
  }
}
