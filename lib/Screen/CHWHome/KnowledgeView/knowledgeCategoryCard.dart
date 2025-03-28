import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taurus/Components/AppNetworkImage/AppNetworkImage.dart';
import 'package:taurus/Components/Text/StaticLocalizeText.dart';
import 'package:taurus/Utils/Constants/ColorConstants.dart';
import 'package:websafe_svg/websafe_svg.dart';

class KnowledgeCategoryCard extends StatefulWidget {
  final String? categoryName;
  final Color? backgroundColor;
  final String? centerImage;
  final double? width;
  final double? height;

  const KnowledgeCategoryCard(
      {super.key, this.categoryName, this.backgroundColor, this.centerImage, this.width, this.height});

  @override
  State<KnowledgeCategoryCard> createState() => _KnowledgeCategoryCardState();
}

class _KnowledgeCategoryCardState extends State<KnowledgeCategoryCard> {
  @override
  Widget build(BuildContext context) {
    return UnconstrainedBox(
      child: Column(
        children: [
          Container(
            width: widget.width ?? 104.w,
            height: widget.height ?? 95.sp,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(9.r),
              border: Border.all(color: Colors.white),
              boxShadow: [
                BoxShadow(
                    color: ColorConstants.blackColor.withOpacity(0.25),
                    offset: Offset(0, 4),
                    blurRadius: 4,
                    spreadRadius: 0)
              ],
              color: widget.backgroundColor?.withOpacity(0.68),
            ),
            child: Stack(
              children: [
                widget.centerImage != null
                    ? Center(
                        child: SizedBox(
                          width: 42.w,
                          // height: 43.sp,
                          child: appNetworkImage(
                              widget.centerImage, double.infinity, double.infinity, BoxFit.contain,
                              svgBackgroundColor: Colors.transparent,
                              shimmerBackgroundColor: widget.backgroundColor?.withOpacity(0.68)),
                        ),
                      )
                    : SizedBox(),
                Positioned(
                    top: -11.sp,
                    left: -10.w,
                    child: CircleAvatar(
                      radius: 20.75.r,
                      backgroundColor: ColorConstants.whiteColor.withOpacity(0.08),
                    )),
                Positioned(
                    top: 25.sp,
                    right: -7.w,
                    child: CircleAvatar(
                      radius: 22.65.r,
                      backgroundColor: ColorConstants.whiteColor.withOpacity(0.08),
                    )),
                Positioned(
                    bottom: -17.89.sp,
                    right: -1.89.w,
                    child: CircleAvatar(
                      radius: 27.045.r,
                      backgroundColor: ColorConstants.whiteColor.withOpacity(0.08),
                    )),
              ],
            ),
          ),
          SizedBox(
            height: 11.26.sp,
          ),
          StaticLocalizedText(
            widget.categoryName ?? '',
            fontSize: 10.sp,
            fontWeight: FontWeight.w500,
          )
        ],
      ),
    );
  }
}
