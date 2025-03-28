import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taurus/Components/CustomAppBarWidget/CustomAppBarWidget.dart';
import 'package:taurus/Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import 'package:taurus/Utils/HelperFunction/HelperFunction.dart';

import '../../../Components/Buttons/customBackButton.dart';
import '../../../Components/Text/StaticLocalizeText.dart';
import '../../../Model/VisitsModel/visitsResponseModel.dart';
import '../../../Utils/Constants/AssetsConstants.dart';
import '../../../Utils/Constants/ColorConstants.dart';

class VisitDetailView extends StatefulWidget {
  final VisitsData? visitData;

  const VisitDetailView({super.key, this.visitData});

  @override
  State<VisitDetailView> createState() => _VisitDetailViewState();
}

class _VisitDetailViewState extends State<VisitDetailView> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.sizeOf(context);
    return CustomBackgroundLayer(
        child: Scaffold(
      backgroundColor: Colors.transparent,
      appBar: CustomAppBarWidget(
        title: 'Visit Detail',
        showBackButton: true,
      ),
      body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 21.w, vertical: 20.sp),
          child: ListView(
            children: [
              Column(
                children: [
                  Row(
                    children: [
                      StaticLocalizedText(
                        "House Hold",
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        fontColor: ColorConstants.blackColor,
                        letterSpacing: -0.3,
                      ),
                      SizedBox(
                        width: 7.w,
                      ),
                      StaticLocalizedText(
                        widget.visitData?.houseNo ?? '',
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        fontColor: ColorConstants.lightGray,
                        letterSpacing: -0.3,
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 20.sp,
                  ),
                  Row(
                    children: [
                      StaticLocalizedText(
                        "Name & Relation",
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        fontColor: ColorConstants.blackColor,
                        letterSpacing: -0.3,
                      ),
                      SizedBox(
                        width: 7.w,
                      ),
                      StaticLocalizedText(
                        '${widget.visitData?.patient?.fullName}${widget.visitData?.patient?.relation != null ? ", ${widget.visitData?.patient?.relation}" : ""}',
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        fontColor: ColorConstants.lightGray,
                        letterSpacing: -0.3,
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(
                height: 35.sp,
              ),
              Row(
                children: [
                  StaticLocalizedText(
                    "Visit Date",
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    fontColor: ColorConstants.blackColor,
                    letterSpacing: -0.3,
                  ),
                  SizedBox(
                    width: 7.w,
                  ),
                  StaticLocalizedText(
                    HelperFunction().formatDate(widget.visitData!.date!, shortDate: true),
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    fontColor: ColorConstants.appRedColor,
                    letterSpacing: -0.3,
                  ),
                ],
              ),
              SizedBox(
                height: 35.sp,
              ),
              StaticLocalizedText(
                widget.visitData?.detail ?? '',
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                fontColor: ColorConstants.lightGray,
                // letterSpacing: -0.3,
              ),
            ],
          )),
    ));
  }
}
