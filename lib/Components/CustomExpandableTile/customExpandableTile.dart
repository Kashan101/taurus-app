import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../Utils/Constants/ColorConstants.dart';
import '../Text/StaticLocalizeText.dart';

class CustomExpandableTile extends StatefulWidget {
  final String? title;
  final Widget? secondChild;
  final bool initialExpand;
  final bool isSaved;

  const CustomExpandableTile(
      {super.key, this.title, this.secondChild, this.initialExpand = false, this.isSaved = false});

  @override
  State<CustomExpandableTile> createState() => _CustomExpandableTileState();
}

class _CustomExpandableTileState extends State<CustomExpandableTile> {
  bool isExpanded = false;

  setIsExpanded() {
    setState(() {
      isExpanded = !isExpanded;
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    if (widget.initialExpand) {
      setIsExpanded();
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.sizeOf(context);
    return AnimatedCrossFade(
        firstChild: _buildFirstChild(widget.title!),
        secondChild: Column(
          children: [
            _buildFirstChild(widget.title!),
            InkWell(
              child: Container(
                width: size.width,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: ColorConstants.appPrimaryColor,
                  ),
                  borderRadius: BorderRadius.vertical(bottom: Radius.circular(6.r)),
                ),
                child: widget.secondChild,
              ),
            )
          ],
        ),
        crossFadeState: isExpanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
        duration: Duration(milliseconds: 300));
  }

  _buildFirstChild(String title) {
    return InkWell(
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      splashFactory: NoSplash.splashFactory,
      onTap: () {
        setIsExpanded();
      },
      child: Container(
        height: 43.sp,
        decoration: BoxDecoration(
          color: isExpanded ? ColorConstants.appPrimaryColor : Colors.transparent,
          border: Border.all(
            color: isExpanded ? ColorConstants.appPrimaryColor : ColorConstants.textFieldBorderColor,
          ),
          borderRadius: BorderRadius.vertical(top: Radius.circular(6.r)),
        ),
        padding: EdgeInsets.symmetric(horizontal: 21.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                StaticLocalizedText(
                  title,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  fontColor: isExpanded ? ColorConstants.whiteColor : ColorConstants.appPrimaryColor,
                ),
                SizedBox(
                  width: 3.w,
                ),
                widget.isSaved
                    ? Icon(
                        CupertinoIcons.check_mark_circled,
                        size: 12.sp,
                        color: isExpanded ? Colors.white : ColorConstants.appPrimaryColor,
                      )
                    : SizedBox()
              ],
            ),
            Icon(
              isExpanded ? Icons.remove : Icons.add,
              color: isExpanded ? ColorConstants.whiteColor : ColorConstants.appPrimaryColor,
              size: 12.sp,
            )
          ],
        ),
      ),
    );
  }
}
