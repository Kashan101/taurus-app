import 'package:flutter/material.dart';

class ColorConstants {
  static const Color appDarkPrimaryColor = Color(0xff000080);
  static const Color appPrimaryColor = Color(0xff000080);
  static Color textFieldBorderColor = const Color(0xff000080).withOpacity(0.16);
  static const Color appLightPrimaryColor = Color(0xff505091);
  static const Color appMoreLightPrimaryColor = Color(0xff505091);
  static const Color overlayColor = Color(0xffb3b3d9);
  static const Color overlayLightColor = Color(0xffd4d5eb);

  static const Color whiteColor = Color(0xffFFFFFF);
  static const Color lightGray = Color(0xff677294);
  static const Color darkText = Color(0xff222222);
  static const Color lightBlue = Color(0xff8585C2);
  static const Color DarkGray = Color(0xff6e6e6e);
  static const Color skyBlue = Color(0xff61CEFF);
  static const Color offWhite = Color(0xffDADADA);
  static const Color lightPurple = Color(0xffD1D1E8);
  static const Color lightTextColor = Color(0xff9e9e9e);

  static const Color transparent = Colors.transparent;
  static const Color blackColor = Colors.black;
  static const Color appRedColor = Color(0xffF5001E);
  static const Color appGreenColor = Colors.green;
  static Color? redLight = Colors.red[400];
  static const Color scaffoldColor = Color(0xff1F1F1F);
  static const Color borderColor = Color(0xffEAEAEA);

  static const Color neonGreen = Color(0xff6fff17);
  static const Color chatGrey = Color(0xffD9D9D9);

  // Gradient Colors
  static List<Color> jobCardRedGradient = [Color(0xffF95865), appRedColor];
  static List<Color> jobCardPurpleGradient = [
    Color(0xff3611B9),
    appPrimaryColor,
  ];
  static List<Color> ratingStarGradient = [appPrimaryColor, const Color(0xff3611B9)];
}
