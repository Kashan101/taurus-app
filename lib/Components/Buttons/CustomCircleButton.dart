import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taurus/Utils/Constants/ColorConstants.dart';

class CustomCircleIconButton extends StatelessWidget {
  double? height, width, setIconSize;
  Color? boxColor, iconColor, boxShadowColor;
  Widget? iconImage;
  Gradient? boxGradientColors;
  EdgeInsetsGeometry? padding, margin;
  IconData? icon;
  void Function()? onTap;

  CustomCircleIconButton(
      {this.width,
      this.height,
      this.boxColor,
      this.iconColor,
      this.iconImage,
      this.padding,
      this.margin,
      this.boxGradientColors,
      this.setIconSize,
      this.onTap,
      this.icon,
      this.boxShadowColor});

  @override
  Widget build(BuildContext context) {
    double iconSize = 20.sp;
    double boxHeight = 30.sp;
    double boxWidth = 30.sp;
    return InkWell(
      onTap: onTap ?? () {},
      splashColor: ColorConstants.transparent,
      hoverColor: ColorConstants.transparent,
      highlightColor: ColorConstants.transparent,
      child: Container(
        height: height ?? boxHeight,
        width: width ?? boxWidth,
        padding: padding ?? EdgeInsets.zero,
        margin: margin ?? EdgeInsets.zero,
        decoration: BoxDecoration(
          color: boxColor ?? ColorConstants.whiteColor,
          gradient: boxGradientColors,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: boxShadowColor ?? ColorConstants.transparent,
              spreadRadius: 3,
              blurRadius: 8,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Center(
          child: iconImage ??
              Icon(
                icon,
                size: setIconSize ?? iconSize,
                weight: 1,
                color: iconColor ?? ColorConstants.appPrimaryColor,
              ),
        ),
      ),
    );
  }
}
