import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/Text/StaticLocalizeText.dart';
import 'package:taurus/Provider/HouseholdProvider/houselholdProvider.dart';
import 'package:taurus/Utils/Constants/ColorConstants.dart';

import '../../Service/Api/ApiCallResponse.dart';

class SearchDropDownWithApi extends StatefulWidget {
  final String? labelText;
  final String? hintText;
  final Function(dynamic value)? onChange;
  final String? Function(dynamic)? validator;
  final String? selectedItem;
  final Widget? dropDownButton;
  final TextStyle? hintStyle, labelStyle;
  final Color? labelColor;
  final Color? enableBorderColor;
  final Widget? suffix;
  final dynamic items;
  final Future<ApiCallResponse<dynamic>>? future;

  SearchDropDownWithApi({
    this.validator,
    this.labelText,
    this.hintText,
    this.labelStyle,
    this.hintStyle,
    this.dropDownButton,
    this.onChange,
    this.selectedItem,
    this.labelColor,
    this.enableBorderColor,
    this.suffix,
    required this.future,
    required this.items,
  });

  @override
  State<SearchDropDownWithApi> createState() => _SearchDropDownWithApiState();
}

class _SearchDropDownWithApiState extends State<SearchDropDownWithApi> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: FutureBuilder<ApiCallResponse<dynamic>>(
          future: widget.future,
          builder: (context, AsyncSnapshot<ApiCallResponse<dynamic>> snapshot) {
            if (!snapshot.hasData) {
              return SizedBox(height: 54.sp, child: CupertinoActivityIndicator());
            } else if (snapshot.hasData) {
              return DropdownSearch<dynamic>(
                validator: widget.validator,
                onChanged: widget.onChange,
                items: widget.items.call(),
                // itemAsString: itemAsString,
                compareFn: (i, s) => i == s,
                selectedItem: widget.selectedItem,
                dropdownBuilder: (context, value) {
                  return StaticLocalizedText(
                    value ?? widget.hintText!,
                    style: value != null
                        ? TextStyle(color: ColorConstants.lightGray, fontSize: 15.sp)
                        : widget.hintStyle ??
                            TextStyle(
                                color: ColorConstants.lightGray,
                                height: 1.5,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w300),
                  );
                },
                decoratorProps: DropDownDecoratorProps(
                    decoration: InputDecoration(
                        floatingLabelBehavior: FloatingLabelBehavior.always,
                        hoverColor: ColorConstants.transparent,
                        suffixIconColor: ColorConstants.appPrimaryColor,
                        labelStyle: widget.labelStyle ??
                            TextStyle(
                              color: widget.labelColor,
                              fontWeight: FontWeight.w400,
                            ),
                        hintStyle:
                            widget.hintStyle ?? TextStyle(color: ColorConstants.lightGray, height: 1.5),
                        contentPadding: EdgeInsets.all(12),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.0),
                          borderSide: BorderSide(color: ColorConstants.lightGray),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.0),
                          borderSide: BorderSide(color: ColorConstants.lightGray),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.0),
                          borderSide: BorderSide(color: ColorConstants.lightGray),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: ColorConstants.appRedColor),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.white),
                        ),
                        errorStyle:
                            TextStyle(color: ColorConstants.appRedColor, height: 1.1, fontSize: 13.sp),
                        hintText: widget.hintText,
                        labelText: widget.labelText,
                        suffix: widget.suffix)),
                popupProps: PopupProps.dialog(
                    dialogProps: DialogProps(
                        shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(8)),
                    )),
                    showSelectedItems: true,
                    showSearchBox: true,
                    searchFieldProps: TextFieldProps(
                        cursorColor: ColorConstants.blackColor,
                        style: TextStyle(color: ColorConstants.blackColor, fontSize: 14.sp),
                        decoration: InputDecoration(
                            contentPadding: EdgeInsets.all(10),
                            hintText: 'Search',
                            helperStyle: TextStyle(color: ColorConstants.appRedColor, fontSize: 14.sp)))),
              );
            } else if (snapshot.hasError) {
              return SizedBox();
            } else {
              return SizedBox();
            }
          }),
    );
  }
}
