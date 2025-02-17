import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../Components/Text/StaticLocalizeText.dart';
import '../../../Utils/Constants/AssetsConstants.dart';
import '../../../Utils/Constants/ColorConstants.dart';

class AppointmentSuccessfulDialog extends StatefulWidget {
  const AppointmentSuccessfulDialog({super.key});

  @override
  State<AppointmentSuccessfulDialog> createState() => _AppointmentSuccessfulDialogState();
}

class _AppointmentSuccessfulDialogState extends State<AppointmentSuccessfulDialog> {
  @override
  Widget build(BuildContext context) {
    return UnconstrainedBox(
      child: Container(
          width: 335.w,
          height: 338.sp,
          decoration:
              BoxDecoration(color: ColorConstants.whiteColor, borderRadius: BorderRadius.circular(16.r)),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 36.w, vertical: 26.sp),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.start,
              children: <Widget>[
                CircleAvatar(
                  radius: 78.r,
                  backgroundImage: AssetImage(AssetConstants().thumbupCv),
                  backgroundColor: ColorConstants.whiteColor,
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: StaticLocalizedText(
                    "Thank You !",
                    fontSize: 38.sp,
                    fontWeight: FontWeight.w500,
                    fontColor: ColorConstants.lightGray,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Center(
                    child: StaticLocalizedText(
                      textAlign: TextAlign.center,
                      letterSpacing: -0.3,
                      "You booked an Appointment Successfully",
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w400,
                      fontColor: ColorConstants.lightTextColor,
                    ),
                  ),
                ),
              ],
            ),
          )),
    );
  }
}
