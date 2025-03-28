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
import '../../../Utils/Constants/ColorConstants.dart';
import '../../../Utils/Constants/RouteConstants.dart';

import 'package:taurus/Utils/globalvariables.dart' as globals;

import '../../../Utils/globalvariables.dart';
import '../../DoctorHome/DoctorFeedbackDialogUI.dart';
import '../Prescriptions/AddPrescriptionViewUI.dart';

class CompletedAppointmentsTabUI extends StatefulWidget {
  final int? patientId;

  const CompletedAppointmentsTabUI({super.key, this.patientId});

  @override
  State<CompletedAppointmentsTabUI> createState() => _PatientCompletedScreennState();
}

class _PatientCompletedScreennState extends State<CompletedAppointmentsTabUI> {
  bool isLoading = true;

  @override
  initState() {
    super.initState();
    var params = userType == 'chw' && widget.patientId == null
        ? "?chw_id=${globals.userProfileId}"
        : "?patient_id=${widget.patientId ?? globals.userProfileId}";
    AppointmentService()
        .getAppointments(context,
            prams: "$params&status=${AppointmentStatus.Completed.name}", getCompleteAppointment: true)
        .then((response) {
      setState(() {
        isLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.sizeOf(context);
    return Consumer<AppointmentProvider>(builder: (context, appointmentProvider, _) {
      var appointmentResponse = appointmentProvider.appointmentCompleteResponse;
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
                                arguments: {"appointmentId": appointmentData.id, "comeFrom": "complete"});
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
                                      ],
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(top: 7.sp, bottom: 9.sp),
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
                                              appointmentData.doctor?.fullName ?? 'Doctor',
                                              fontWeight: FontWeight.w500,
                                              fontColor: ColorConstants.appPrimaryColor,
                                              maxLines: 1,
                                            ),
                                            Padding(
                                              padding: EdgeInsets.only(top: 6.sp),
                                              child: StaticLocalizedText(
                                                fontSize: 10.sp,
                                                appointmentData.doctor?.specializations?.first.title ??
                                                    'Specialization',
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
                                      padding: EdgeInsets.only(top: 9.sp, bottom: 11.sp),
                                      child: const Divider(
                                        height: 1,
                                        color: ColorConstants.borderColor,
                                      ),
                                    ),
                                    userType == 'doctor'
                                        ? CustomFilledButton(
                                            width: size.width,
                                            height: 39.sp,
                                            borderRadius: BorderRadius.circular(12.r),
                                            title: "Prescription",
                                            textColor: ColorConstants.whiteColor,
                                            btnColor: ColorConstants.appPrimaryColor,
                                            fontWeight: FontWeight.w700,
                                            onPressed: () {
                                              Navigator.of(context)
                                                  .push(CupertinoPageRoute(builder: (context) {
                                                return AddPrescriptionViewUI(
                                                  patientId: widget.patientId,
                                                );
                                              }));
                                            },
                                          )
                                        : CustomFilledButton(
                                            width: 119.w,
                                            height: 39.sp,
                                            borderRadius: BorderRadius.circular(12.r),
                                            title: "Feedback",
                                            btnColor: ColorConstants.whiteColor,
                                            textColor: ColorConstants.appPrimaryColor,
                                            borderColor: ColorConstants.appPrimaryColor,
                                            fontWeight: FontWeight.w700,
                                            onPressed: () {
                                              showDialog(
                                                  context: context,
                                                  builder: (context) {
                                                    return DoctorFeedbackDialogUI(
                                                      doctorId: appointmentData.doctor!.uid,
                                                    );
                                                  });
                                            },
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
                      "No completed appointment",
                      fontColor: ColorConstants.lightGray,
                      maxLines: 1,
                      fontSize: 14.sp,
                    ),
                  ),
      );
    });
  }
}
