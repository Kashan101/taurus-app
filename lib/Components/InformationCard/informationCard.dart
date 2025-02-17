import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../Utils/Constants/ColorConstants.dart';
import '../Text/StaticLocalizeText.dart';

class InformationCard extends StatelessWidget {
  final String? text;
  final double? width;

  // final double? height;
  final Widget? child;

  const InformationCard({super.key, this.text, this.width, this.child});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6.sp),
      child: Container(
        width: width ?? 158.w,
        height: child == null ? 39.sp : null,
        decoration: BoxDecoration(
            color: ColorConstants.whiteColor,
            borderRadius: BorderRadius.circular(7.r),
            border: Border.all(color: ColorConstants.borderColor),
            boxShadow: [
              BoxShadow(
                color: ColorConstants.blackColor.withOpacity(0.25),
                blurRadius: 4,
                offset: Offset(0, 4),
              )
            ]),
        child: child ??
            Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: EdgeInsets.only(left: 20.w),
                  child: StaticLocalizedText(
                    text ?? 'N/A',
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    fontColor: ColorConstants.lightGray,
                  ),
                )),
      ),
    );
  }
}
