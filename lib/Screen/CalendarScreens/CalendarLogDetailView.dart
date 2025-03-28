import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taurus/Components/CustomAppBarWidget/CustomAppBarWidget.dart';
import 'package:taurus/Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import 'package:taurus/Components/Text/StaticLocalizeText.dart';
import 'package:taurus/Utils/Constants/ColorConstants.dart';

import '../../Model/AppointmentModel/AppointmentResponseModel.dart';

class CalendarLogDetailView extends StatefulWidget {
  final String? monthName;
  final String? selectedDate;
  final List<AppointmentData>? appointments;

  const CalendarLogDetailView({super.key, this.monthName, this.selectedDate, this.appointments});

  @override
  State<CalendarLogDetailView> createState() => _CalendarLogDetailViewState();
}

class _CalendarLogDetailViewState extends State<CalendarLogDetailView> {
  @override
  Widget build(BuildContext context) {
    return CustomBackgroundLayer(
        child: Scaffold(
      backgroundColor: Colors.transparent,
      appBar: CustomAppBarWidget(title: widget.monthName, showBackButton: true),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 26.w, vertical: 10.sp),
            child: StaticLocalizedText(
              '${widget.selectedDate}',
              fontSize: 18.sp,
              fontWeight: FontWeight.w500,
              fontColor: ColorConstants.appPrimaryColor,
            ),
          ),
          Divider(
            height: 5.sp,
            color: ColorConstants.blackColor.withOpacity(0.06),
          ),
          Expanded(
              child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 20.w,
            ),
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: widget.appointments?.length,
              itemBuilder: (context, index) {
                var appointmentData = widget.appointments?[index];
                return Container(
                  height: 26.sp,
                  margin: EdgeInsets.symmetric(vertical: 11.5.sp),
                  child: Row(
                    children: [
                      VerticalDivider(
                        width: 0,
                        thickness: 6.sp,
                        color: ColorConstants.skyBlue,
                      ),
                      SizedBox(
                        width: 9.w,
                      ),
                      Icon(
                        CupertinoIcons.calendar,
                        color: ColorConstants.appPrimaryColor,
                        size: 12.sp,
                      ),
                      SizedBox(
                        width: 12.w,
                      ),
                      appointmentData?.patient?.houseNo != null
                          ? StaticLocalizedText(
                              "${appointmentData?.patient?.houseNo}'s",
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              fontColor: ColorConstants.appPrimaryColor,
                            )
                          : SizedBox(),
                      VerticalDivider(
                        width: 10.w,
                        thickness: 1.sp,
                        color: ColorConstants.lightGray,
                        indent: 3.sp,
                        endIndent: 3.sp,
                      ),
                      Expanded(
                        child: StaticLocalizedText(
                          "${appointmentData?.patient?.fullName} Appointment",
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          fontColor: ColorConstants.darkText,
                        ),
                      ),
                      StaticLocalizedText(
                        "${appointmentData?.sTime}",
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        fontColor: ColorConstants.lightGray,
                      )
                    ],
                  ),
                );
              },
            ),
          ))
        ],
      ),
    ));
  }
}
