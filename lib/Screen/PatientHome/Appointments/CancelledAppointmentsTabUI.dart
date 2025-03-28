import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/AppLoader/AppLoader.dart';
import 'package:taurus/Components/AppNetworkImage/AppNetworkImage.dart';
import 'package:taurus/Provider/AppointmentProvider/AppointmentProvider.dart';
import 'package:taurus/Service/AppointmentService/AppointmentService.dart';
import 'package:taurus/Utils/HelperFunction/AppointmentStatus.dart';

import '../../../Components/Buttons/CustomFillButton.dart';
import '../../../Components/Text/StaticLocalizeText.dart';
import '../../../Model/AppointmentModel.dart';
import '../../../Utils/Constants/ColorConstants.dart';
import '../../../Utils/Constants/RouteConstants.dart';
import 'package:taurus/Utils/globalvariables.dart' as globals;

import '../../../Utils/globalvariables.dart';

class CancelledAppointmentsTabUI extends StatefulWidget {
  final int? patientId;

  const CancelledAppointmentsTabUI({super.key, this.patientId});

  @override
  State<CancelledAppointmentsTabUI> createState() => _PatientCancelledScreennState();
}

class _PatientCancelledScreennState extends State<CancelledAppointmentsTabUI> {
  bool isLoading = true;

  @override
  initState() {
    super.initState();
    var params = userType == 'chw' && widget.patientId == null
        ? "?chw_id=${globals.userProfileId}"
        : "?patient_id=${widget.patientId ?? globals.userProfileId}";
    AppointmentService()
        .getAppointments(context,
            prams: "$params&status=${AppointmentStatus.Cancelled.name}", getCancelAppointment: true)
        .then((response) {
      setState(() {
        isLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppointmentProvider>(builder: (context, appointmentProvider, _) {
      var appointmentResponse = appointmentProvider.appointmentCancelResponse;
      return Scaffold(
        backgroundColor: Colors.transparent,
        body: isLoading
            ? Center(
                child: AppLoader(
                  loaderColor: ColorConstants.appPrimaryColor,
                ),
              )
            : appointmentResponse != null &&
                    appointmentResponse.data != null &&
                    appointmentResponse.data != [] &&
                    appointmentResponse.data!.isNotEmpty
                ? Padding(
                    padding: EdgeInsets.symmetric(horizontal: 30.w),
                    child: ListView.builder(
                      itemCount: appointmentResponse.data!.length,
                      itemBuilder: (BuildContext context, int index) {
                        var appointmentData = appointmentResponse.data![index];
                        return InkWell(
                          onTap: () {
                            Navigator.of(context).pushNamed(RouteConstant.patientAppointmentDetailsUI,
                                arguments: {"appointmentId": appointmentData.id, "comeFrom": ""});
                          },
                          child: Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            child: Card(
                              semanticContainer: true,
                              clipBehavior: Clip.antiAliasWithSaveLayer,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              color: Colors.white,
                              shadowColor: Colors.white,
                              surfaceTintColor: ColorConstants.whiteColor,
                              elevation: 5,
                              child: Padding(
                                padding: EdgeInsets.fromLTRB(19.w, 18.sp, 14.w, 13.sp),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Expanded(
                                          child: Row(
                                            children: [
                                              StaticLocalizedText(
                                                appointmentData.date!.split(" ").take(2).join(" "),
                                                fontColor: Colors.black,
                                                fontWeight: FontWeight.w400,
                                                fontSize: 14.sp,
                                                letterSpacing: -0.3,
                                              ),
                                              SizedBox(
                                                width: 17.w,
                                              ),
                                              StaticLocalizedText(
                                                "${appointmentData.sTime!}-${appointmentData.eTime!}",
                                                fontColor: Colors.redAccent,
                                                fontWeight: FontWeight.w400,
                                                fontSize: 12.sp,
                                                letterSpacing: -0.3,
                                              ),
                                            ],
                                          ),
                                        ),
                                        Row(
                                          children: [
                                            StaticLocalizedText(
                                              "Cancelled By Patient",
                                              fontColor: ColorConstants.darkText,
                                              fontSize: 11.sp,
                                              letterSpacing: -0.3,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(top: 9.sp, bottom: 9.sp),
                                      child: const Divider(
                                        height: 1,
                                        color: ColorConstants.borderColor,
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        Container(
                                          width: 66.62.w,
                                          height: 63.sp,
                                          clipBehavior: Clip.hardEdge,
                                          foregroundDecoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(8.r),
                                            border: Border.all(color: ColorConstants.borderColor),
                                          ),
                                          decoration: BoxDecoration(
                                            color: CupertinoColors.white,
                                            borderRadius: BorderRadius.circular(8.r),
                                            border: Border.all(color: ColorConstants.borderColor),
                                          ),
                                          child: appNetworkImage(appointmentData.doctor?.file?.path,
                                              double.infinity, double.infinity, BoxFit.cover),
                                        ),
                                        SizedBox(width: 5.38.w),
                                        Column(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            StaticLocalizedText(
                                              appointmentData.doctor!.fullName!,
                                              fontWeight: FontWeight.w500,
                                              fontColor: ColorConstants.appPrimaryColor,
                                              maxLines: 1,
                                            ),
                                            Padding(
                                              padding: EdgeInsets.only(top: 6.sp),
                                              child: StaticLocalizedText(
                                                fontSize: 10.sp,
                                                appointmentData.doctor!.specializations!.first.title!,
                                                fontColor: ColorConstants.appPrimaryColor.withOpacity(0.27),
                                                maxLines: 1,
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsets.only(top: 6.sp),
                                              child: StaticLocalizedText(
                                                fontSize: 10.sp,
                                                "Patient: ${appointmentData.patient?.houseNo}-${appointmentData.patient?.fullName}",
                                                fontColor: ColorConstants.skyBlue,
                                                maxLines: 1,
                                              ),
                                            ),
                                          ],
                                        )
                                      ],
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(top: 9.sp, bottom: 12.sp),
                                      child: const Divider(
                                        height: 1,
                                        color: ColorConstants.borderColor,
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(top: 4.0.sp),
                                      child: StaticLocalizedText(
                                        fontSize: 10.sp,
                                        fontWeight: FontWeight.w500,
                                        "Reason",
                                        fontColor: ColorConstants.appPrimaryColor,
                                        maxLines: 1,
                                      ),
                                    ),
                                    SizedBox(
                                      height: 6.sp,
                                    ),
                                    StaticLocalizedText(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w400,
                                      appointmentData.reason ?? 'N/A',
                                      fontColor: ColorConstants.appPrimaryColor.withOpacity(0.27),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  )
                : Center(
                    child: StaticLocalizedText(
                      "No cancelled appointment",
                      fontColor: ColorConstants.lightGray,
                      maxLines: 1,
                      fontSize: 14.sp,
                    ),
                  ),
      );
    });
  }
}
