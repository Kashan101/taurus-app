import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/Buttons/CustomFillButton.dart';
import 'package:taurus/Components/Text/StaticLocalizeText.dart';
import 'package:taurus/Provider/UserProfileProvider/UserProfileProvider.dart';
import 'package:taurus/Screen/PatientHome/PatientsScreens/MedicalHistory/medicalHistoryDetailView.dart';
import 'package:taurus/Utils/Constants/ColorConstants.dart';
import 'package:taurus/Utils/HelperFunction/HelperFunction.dart';

import '../../../../Components/AppNetworkImage/AppNetworkImage.dart';
import '../../../../Model/MedicalHistoryModel/MedicalHistoryResponseModel.dart';

class MedicalHistoryViewUI extends StatefulWidget {
  const MedicalHistoryViewUI({super.key});

  @override
  State<MedicalHistoryViewUI> createState() => _MedicalHistoryViewUIState();
}

class _MedicalHistoryViewUIState extends State<MedicalHistoryViewUI> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.sp),
      child: Consumer<UserProfileProvider>(builder: (context, userProfileProvider, child) {
        var medicalHistoryList = userProfileProvider.medicalHistoryResponse?.data?.toList() ?? [];
        return medicalHistoryList.isNotEmpty
            ? ListView.builder(
                itemCount: medicalHistoryList.length,
                padding: EdgeInsets.zero,
                itemBuilder: (context, index) {
                  var medicalHistoryData = medicalHistoryList[index];
                  return _buildMedicalHistoryCard(medicalHistoryData);
                },
              )
            : Center(
                child: StaticLocalizedText(
                'No medical histories',
                fontSize: 14.sp,
                fontColor: ColorConstants.lightGray,
              ));
      }),
    );
  }

  Widget _buildMedicalHistoryCard(MedicalHistoryData medicalHistoryData) {
    var reports = medicalHistoryData.reports?.toList() ?? [];
    return Container(
      height: 154.sp,
      margin: EdgeInsets.only(bottom: 22.sp),
      decoration: BoxDecoration(
        color: ColorConstants.whiteColor,
        borderRadius: BorderRadius.circular(13.r),
        border: Border.all(color: ColorConstants.blackColor.withOpacity(0.07)),
        boxShadow: [
          BoxShadow(color: ColorConstants.blackColor.withOpacity(0.25), offset: Offset(0, 4), blurRadius: 4)
        ],
      ),
      child: Padding(
        padding: EdgeInsets.only(left: 23.w, top: 20.sp, bottom: 18.sp, right: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 60.w,
                  height: 63.68.sp,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                      color: ColorConstants.whiteColor,
                      borderRadius: BorderRadius.circular(2.r),
                      border: Border.all(color: ColorConstants.blackColor.withOpacity(0.01)),
                      boxShadow: [
                        BoxShadow(
                            color: ColorConstants.blackColor.withOpacity(0.26),
                            offset: Offset(0, -1),
                            blurRadius: 20)
                      ]),
                  child: reports.isNotEmpty && reports.first.type!.contains('image')
                      ? appNetworkImage(reports.first.path, double.infinity, double.infinity, BoxFit.cover)
                      : Icon(CupertinoIcons.photo),
                ),
                SizedBox(
                  width: 15.w,
                ),
                Expanded(
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        StaticLocalizedText(
                          medicalHistoryData.diseaseName ?? '',
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w500,
                          fontColor: ColorConstants.appPrimaryColor,
                        ),
                        SizedBox(
                          height: 5.w,
                        ),
                        StaticLocalizedText(
                          '${HelperFunction().formatDate(medicalHistoryData.fromDate ?? '')} '
                          '- ${HelperFunction().formatDate(medicalHistoryData.toDate ?? '')}',
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w500,
                          fontColor: ColorConstants.blackColor,
                        ),
                      ],
                    ),
                  ),
                ),
                // Spacer(),
                CustomFilledButton(
                  width: 33.w,
                  height: 12.sp,
                  borderRadius: BorderRadius.circular(2.r),
                  btnColor: ColorConstants.appPrimaryColor,
                  title: 'View',
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w500,
                  onPressed: () {
                    Navigator.of(context).push(CupertinoPageRoute(builder: (context) {
                      return MedicalHistoryDetailView(medicalHistoryData: medicalHistoryData);
                    }));
                  },
                )
              ],
            ),
            SizedBox(
              height: 10.sp,
            ),
            StaticLocalizedText(
              medicalHistoryData.detail ?? '',
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
              fontColor: ColorConstants.lightGray,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            )
          ],
        ),
      ),
    );
  }
}
