import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../Components/Text/StaticLocalizeText.dart';
import '../../../Utils/Constants/ColorConstants.dart';
import '../../../Utils/HelperFunction/HelperFunction.dart';

class BuildBookingCard extends StatefulWidget {
  final String? title;
  final String? description;
  final String? startDate;
  final Function()? onTap;
  final bool isPrimary;

  const BuildBookingCard(
      {super.key, this.title, this.description, this.startDate, this.onTap, this.isPrimary = true});

  @override
  State<BuildBookingCard> createState() => _BuildBookingCardState();
}

class _BuildBookingCardState extends State<BuildBookingCard> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.onTap,
      child: Container(
        width: widget.isPrimary ? 336.w : MediaQuery.sizeOf(context).width,
        margin: widget.isPrimary ? EdgeInsets.only(right: 8.w) : null,
        decoration: BoxDecoration(
            color: widget.isPrimary ? ColorConstants.skyBlue.withOpacity(0.41) : ColorConstants.whiteColor,
            borderRadius: BorderRadius.circular(9.r),
            border: widget.isPrimary ? null : Border.all(color: ColorConstants.blackColor.withOpacity(0.13))),
        child: Stack(
          alignment: Alignment.centerRight,
          children: [
            Padding(
              padding: EdgeInsets.all(
                16.w,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.calendar_month_outlined,
                            color: ColorConstants.appPrimaryColor,
                            size: 12.sp,
                          ),
                          SizedBox(
                            width: 5.w,
                          ),
                          StaticLocalizedText(
                            widget.title ?? '',
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            fontColor: ColorConstants.appPrimaryColor,
                          )
                        ],
                      ),
                      StaticLocalizedText(
                        HelperFunction().formatDate(widget.startDate!, shortStyle: true),
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w400,
                        fontColor: ColorConstants.darkText,
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10.sp,
                  ),
                  StaticLocalizedText(
                    // dailyTaskData.task?.desc ?? '',
                    'Your Appointment request is been accepted please book your slot',
                    textAlign: TextAlign.start,
                    style: TextStyle(
                      // letterSpacing: -0.3,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                      color: ColorConstants.lightGray,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
