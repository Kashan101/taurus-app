import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:taurus/Components/Text/StaticLocalizeText.dart';
import 'package:taurus/Utils/Constants/ColorConstants.dart';

class SearchDropDown extends StatelessWidget {
  final List<String?> items;
  final String? labelText;
  final String? hintText;
  final String? helperText;
  final Function(dynamic value)? onChange;
  final String? Function(String?)? validator;
  final String? selectedItem;
  final Widget? dropDownButton;
  final TextStyle? hintStyle, labelStyle;
  final Color? labelColor;
  final Color? enableBorderColor;
  final Widget? suffix;
  final bool enabled;

  SearchDropDown({
    this.validator,
    this.labelText,
    this.hintText,
    this.labelStyle,
    required this.items,
    this.hintStyle,
    this.dropDownButton,
    this.onChange,
    this.selectedItem,
    this.labelColor,
    this.enableBorderColor,
    this.suffix,
    this.enabled = true,
    this.helperText,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: DropdownSearch<String?>(
        enabled: enabled,

        dropdownBuilder: (context, value) {
          return StaticLocalizedText(
            value ?? '',
            style: value != null
                ? GoogleFonts.rubik(
                    textStyle: TextStyle(
                        fontWeight: FontWeight.w400, fontSize: 15.sp, color: ColorConstants.lightGray),
                  )
                : hintStyle ??
                    GoogleFonts.rubik(
                      textStyle: TextStyle(
                          fontWeight: FontWeight.w400, fontSize: 15.sp, color: ColorConstants.lightGray),
                    ),
          );
        },
        decoratorProps: DropDownDecoratorProps(
            decoration: InputDecoration(
                floatingLabelBehavior: FloatingLabelBehavior.always,
                hoverColor: ColorConstants.transparent,
                suffixIconColor: ColorConstants.appPrimaryColor,
                labelStyle: labelStyle ??
                    TextStyle(
                      color: labelColor,
                      fontWeight: FontWeight.w400,
                    ),
                hintStyle: hintStyle ??
                    GoogleFonts.rubik(
                      textStyle: TextStyle(
                          fontWeight: FontWeight.w400, fontSize: 15.sp, color: ColorConstants.lightGray),
                    ),
                contentPadding: EdgeInsets.all(12.sp),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(color: ColorConstants.textFieldBorderColor),
                ),
                disabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(color: ColorConstants.textFieldBorderColor.withOpacity(0.1)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(color: ColorConstants.textFieldBorderColor),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(color: ColorConstants.textFieldBorderColor),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(color: ColorConstants.appRedColor),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(color: Colors.white),
                ),
                // errorStyle: TextStyle(color: ColorConstants.appRedColor, height: 1.1, fontSize: 13.sp),
                hintText: hintText,
                labelText: labelText,
                helperText: helperText,
                helperStyle: GoogleFonts.rubik(
                  textStyle: TextStyle(fontWeight: FontWeight.w400, fontSize: 9.sp),
                ),
                suffix: suffix)),
        validator: validator,
        // showAsSuffixIcons: true,
        // dropDownButton: dropDownButton ?? SizedBox(),
        // popupBackgroundColor: ColorConstants.white,
        items: (filter, _) => items,
        onChanged: onChange,
        compareFn: (i, s) => i == s,
        selectedItem: selectedItem,
        popupProps: PopupProps.dialog(
          dialogProps: const DialogProps(
              backgroundColor: ColorConstants.whiteColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(8)),
              )),
          showSelectedItems: true,
          showSearchBox: true,
          searchFieldProps: TextFieldProps(
              cursorColor: ColorConstants.blackColor,
              style: GoogleFonts.rubik(
                textStyle:
                    TextStyle(fontWeight: FontWeight.w400, fontSize: 15.sp, color: ColorConstants.lightGray),
              ),
              decoration: InputDecoration(
                  contentPadding: EdgeInsets.all(10),
                  hintText: 'Search',
                  helperStyle: TextStyle(color: ColorConstants.appRedColor, fontSize: 14.sp))),
        ),
      ),
    );
  }
}
