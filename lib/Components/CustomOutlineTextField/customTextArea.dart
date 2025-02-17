import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../Utils/Constants/ColorConstants.dart';
import '../TextStyle/TextStyle.dart';

class CustomTextArea extends StatelessWidget {
  final String? hintText;
  final bool isButtonEnable;
  final TextInputType? inputType;
  final TextEditingController? controller;
  final FocusNode? node;
  final Function? onFieldSubmit, onChange;
  final TextInputAction? inputAction;
  final bool readOnly;
  final Widget? suffixWidget, prefixWidget;
  final Function()? onTap;
  final VoidCallback? onPressedLeadingIcon;
  final String? labelText;
  final double padding;
  final double? borderRadius;
  final int maxLines;
  final double? height;
  final double? width;
  final String? initialValue;
  final Color? cursorColor, textAreaColor;
  final FocusNode? focusNode;
  final TextInputType? keyboardType;
  final TextStyle? style, hintStyle;
  final int? minLines;
  final bool? obscureText, enableSuggestions, autocorrect, showCursor;
  final String? obscuringCharacter;
  final void Function(String)? onChanged;
  final String? Function(String?)? validator;
  final double? borderWidth, fontSize, innerPadding;
  final Color? borderSideColor;
  final Color? selectedBorderSideColor;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final List<TextInputFormatter>? inputFormatters;

  CustomTextArea(
      {this.validator,
      this.initialValue,
      this.cursorColor,
      this.textAreaColor,
      this.height,
      this.borderRadius,
      this.width,
      this.inputAction,
      this.isButtonEnable = false,
      this.onFieldSubmit,
      this.prefixWidget,
      this.hintText,
      this.inputType,
      this.controller,
      this.node,
      this.onChange,
      this.onTap,
      this.suffixWidget,
      this.readOnly = false,
      this.onPressedLeadingIcon,
      this.labelText,
      this.maxLines = 10,
      this.padding = 0.0,
      this.focusNode,
      this.keyboardType,
      this.style,
      this.hintStyle,
      this.minLines,
      this.obscureText,
      this.enableSuggestions,
      this.autocorrect,
      this.showCursor,
      this.obscuringCharacter,
      this.onChanged,
      this.borderWidth,
      this.fontSize,
      this.innerPadding,
      this.borderSideColor,
      this.selectedBorderSideColor,
      this.suffixIcon,
      this.prefixIcon,
      this.inputFormatters});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return SizedBox(
      width: width ?? size.width,
      height: height ?? 157.sp,
      // decoration:
      //     BoxDecoration(color: ColorConstants.redLight, borderRadius: const BorderRadius.all(Radius.circular(10))),
      child: TextFormField(
        initialValue: initialValue,
        controller: controller,
        style: style ??
            GoogleFonts.rubik(
              textStyle: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontFamily: englishMedium,
                  fontSize: fontSize ?? 15.sp,
                  color: ColorConstants.lightGray),
            ),
        decoration: InputDecoration(
          isDense: false,
          hintText: hintText,
          fillColor: Colors.white,
          hintStyle: hintStyle ??
              GoogleFonts.rubik(
                textStyle: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontFamily: englishMedium,
                    fontSize: fontSize ?? 12.sp,
                    color: ColorConstants.lightGray,
                    letterSpacing: -0.3),
              ),
          contentPadding: EdgeInsets.all(innerPadding ?? 12),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 12.sp),
            borderSide: BorderSide(color: borderSideColor ?? ColorConstants.textFieldBorderColor),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 8.0),
            borderSide: BorderSide(color: selectedBorderSideColor ?? ColorConstants.appPrimaryColor),
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 8.0),
            borderSide: BorderSide(color: borderSideColor ?? ColorConstants.textFieldBorderColor),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 8.0),
            borderSide: BorderSide(color: ColorConstants.appRedColor),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 8.0),
            borderSide: BorderSide(color: borderSideColor ?? ColorConstants.appRedColor),
          ),
          suffixIcon: suffixIcon,
          prefixIcon: prefixIcon,
        ),
        validator: validator,
        keyboardType: TextInputType.multiline,
        maxLines: maxLines,
      ),
    );
  }
}
