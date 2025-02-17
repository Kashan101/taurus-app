import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../Components/Text/StaticLocalizeText.dart';
import '../../../Utils/Constants/ColorConstants.dart';
import '../../../Utils/HelperFunction/HelperFunction.dart';

class BuildSurveyCard extends StatefulWidget {
  final String? title;
  final String? description;
  final String? startDate;
  final String? endDate;
  final Function()? onTap;
  final bool isPrimary;

  const BuildSurveyCard(
      {super.key,
      this.title,
      this.description,
      this.startDate,
      this.endDate,
      this.onTap,
      this.isPrimary = true});

  @override
  State<BuildSurveyCard> createState() => _BuildSurveyCardState();
}

class _BuildSurveyCardState extends State<BuildSurveyCard> {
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
            border: widget.isPrimary
                ? null
                : Border.all(
                    color: ColorConstants.blackColor.withOpacity(0.13),
                  )),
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
                      widget.startDate != null
                          ? StaticLocalizedText(
                              HelperFunction().formatDate(widget.startDate!, shortStyle: true),
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w400,
                              fontColor: ColorConstants.darkText,
                            )
                          : SizedBox(),
                    ],
                  ),
                  SizedBox(
                    height: 10.sp,
                  ),
                  StaticLocalizedText(
                    widget.description ?? '',
                    textAlign: TextAlign.start,
                    style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: ColorConstants.lightGray,
                        overflow: TextOverflow.ellipsis),
                    maxLines: widget.isPrimary ? 2 : null,
                  ),
                  widget.isPrimary ? Spacer() : SizedBox(),
                  widget.endDate != null
                      ? Align(
                          alignment: Alignment.centerRight,
                          child: StaticLocalizedText(
                            "End date: ${HelperFunction().formatDate(widget.endDate!, shortDate: true)}",
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w400,
                            fontColor: ColorConstants.redLight,
                          ),
                        )
                      : SizedBox(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
