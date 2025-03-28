import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/CustomAppBarWidget/CustomAppBarWidget.dart';
import 'package:taurus/Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import 'package:taurus/Provider/PrescriptionProvider/PrescriptionProvider.dart';
import 'package:taurus/Screen/PatientHome/Prescriptions/AddPrescriptionViewUI.dart';
import 'package:taurus/Utils/Constants/AppIcons.dart';
import 'package:taurus/Utils/HelperFunction/HelperFunction.dart';
import 'package:taurus/Utils/globalvariables.dart';
import '../../../Components/SideMenu/chw_side_menu.dart';
import '../../../Components/SideMenu/patient_side_menu.dart';
import '../../../Components/Text/StaticLocalizeText.dart';
import '../../../Utils/Constants/ColorConstants.dart';
import '../../../Utils/Constants/RouteConstants.dart';

class PrescriptionListViewUI extends StatefulWidget {
  final String? title;
  final int? patientId;
  final Function()? handleRefresh;

  const PrescriptionListViewUI({super.key, this.title, this.patientId, this.handleRefresh});

  @override
  State<PrescriptionListViewUI> createState() => _PrescriptionListViewUIState();
}

class _PrescriptionListViewUIState extends State<PrescriptionListViewUI> {
  String? title;

  @override
  initState() {
    super.initState();
    title = widget.title;
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<PrescriptionProvider>(builder: (context, prescriptionProvider, _) {
      var prescriptionResponse = prescriptionProvider.prescriptionResponse;
      return CustomBackgroundLayer(
        child: Scaffold(
          floatingActionButton: userType == 'doctor' ? _buildFloatingActionButton() : null,
          backgroundColor: Colors.transparent,
          appBar: CustomAppBarWidget(title: 'Prescription', showBackButton: true),
          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.sp),
            child: prescriptionResponse != null &&
                    prescriptionResponse.data != null &&
                    prescriptionResponse.data != [] &&
                    prescriptionResponse.data!.isNotEmpty
                ? ListView.builder(
                    itemCount: prescriptionResponse.data!.length,
                    itemBuilder: (BuildContext context, int index) {
                      var prescriptionData = prescriptionResponse.data![index];
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          InkWell(
                            onTap: () {
                              Navigator.of(context).pushNamed(
                                  RouteConstant.patientPrescriptionDetailsScreenUI,
                                  arguments: {"prescriptionId": prescriptionData.id});
                            },
                            child: Container(
                              height: 63.sp,
                              margin: EdgeInsets.only(bottom: 11.sp),
                              padding: EdgeInsets.only(left: 23.w, right: 26.w, top: 11.sp, bottom: 11.sp),
                              decoration: BoxDecoration(
                                  border: Border.all(color: ColorConstants.lightGray.withOpacity(0.5)),
                                  borderRadius: BorderRadius.circular(12.r)),
                              child: Center(
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Expanded(
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                StaticLocalizedText(
                                                  "${prescriptionData.doctor!.fullName!} - ",
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 17.sp,
                                                  fontColor: ColorConstants.appPrimaryColor,
                                                  maxLines: 1,
                                                  overflow: TextOverflow.ellipsis,
                                                ),
                                                Expanded(
                                                  child: StaticLocalizedText(
                                                    "${prescriptionData.doctor?.recentAppointmentsCount} Appointment",
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 15.sp,
                                                    fontColor: ColorConstants.lightGray,
                                                    maxLines: 1,
                                                    overflow: TextOverflow.ellipsis,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          SizedBox(
                                            height: 7.sp,
                                          ),
                                          StaticLocalizedText(
                                            "${HelperFunction().changeDateTimeFormat("dd MMM", prescriptionData.items!.first.createdAt!)}",
                                            fontWeight: FontWeight.w400,
                                            fontSize: 12.sp,
                                            fontColor: ColorConstants.appPrimaryColor,
                                            maxLines: 1,
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      width: 3.w,
                                    ),
                                    Icon(
                                      AppIcons.arrowForward,
                                      color: ColorConstants.appPrimaryColor,
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  )
                : Center(
                    child: StaticLocalizedText(
                      "No prescriptions",
                      fontColor: ColorConstants.lightGray,
                      fontSize: 14.sp,
                    ),
                  ),
          ),
        ),
      );
    });
  }

  _buildFloatingActionButton() {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: InkWell(
        onTap: () {
          Navigator.of(context).push(CupertinoPageRoute(builder: (context) {
            return AddPrescriptionViewUI(
              patientId: widget.patientId,
            );
          })).then((value) {
            if (value != null && value) {
              widget.handleRefresh!();
            }
          });
        },
        child: CircleAvatar(
          radius: 29.r,
          backgroundColor: ColorConstants.appPrimaryColor,
          child: const Icon(
            Icons.add,
            color: ColorConstants.whiteColor,
          ),
        ),
      ),
    );
  }
}
