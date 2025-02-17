import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:sep3/Components/CustomAudioWidget/customAudioWidget.dart';
import 'package:sep3/Components/CustomOutlineTextField/customTextArea.dart';
import 'package:sep3/Components/Text/StaticLocalizeText.dart';
import 'package:sep3/Provider/DoctorProvider/DoctorProvider.dart';
import 'package:sep3/Utils/Constants/ColorConstants.dart';

import '../../../Components/CustomAppBarWidget/CustomAppBarWidget.dart';
import '../../../Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import '../../../Model/RequestModel/RequestLogResponseModel.dart';

class RequestLogDetailView extends StatefulWidget {
  final RequestLogsData? requestLogData;

  const RequestLogDetailView({super.key, this.requestLogData});

  @override
  State<RequestLogDetailView> createState() => _RequestLogDetailViewState();
}

class _RequestLogDetailViewState extends State<RequestLogDetailView> {
  @override
  Widget build(BuildContext context) {
    return CustomBackgroundLayer(
        child: Scaffold(
            backgroundColor: Colors.transparent,
            appBar: CustomAppBarWidget(title: 'Request', showBackButton: true),
            body: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: ListView(
                children: [
                  _buildCard(widget.requestLogData?.houseNo ?? ''),
                  SizedBox(
                    height: 11.sp,
                  ),
                  _buildCard(widget.requestLogData?.patient?.fullName ?? ''),
                  _buildEmergencySection(),
                  _buildCard(context
                          .read<DoctorProvider>()
                          .getSpecializationById(widget.requestLogData!.categoyId!)
                          ?.title ??
                      ""),
                  SizedBox(
                    height: 18.sp,
                  ),
                  Container(
                    padding: EdgeInsets.fromLTRB(19.w, 15.sp, 28.sp, 59.sp),
                    decoration: BoxDecoration(
                      color: ColorConstants.whiteColor,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(color: ColorConstants.appPrimaryColor.withOpacity(0.16)),
                    ),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: StaticLocalizedText(
                        widget.requestLogData?.detail ?? 'N/A',
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w300,
                        fontColor: ColorConstants.appPrimaryColor,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 15.sp,
                  ),
                  widget.requestLogData?.file != null && widget.requestLogData!.file!.type!.contains('audio')
                      ? CustomAudioWidget(
                          audioUrl: widget.requestLogData?.file?.path,
                        )
                      : SizedBox()
                ],
              ),
            )));
  }

  Widget _buildCard(String title) {
    return Container(
      height: 54.sp,
      padding: EdgeInsets.only(left: 19.w),
      decoration: BoxDecoration(
        color: ColorConstants.whiteColor,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: ColorConstants.appPrimaryColor.withOpacity(0.16)),
      ),
      child: Align(
        alignment: Alignment.centerLeft,
        child: StaticLocalizedText(
          title,
          fontSize: 12.sp,
          fontWeight: FontWeight.w300,
        ),
      ),
    );
  }

  Widget _buildEmergencySection() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 16.sp),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          StaticLocalizedText(
            'Is it an Emergency? کیا یہ ایمرجنسی ہے؟',
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
          ),
          Row(
            children: [
              Flexible(
                  child: Theme(
                data: Theme.of(context).copyWith(
                  listTileTheme: const ListTileThemeData(
                      horizontalTitleGap: 0,
                      contentPadding: EdgeInsets.zero,
                      minLeadingWidth: 0,
                      minVerticalPadding: 0),
                ),
                child: RadioListTile(
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    dense: true,
                    activeColor: ColorConstants.appPrimaryColor,
                    title: StaticLocalizedText(
                      'Yes',
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                      fontColor: ColorConstants.lightGray,
                    ),
                    value: widget.requestLogData?.isEmergency == 1,
                    groupValue: true,
                    onChanged: (val) {}),
              )),
              Flexible(
                  child: Theme(
                data: Theme.of(context).copyWith(
                  listTileTheme: const ListTileThemeData(
                      horizontalTitleGap: 0,
                      contentPadding: EdgeInsets.zero,
                      minLeadingWidth: 0,
                      minVerticalPadding: 0),
                ),
                child: RadioListTile(
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    dense: true,
                    activeColor: ColorConstants.appPrimaryColor,
                    title: StaticLocalizedText(
                      'No',
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                      fontColor: ColorConstants.lightGray,
                    ),
                    value: widget.requestLogData?.isEmergency == 1,
                    groupValue: false,
                    onChanged: (val) {}),
              )),
            ],
          )
        ],
      ),
    );
  }
}
