import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../Utils/Constants/ColorConstants.dart';
import '../TextStyle/TextStyle.dart';

class StaticLocalizedText extends StatelessWidget {
  final String text;
  final Color? fontColor;
  final TextStyle? style;
  final TextDirection? textDirection;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final Locale? locale;
  final bool? softWrap;
  final bool isUpperCase;
  final bool isLowerCase;
  final FontWeight? fontWeight;
  final String? fontFamily;
  final FontStyle? fontStyle;
  final StrutStyle? strutStyle;
  final double? fontSize, letterSpacing;
  final double? textHeight;
  int? subStringStart, subStringEnd;
  final TextDecoration? decoration;

  StaticLocalizedText(this.text,
      {this.strutStyle,
      this.locale,
      this.decoration,
      this.fontColor,
      this.fontWeight,
      this.fontStyle,
      this.letterSpacing,
      this.isUpperCase = false,
      this.isLowerCase = false,
      this.overflow,
      this.fontSize,
      this.textAlign,
      this.subStringStart,
      this.subStringEnd,
      this.textDirection,
      this.style,
      this.maxLines,
      this.softWrap,
      this.textHeight,
      this.fontFamily});

  @override
  Widget build(BuildContext context) {
    if (text != "") {
      return Text(text.toString(),
          style: style ??
              GoogleFonts.rubik(
                textStyle: TextStyle(
                    decoration: decoration ?? TextDecoration.none,
                    height: textHeight ?? 1,
                    fontSize: fontSize ?? 16.sp,
                    fontWeight: fontWeight ?? FontWeight.normal,
                    letterSpacing: letterSpacing ?? -0.3,
                    color: fontColor ?? ColorConstants.blackColor,
                    // fontFamily: fontFamily ?? englishRegular,
                    fontStyle: fontStyle),
              ),
          textDirection: textDirection,
          textAlign: textAlign,
          maxLines: maxLines,
          overflow: overflow,
          locale: locale,
          softWrap: softWrap,
          strutStyle: strutStyle);
    } else {
      return SizedBox();
    }
  }
}
