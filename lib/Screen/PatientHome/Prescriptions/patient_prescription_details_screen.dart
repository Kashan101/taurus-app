import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/CustomAppBarWidget/CustomAppBarWidget.dart';
import 'package:taurus/Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import 'package:taurus/Model/PrescriptionModel/PrescriptionResponseModel.dart';
import 'package:taurus/Provider/PrescriptionProvider/PrescriptionProvider.dart';
import 'package:taurus/Utils/HelperFunction/HelperFunction.dart';

import '../../../Components/Text/StaticLocalizeText.dart';
import '../../../Model/AppointmentModel.dart';
import '../../../Utils/Constants/ColorConstants.dart';

class PatientPrescriptionDetailsScreen extends StatefulWidget {
  PatientPrescriptionDetailsScreen({this.data});

  var data;

  @override
  State<PatientPrescriptionDetailsScreen> createState() => _PatientPrescriptionDetailsScreenState();
}

class _PatientPrescriptionDetailsScreenState extends State<PatientPrescriptionDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return CustomBackgroundLayer(
      child: Consumer<PrescriptionProvider>(builder: (context, prescriptionProvider, _) {
        var prescriptionResponse = prescriptionProvider.prescriptionResponse;
        PrescriptionData? prescriptionData =
            prescriptionResponse?.data?.where((element) => element.id == widget.data["prescriptionId"]).first;
        return Scaffold(
            backgroundColor: Colors.transparent,
            appBar: CustomAppBarWidget(title: 'Prescription', showBackButton: true),
            body: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.sp),
              child: ListView(
                children: [
                  _buildDiagnosticsSection(prescriptionData),
                  SizedBox(
                    height: 17.sp,
                  ),
                  _buildMedicationSection(prescriptionData),
                  SizedBox(
                    height: 17.sp,
                  ),
                  _buildFollowUpSection(prescriptionData),
                ],
              ),
            ));
      }),
    );
  }

  Widget _buildDiagnosticsSection(PrescriptionData? prescriptionData) {
    return Container(
      clipBehavior: Clip.antiAliasWithSaveLayer,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(9.r)),
      child: Table(
        border: TableBorder(
            verticalInside: BorderSide(color: ColorConstants.borderColor),
            left: BorderSide(color: ColorConstants.lightGray.withOpacity(0.17)),
            right: BorderSide(color: ColorConstants.lightGray.withOpacity(0.17)),
            bottom: BorderSide(color: ColorConstants.lightGray.withOpacity(0.17)),
            borderRadius:
                BorderRadius.only(bottomLeft: Radius.circular(9.r), bottomRight: Radius.circular(9.r))),
        columnWidths: const {
          0: FractionColumnWidth(.5),
          1: FractionColumnWidth(.5),
        },
        children: [
          TableRow(
              decoration: BoxDecoration(
                color: ColorConstants.appPrimaryColor,
              ),
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 18.sp, bottom: 9.sp),
                  child: StaticLocalizedText(
                    'Diagnostics',
                    textAlign: TextAlign.center,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    fontColor: ColorConstants.whiteColor,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 18.sp, bottom: 9.sp),
                  child: StaticLocalizedText(
                    'Test',
                    textAlign: TextAlign.center,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    fontColor: ColorConstants.whiteColor,
                  ),
                ),
              ]),
          TableRow(children: [
            ListView.builder(
                shrinkWrap: true,
                padding: EdgeInsets.only(bottom: 30.sp),
                physics: NeverScrollableScrollPhysics(),
                itemCount: prescriptionData?.diseaseNames?.length,
                itemBuilder: (context, index) {
                  var disease = prescriptionData?.diseaseNames?[index];
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 19.w, vertical: 5.5.sp),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 3.r,
                          backgroundColor: ColorConstants.appPrimaryColor,
                        ),
                        SizedBox(
                          width: 9.w,
                        ),
                        Expanded(
                          child: StaticLocalizedText(
                            disease ?? '',
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            fontColor: ColorConstants.lightGray,
                          ),
                        )
                      ],
                    ),
                  );
                }),
            ListView.builder(
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                physics: NeverScrollableScrollPhysics(),
                itemCount: prescriptionData?.tests?.length,
                itemBuilder: (context, index) {
                  var test = prescriptionData?.tests?[index];
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 19.w, vertical: 5.5.sp),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          radius: 3.r,
                          backgroundColor: ColorConstants.appPrimaryColor,
                        ),
                        SizedBox(
                          width: 9.w,
                        ),
                        Expanded(
                          child: StaticLocalizedText(
                            test ?? '',
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            fontColor: ColorConstants.lightGray,
                          ),
                        )
                      ],
                    ),
                  );
                }),
          ])
        ],
      ),
    );
  }

  Widget _buildMedicationSection(PrescriptionData? prescriptionData) {
    return Container(
      clipBehavior: Clip.antiAliasWithSaveLayer,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(9.r)),
      child: Table(
        border: TableBorder(
            // horizontalInside: BorderSide(color: ColorConstants.lightGray, width: 6),
            left: BorderSide(color: ColorConstants.lightGray.withOpacity(0.17)),
            right: BorderSide(color: ColorConstants.lightGray.withOpacity(0.17)),
            bottom: BorderSide(color: ColorConstants.lightGray.withOpacity(0.17)),
            borderRadius:
                BorderRadius.only(bottomLeft: Radius.circular(9.r), bottomRight: Radius.circular(9.r))),
        // columnWidths: const {
        //   0: FractionColumnWidth(.5),
        //   1: FractionColumnWidth(.5),
        // },
        children: [
          TableRow(
              decoration: BoxDecoration(
                color: ColorConstants.appPrimaryColor,
              ),
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 14.sp),
                  child: StaticLocalizedText(
                    'Medication',
                    textAlign: TextAlign.center,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    fontColor: ColorConstants.whiteColor,
                  ),
                ),
              ]),
          TableRow(children: [
            ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: prescriptionData?.items?.length,
                itemBuilder: (context, index) {
                  var itemData = prescriptionData?.items?[index];
                  return Padding(
                    padding: EdgeInsets.only(left: 19.w, right: 10.w, top: 16.sp, bottom: 10.sp),
                    child: Table(
                      columnWidths: const {
                        0: FractionColumnWidth(.38),
                        1: FractionColumnWidth(.46),
                        // 2: FractionColumnWidth(.1),
                      },
                      children: [
                        TableRow(children: [
                          Padding(
                            padding: EdgeInsets.only(bottom: 13.sp),
                            child: StaticLocalizedText(
                              'Medicine Name',
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              fontColor: ColorConstants.appPrimaryColor,
                            ),
                          ),
                          StaticLocalizedText(
                            itemData?.mName ?? '',
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            fontColor: ColorConstants.lightGray,
                          ),
                          StaticLocalizedText(
                            '${itemData?.days ?? ''} ${itemData!.days! > 1 ? "Days" : "Day"}',
                            textAlign: TextAlign.end,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            fontColor: ColorConstants.redLight,
                          ),
                        ]),
                        TableRow(children: [
                          Padding(
                            padding: EdgeInsets.only(bottom: 13.sp),
                            child: StaticLocalizedText(
                              'Medication Time',
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              fontColor: ColorConstants.appPrimaryColor,
                            ),
                          ),
                          SizedBox(
                            height: 14.sp,
                            child: ListView.builder(
                                shrinkWrap: true,
                                scrollDirection: Axis.horizontal,
                                itemCount: itemData?.mTimes?.length,
                                itemBuilder: (context, index) {
                                  return Row(
                                    children: [
                                      StaticLocalizedText(
                                        itemData?.mTimes?[index] ?? '',
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w400,
                                        fontColor: ColorConstants.lightGray,
                                      ),
                                      index != itemData!.mTimes!.length - 1
                                          ? StaticLocalizedText(
                                              '-',
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w400,
                                              fontColor: ColorConstants.lightGray,
                                            )
                                          : SizedBox(),
                                    ],
                                  );
                                }),
                          ),
                          SizedBox(),
                        ]),
                        TableRow(children: [
                          Padding(
                            padding: EdgeInsets.only(bottom: 13.sp),
                            child: StaticLocalizedText(
                              'To be taken',
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              fontColor: ColorConstants.appPrimaryColor,
                            ),
                          ),
                          StaticLocalizedText(
                            itemData?.toBeTaken ?? '',
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            fontColor: ColorConstants.lightGray,
                          ),
                          SizedBox()
                        ]),
                      ],
                    ),
                  );
                }),
          ])
        ],
      ),
    );
  }

  Widget _buildFollowUpSection(PrescriptionData? prescriptionData) {
    return Container(
      clipBehavior: Clip.antiAliasWithSaveLayer,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(9.r)),
      child: Table(
        border: TableBorder(
            // horizontalInside: BorderSide(color: ColorConstants.lightGray, width: 6),
            left: BorderSide(color: ColorConstants.lightGray.withOpacity(0.17)),
            right: BorderSide(color: ColorConstants.lightGray.withOpacity(0.17)),
            bottom: BorderSide(color: ColorConstants.lightGray.withOpacity(0.17)),
            borderRadius:
                BorderRadius.only(bottomLeft: Radius.circular(9.r), bottomRight: Radius.circular(9.r))),
        // columnWidths: const {
        //   0: FractionColumnWidth(.5),
        //   1: FractionColumnWidth(.5),
        // },
        children: [
          TableRow(
              decoration: BoxDecoration(
                color: ColorConstants.appPrimaryColor,
              ),
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 14.sp),
                  child: StaticLocalizedText(
                    'Follow Ups',
                    textAlign: TextAlign.center,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    fontColor: ColorConstants.whiteColor,
                  ),
                ),
              ]),
          TableRow(children: [
            Padding(
              padding: EdgeInsets.fromLTRB(14.w, 15.sp, 14.w, 30.sp),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      StaticLocalizedText(
                        'Doctor Note',
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        fontColor: ColorConstants.appPrimaryColor,
                      ),
                      Row(
                        children: [
                          StaticLocalizedText(
                            'Next date ',
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            fontColor: ColorConstants.appPrimaryColor,
                          ),
                          StaticLocalizedText(
                            prescriptionData?.followUp?.date != null
                                ? HelperFunction().formatDate(prescriptionData!.followUp!.date!)
                                : '-',
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            fontColor: ColorConstants.darkText,
                          ),
                        ],
                      )
                    ],
                  ),
                  SizedBox(
                    height: 13.sp,
                  ),
                  StaticLocalizedText(
                    textAlign: TextAlign.start,
                    prescriptionData?.followUp?.note ?? '',
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    fontColor: ColorConstants.lightGray,
                  )
                ],
              ),
            )
          ])
        ],
      ),
    );
  }
}
