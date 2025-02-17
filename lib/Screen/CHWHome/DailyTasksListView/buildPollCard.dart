import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../Components/Text/StaticLocalizeText.dart';
import '../../../Utils/Constants/ColorConstants.dart';
import '../../../Utils/HelperFunction/HelperFunction.dart';

class BuildPollCard extends StatefulWidget {
  final String? title;
  final String? description;
  final String? startDate;
  final String? endDate;

  const BuildPollCard({super.key, this.title, this.description, this.startDate, this.endDate});

  @override
  State<BuildPollCard> createState() => _BuildPollCardState();
}

class _BuildPollCardState extends State<BuildPollCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 336.w,
      margin: EdgeInsets.only(right: 8.w),
      decoration: BoxDecoration(
          color: ColorConstants.skyBlue.withOpacity(0.41), borderRadius: BorderRadius.circular(9.r)),
      child: Stack(
        alignment: Alignment.centerRight,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 26.w,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.bar_chart,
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
                SizedBox(
                  height: 10.sp,
                ),
                StaticLocalizedText(
                  // widget.description ?? '',
                  'Are You Satisfied by your latest doctor appointment?',
                  textAlign: TextAlign.start,
                  style: TextStyle(
                    letterSpacing: -0.3,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    color: ColorConstants.lightGray,
                  ),
                ),
                SizedBox(
                  height: 10.sp,
                ),
                Row(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 10.sp,
                          height: 10.sp,
                          child: Radio(
                            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            autofocus: false,
                            activeColor: ColorConstants.appPrimaryColor,
                            // checkColor: Colors.white,
                            value: true,
                            onChanged: (bool? value) {},
                            groupValue: true,
                          ),
                        ),
                        SizedBox(
                          width: 9.w,
                        ),
                        StaticLocalizedText(
                          'Yes',
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          fontColor: ColorConstants.lightGray,
                        )
                      ],
                    ),
                    SizedBox(
                      width: 64.w,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 10.sp,
                          height: 10.sp,
                          child: Radio(
                            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            autofocus: false,
                            activeColor: ColorConstants.appPrimaryColor,
                            // checkColor: Colors.white,
                            value: false,
                            onChanged: (bool? value) {},
                            groupValue: true,
                          ),
                        ),
                        SizedBox(
                          width: 9.w,
                        ),
                        StaticLocalizedText(
                          'No',
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          fontColor: ColorConstants.lightGray,
                        )
                      ],
                    ),
                  ],
                )
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 26.w, vertical: 10.sp),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                StaticLocalizedText(
                  HelperFunction().formatDate(widget.startDate!, shortStyle: true),
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w400,
                  fontColor: ColorConstants.darkText,
                ),
                StaticLocalizedText(
                  'End date: ${HelperFunction().formatDate(widget.endDate!, shortDate: true)}',
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w400,
                  fontColor: ColorConstants.redLight,
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
