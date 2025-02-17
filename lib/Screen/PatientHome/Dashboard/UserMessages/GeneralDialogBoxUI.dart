import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../Components/Text/StaticLocalizeText.dart';
import '../../../../Utils/Constants/ColorConstants.dart';

class GeneralDialogBoxUI extends StatefulWidget {
  final String? description;

  const GeneralDialogBoxUI({super.key, this.description});

  @override
  State<GeneralDialogBoxUI> createState() => _GeneralDialogBoxUIState();
}

class _GeneralDialogBoxUIState extends State<GeneralDialogBoxUI> {
  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Container(
        padding: EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Icon(
                  Symbols.e911_emergency_rounded,
                  color: ColorConstants.appPrimaryColor,
                  size: 12.sp,
                  weight: 700,
                  // fill: 1,
                ),
                SizedBox(
                  width: 5.w,
                ),
                StaticLocalizedText(
                  'General',
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  fontColor: ColorConstants.appPrimaryColor,
                ),
              ],
            ),
            SizedBox(
              height: 10.sp,
            ),
            StaticLocalizedText(
              widget.description ?? '',
              textAlign: TextAlign.start,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w400,
                color: ColorConstants.lightGray,
              ),
            ),
          ],
        ),
      ),
    );
    ;
  }
}
