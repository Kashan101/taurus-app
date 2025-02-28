import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../Utils/Constants/ColorConstants.dart';
import '../TextStyle/TextStyle.dart';

class CustomOutlineTextFormField extends StatelessWidget {
  TextEditingController? controller;
  FocusNode? focusNode;
  TextInputType? keyboardType;
  TextStyle? style, hintStyle;
  int? maxLines, minLines;
  bool? readOnly, obscureText, enableSuggestions, autocorrect, showCursor;
  String? obscuringCharacter, hintText, labelText;
  String? Function(String?)? validator;
  String? initialValue;
  void Function(String)? onChanged;
  double? borderRadius, borderWidth, fontSize, innerPadding;
  Color? borderSideColor;
  Color? selectedBorderSideColor;
  Widget? suffixIcon;
  Widget? prefixIcon;
  List<TextInputFormatter>? inputFormatters;
  Function()? onTap;
  final TextInputAction? textInputAction;
  final bool filled;
  final Color? fillColor;

  CustomOutlineTextFormField(
      {super.key,
      this.controller,
      this.focusNode,
      this.labelText,
      this.inputFormatters,
      this.keyboardType,
      this.style,
      this.obscureText = false,
      this.enableSuggestions = false,
      this.autocorrect = false,
      this.obscuringCharacter,
      this.onChanged,
      this.readOnly = false,
      this.showCursor = true,
      this.validator,
      this.initialValue,
      this.borderRadius,
      this.innerPadding,
      this.fontSize,
      this.borderWidth,
      this.borderSideColor,
      this.selectedBorderSideColor,
      this.prefixIcon,
      this.suffixIcon,
      this.hintStyle,
      this.maxLines,
      this.minLines,
      this.hintText,
      this.onTap,
      this.textInputAction,
      this.filled = false,
      this.fillColor});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onTapOutside: (event) {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      onTap: onTap,
      controller: controller,
      maxLines: maxLines ?? 1,
      initialValue: initialValue,
      minLines: minLines ?? 1,
      focusNode: focusNode,
      keyboardType: keyboardType ?? TextInputType.text,
      textInputAction: textInputAction,
      cursorColor: ColorConstants.lightGray,
      inputFormatters: inputFormatters,

      style: style ??
          GoogleFonts.rubik(
            textStyle: TextStyle(
                fontWeight: FontWeight.w400, fontSize: fontSize ?? 15.sp, color: ColorConstants.lightGray),
          ),
      obscureText: obscureText!,
      enableSuggestions: enableSuggestions!,
      autocorrect: autocorrect!,
      // obscuringCharacter: obscuringCharacter,
      onChanged: onChanged,
      validator: validator,
      readOnly: readOnly!,
      showCursor: readOnly! ? false : showCursor!,
      decoration: InputDecoration(
        isDense: true,
        hintText: hintText,
        labelText: labelText,
        labelStyle: style ??
            GoogleFonts.rubik(
              textStyle: TextStyle(
                  fontWeight: FontWeight.w400, fontSize: fontSize ?? 15.sp, color: ColorConstants.lightGray),
            ),
        filled: filled,
        fillColor: fillColor,
        hintStyle: style ??
            GoogleFonts.rubik(
              textStyle: TextStyle(
                  fontWeight: FontWeight.w400, fontSize: fontSize ?? 15.sp, color: ColorConstants.lightGray),
            ),
        contentPadding: EdgeInsets.all(innerPadding ?? 12.sp),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 12.r),
          borderSide: BorderSide(color: borderSideColor ?? ColorConstants.textFieldBorderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 12.r),
          borderSide: BorderSide(color: selectedBorderSideColor ?? ColorConstants.appPrimaryColor),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 12.r),
          borderSide: BorderSide(color: borderSideColor ?? ColorConstants.textFieldBorderColor),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 12.r),
          borderSide: const BorderSide(color: ColorConstants.appRedColor),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 12.r),
          borderSide: BorderSide(color: borderSideColor ?? ColorConstants.appRedColor),
        ),
        suffixIcon: suffixIcon,
        prefixIcon: prefixIcon,
      ),
    );
  }
}
