import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomBottomSheet {
  customBottomSheet(BuildContext context, Widget child,
      {AnimationController? animationController,
      bool isDismissible = true,
      bool enableDrag = true,
      Color? backgroundColor}) {
    showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        isDismissible: isDismissible,
        enableDrag: enableDrag,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32.sp)),
        backgroundColor: backgroundColor,
        constraints: BoxConstraints(),
        transitionAnimationController: animationController,
        builder: (builder) {
          return child;
        });
  }
}
