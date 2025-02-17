import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sep3/Components/Buttons/CustomFillButton.dart';
import 'package:sep3/Screen/CHWHome/VisitsView/visitsListView.dart';
import 'package:sep3/Utils/Constants/ColorConstants.dart';

import '../../../Components/Text/StaticLocalizeText.dart';

class VisitDashboardWidget extends StatefulWidget {
  const VisitDashboardWidget({super.key});

  @override
  State<VisitDashboardWidget> createState() => _VisitDashboardWidgetState();
}

class _VisitDashboardWidgetState extends State<VisitDashboardWidget> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.sizeOf(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        StaticLocalizedText(
          'Visit دورے',
          fontSize: 16.sp,
          fontWeight: FontWeight.w500,
        ),
        SizedBox(
          height: 14.sp,
        ),
        InkWell(
          onTap: () {
            Navigator.of(context).push(
              CupertinoPageRoute(builder: (context) {
                return const VisitsListView();
              }),
            );
          },
          child: Container(
            width: size.width,
            height: 55.sp,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
                color: ColorConstants.whiteColor,
                borderRadius: BorderRadius.circular(9.r),
                border: Border.all(color: ColorConstants.borderColor),
                boxShadow: [
                  BoxShadow(
                      color: ColorConstants.blackColor.withOpacity(0.25),
                      offset: Offset(0, 4),
                      blurRadius: 4,
                      spreadRadius: 0)
                ]),
            child: Container(
              color: ColorConstants.appPrimaryColor.withOpacity(0.04),
              child: Center(
                child: StaticLocalizedText(
                  'VISIT',
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w500,
                  fontColor: ColorConstants.appPrimaryColor,
                ),
              ),
            ),
          ),
        )
      ],
    );
  }
}
