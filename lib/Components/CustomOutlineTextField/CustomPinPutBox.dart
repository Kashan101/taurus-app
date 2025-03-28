import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taurus/Components/TextStyle/TextStyle.dart';
import 'package:taurus/Utils/Constants/ColorConstants.dart';
import 'package:pinput/pinput.dart';

class CustomPinPutBox extends StatefulWidget {
  void Function(String)? onCompleted, onChange;
  String? Function(String?)? validator;
  final TextEditingController? controller;
  final FocusNode? node;
  bool? autofocus;

  CustomPinPutBox(
      {this.onCompleted, this.controller, this.node, this.autofocus = false, this.onChange, this.validator});

  @override
  _CustomPinPutBoxState createState() => _CustomPinPutBoxState();
}

class _CustomPinPutBoxState extends State<CustomPinPutBox> {
  @override
  void dispose() {
    widget.node?.dispose();
    super.dispose();
  }

  bool showError = false;

  @override
  Widget build(BuildContext context) {
    const length = 4;
    Color borderColor = ColorConstants.lightGray.withOpacity(0.6),
        errorColor = ColorConstants.appRedColor,
        fillColor = Colors.transparent;
    final defaultPinTheme = PinTheme(
      width: 48.sp,
      height: 48.sp,
      margin: EdgeInsets.symmetric(horizontal: 5.sp),
      textStyle: AppTextStyle().mediumText().copyWith(fontSize: 24.sp, color: ColorConstants.appPrimaryColor),
      decoration: BoxDecoration(
        color: fillColor,
        borderRadius: BorderRadius.circular(8.sp),
        border: Border.all(color: borderColor),
      ),
    );

    return Pinput(
      length: length,
      autofocus: widget.autofocus!,
      controller: widget.controller,
      focusNode: widget.node,
      defaultPinTheme: defaultPinTheme,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
      ],
      hapticFeedbackType: HapticFeedbackType.lightImpact,
      cursor: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 10.sp,
            backgroundColor: ColorConstants.appPrimaryColor.withOpacity(0.3),
          )
        ],
      ),
      onCompleted: widget.onCompleted,
      onChanged: widget.onChange,
      validator: widget.validator,
      focusedPinTheme: defaultPinTheme.copyWith(
        width: 56.sp,
        height: 56.sp,
        decoration: defaultPinTheme.decoration!.copyWith(
          border: Border.all(color: ColorConstants.appPrimaryColor),
        ),
      ),
      errorPinTheme: defaultPinTheme.copyWith(
        decoration: BoxDecoration(
          color: errorColor,
          borderRadius: BorderRadius.circular(8.sp),
        ),
      ),
    );
  }
}
