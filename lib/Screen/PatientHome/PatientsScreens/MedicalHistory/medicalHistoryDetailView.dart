import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taurus/Components/CustomAppBarWidget/CustomAppBarWidget.dart';
import 'package:taurus/Components/CustomAudioWidget/customAudioWidget.dart';
import 'package:taurus/Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import 'package:taurus/Components/Text/StaticLocalizeText.dart';
import 'package:taurus/Utils/HelperFunction/HelperFunction.dart';

import '../../../../Components/AppNetworkImage/AppNetworkImage.dart';
import '../../../../Model/MedicalHistoryModel/MedicalHistoryResponseModel.dart';
import '../../../../Utils/Constants/ColorConstants.dart';

class MedicalHistoryDetailView extends StatefulWidget {
  final MedicalHistoryData? medicalHistoryData;

  const MedicalHistoryDetailView({super.key, this.medicalHistoryData});

  @override
  State<MedicalHistoryDetailView> createState() => _MedicalHistoryDetailViewState();
}

class _MedicalHistoryDetailViewState extends State<MedicalHistoryDetailView> {
  @override
  Widget build(BuildContext context) {
    var reports = widget.medicalHistoryData?.reports?.toList() ?? [];
    return CustomBackgroundLayer(
        child: Scaffold(
      backgroundColor: Colors.transparent,
      appBar: CustomAppBarWidget(
        title: widget.medicalHistoryData?.diseaseName,
        showBackButton: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.sp),
        child: ListView(
          children: [
            SizedBox(
              height: 10.sp,
            ),
            StaticLocalizedText(
              'Test Reports',
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
            ),
            SizedBox(
              height: 14.sp,
            ),
            Row(
              children: [
                Container(
                  width: 88.26.w,
                  height: 93.68.sp,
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
                  width: 18.74.w,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    StaticLocalizedText(
                      'Prescription date: ${HelperFunction().formatDate(widget.medicalHistoryData!.cDate!)}',
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                    ),
                    SizedBox(
                      height: 9.sp,
                    ),
                    widget.medicalHistoryData?.stillUsing != 'No'
                        ? StaticLocalizedText(
                            'Still Using it',
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w500,
                            fontColor: ColorConstants.appPrimaryColor,
                          )
                        : SizedBox()
                  ],
                ),
              ],
            ),
            SizedBox(height: 30.32.sp),
            _buildMedicationSection(widget.medicalHistoryData),
            SizedBox(height: 27.sp),
            _buildNoteSection(widget.medicalHistoryData)
          ],
        ),
      ),
    ));
  }

  Widget _buildMedicationSection(MedicalHistoryData? medicalHistoryData) {
    var mTimes = medicalHistoryData?.mTimes?.toList() ?? [];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        StaticLocalizedText(
          'Medication :',
          fontSize: 14.sp,
          fontWeight: FontWeight.w500,
        ),
        SizedBox(
          height: 13.sp,
        ),
        Table(
          columnWidths: const {
            0: FractionColumnWidth(.45),
            1: FractionColumnWidth(.55),
          },
          children: [
            TableRow(children: [
              Padding(
                padding: EdgeInsets.only(bottom: 12.sp),
                child: StaticLocalizedText(
                  'Medication Name :',
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                  fontColor: ColorConstants.lightGray,
                ),
              ),
              StaticLocalizedText(
                medicalHistoryData?.mName ?? '',
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                fontColor: ColorConstants.lightTextColor,
              )
            ]),
            TableRow(children: [
              Padding(
                padding: EdgeInsets.only(bottom: 12.sp),
                child: StaticLocalizedText(
                  'To be taken :',
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                  fontColor: ColorConstants.lightGray,
                ),
              ),
              StaticLocalizedText(
                medicalHistoryData?.toBeTaken ?? '',
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                fontColor: ColorConstants.lightTextColor,
              )
            ]),
            TableRow(children: [
              StaticLocalizedText(
                'Medication Time :',
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                fontColor: ColorConstants.lightGray,
              ),
              SizedBox(
                height: 15.sp,
                child: ListView.builder(
                    shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    itemCount: mTimes.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.only(right: 12.w),
                        child: StaticLocalizedText(
                          mTimes[index],
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                          fontColor: ColorConstants.lightTextColor,
                        ),
                      );
                    }),
              )
            ]),
          ],
        )
      ],
    );
  }

  Widget _buildNoteSection(MedicalHistoryData? medicalHistoryData) {
    var audioNote = medicalHistoryData?.voiceAudio;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        audioNote != null
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  StaticLocalizedText(
                    'Audio :',
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  SizedBox(
                    height: 9.sp,
                  ),
                  CustomAudioWidget(
                    audioUrl: audioNote.path,
                  ),
                  SizedBox(
                    height: 27.sp,
                  ),
                ],
              )
            : SizedBox(),
        StaticLocalizedText(
          'Doctor Important Note :',
          fontSize: 14.sp,
          fontWeight: FontWeight.w500,
        ),
        SizedBox(
          height: 9.sp,
        ),
        StaticLocalizedText(
          medicalHistoryData?.note ?? 'N/A',
          fontSize: 13.sp,
          fontWeight: FontWeight.w400,
          fontColor: ColorConstants.lightTextColor,
        )
      ],
    );
  }
}
