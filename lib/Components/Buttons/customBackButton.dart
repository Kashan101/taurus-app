import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taurus/Utils/Constants/AssetsConstants.dart';
import 'package:taurus/Utils/Constants/ColorConstants.dart';
import 'package:websafe_svg/websafe_svg.dart';

class CustomBackButton extends StatelessWidget {
  final Function()? onTap;
  final Color? backgroundColor;

  const CustomBackButton({super.key, this.onTap, this.backgroundColor});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: UnconstrainedBox(
        child: Container(
          width: 30.sp,
          height: 30.sp,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12.r), color: backgroundColor ?? ColorConstants.whiteColor),

          // color: ColorConstants.baseColor,
          child: Center(
              child: SizedBox(
                  width: 7.w, height: 14.7.sp, child: WebsafeSvg.asset(AssetConstants.arrowBackIcon))),
        ),
      ),
    );
  }
}
