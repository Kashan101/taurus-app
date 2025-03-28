import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taurus/Utils/Constants/ColorConstants.dart';

String englishBold = 'engBold';
String englishRegular = 'engRegular';
String englishLight = 'engLight';
String englishMedium = 'engMedium';
String englishThin = 'engThin';
String arabicBold = 'arabicBold';
String arabicExtraBold = 'arabicExtraBold';
String arabicLight = 'arabicLight';
String arabicRegular = 'arabicRegular';

class AppTextStyle {
  TextStyle boldText() {
    return TextStyle(
      fontSize: 18.sp,
      fontFamily: englishBold,
      fontWeight: FontWeight.w500,
      color: ColorConstants.lightGray,
    );
  }

  TextStyle regularText() {
    return TextStyle(
      fontSize: 18.sp,
      fontFamily: arabicRegular,
      fontWeight: FontWeight.w500,
      color: ColorConstants.lightGray,
    );
  }

  TextStyle mediumText() {
    return TextStyle(
      fontSize: 12.sp,
      fontFamily: arabicRegular,
      fontWeight: FontWeight.w500,
      color: ColorConstants.lightGray,
    );
  }
}
