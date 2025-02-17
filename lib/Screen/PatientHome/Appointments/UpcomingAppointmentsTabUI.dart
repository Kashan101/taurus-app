import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:sep3/Components/AppLoader/AppLoader.dart';
import 'package:sep3/Components/AppNetworkImage/AppNetworkImage.dart';
import 'package:sep3/Provider/AppointmentProvider/AppointmentProvider.dart';
import 'package:sep3/Screen/PatientHome/Appointments/VideoCallEndView.dart';
import 'package:sep3/Screen/VideoCalling/VideoCallScreenUI.dart';
import 'package:sep3/Service/AppointmentService/AppointmentService.dart';
import 'package:sep3/Utils/Constants/ApiUrl.dart';
import 'package:sep3/Utils/HelperFunction/AppointmentStatus.dart';

import '../../../Components/Buttons/CustomFillButton.dart';
import '../../../Components/Text/StaticLocalizeText.dart';
import '../../../Service/VideoCallServices/VideoCallServices.dart';
import '../../../Utils/Constants/ColorConstants.dart';
import '../../../Utils/Constants/RouteConstants.dart';
import 'package:sep3/Utils/globalvariables.dart' as globals;

import '../../../Utils/globalvariables.dart';

class UpcomingAppointmentsTabUI extends StatefulWidget {
  final int? patientId;

  const UpcomingAppointmentsTabUI({super.key, this.patientId});

  @override
  State<UpcomingAppointmentsTabUI> createState() => _UpcomingAppointmentsTabUIState();
}

class _UpcomingAppointmentsTabUIState extends State<UpcomingAppointmentsTabUI> {
  bool isLoading = true;

  @override
  initState() {
    super.initState();
    fetchAppointments();
  }

  fetchAppointments() {
    setState(() {
      isLoading = true;
    });
    var params = userType == 'chw' && widget.patientId == null
        ? "?chw_id=${globals.userProfileId}"
        : "?patient_id=${widget.patientId ?? globals.userProfileId}";
    AppointmentService()
        .getAppointments(context, prams: "$params&status=${AppointmentStatus.Upcoming.name}")
        .then((response) {
      if (context.mounted) {
        setState(() {
          isLoading = false;
        });
      }
    });
  }

  @override
  void didUpdateWidget(covariant UpcomingAppointmentsTabUI oldWidget) {
    // TODO: implement didUpdateWidget
    // if (oldWidget.patientId != widget.patientId) {
    fetchAppointments();
    // }
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppointmentProvider>(builder: (context, appointmentProvider, _) {
      var appointmentResponse = appointmentProvider.bookedAppointmentResponse;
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
                      itemCount: appointmentResponse.data?.length,
                      itemBuilder: (BuildContext context, int index) {
                        var appointmentData = appointmentResponse.data![index];
                        return InkWell(
                          onTap: () {
                            Navigator.of(context).pushNamed(RouteConstant.patientAppointmentDetailsUI,
                                arguments: {"appointmentId": appointmentData.id, "comeFrom": "upcoming"});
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
                                        // Row(
                                        //   children: [
                                        //     StaticLocalizedText(
                                        //       "Remind me",
                                        //       fontColor: ColorConstants.lightGray,
                                        //       fontSize: 12.0,
                                        //     ),
                                        //     Container(
                                        //       height: 25, //set desired REAL HEIGHT
                                        //       width: 35,
                                        //       child: Transform.scale(
                                        //         transformHitTests: false,
                                        //         scale: 0.5,
                                        //         child: CupertinoSwitch(
                                        //           value: false,
                                        //           onChanged: (value) {
                                        //             setState(() {
                                        //               // appointOne[index].isJoin = value;
                                        //             });
                                        //           },
                                        //         ),
                                        //       ),
                                        //     ),
                                        //   ],
                                        // ),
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
                                                "Patient: ${appointmentData.patient?.houseNo ?? ''}-${appointmentData.patient?.fullName}",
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
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        CustomFilledButton(
                                          width: 96.w,
                                          height: 39.sp,
                                          borderRadius: BorderRadius.circular(12.r),
                                          title: "Cancel",
                                          btnColor: ColorConstants.appPrimaryColor,
                                          fontWeight: FontWeight.w700,
                                          onPressed: () {
                                            Navigator.of(context).pushNamed(
                                                RouteConstant.patientCancelAppointmentUI,
                                                arguments: {
                                                  "doctorId": appointmentData.doctor!.id,
                                                  "appointmentId": appointmentData.id,
                                                }).then((value) {
                                              if (value != null) {
                                                fetchAppointments();
                                              }
                                            });
                                          },
                                        ),
                                        SizedBox(
                                          width: 5.w,
                                        ),
                                        CustomFilledButton(
                                          width: 96.w,
                                          height: 39.sp,
                                          borderRadius: BorderRadius.circular(12.r),
                                          title: "Join",
                                          textColor: ColorConstants.whiteColor,
                                          btnColor: const Color(0xff6fff17),
                                          fontWeight: FontWeight.w700,
                                          onPressed: () {
                                            if (userType != 'doctor') {
                                              selectedAppointmentDoctorId = appointmentData.doctor?.id;
                                              selectedAppointmentId = appointmentData.id;
                                            } else {
                                              selectedAppointmentPatientId = appointmentData.patient?.id;
                                            }
                                            try {
                                              var roomName =
                                                  'a${appointmentData.id}d${appointmentData.doctor?.id}'
                                                  'p${userType == 'user' ? userProfileId : appointmentData.patient?.id}';
                                              Navigator.of(context).push(
                                                CupertinoPageRoute(builder: (context) {
                                                  return VideoCallScreenUI(
                                                    webUrl:
                                                        '${ApiUrl.videoCallBaseUrl}$roomName${userType == 'doctor' ? "?creator_id=$userProfileId" : ''}',
                                                  );
                                                }),
                                              ).then((value) {
                                                Navigator.of(context).push(
                                                  CupertinoPageRoute(builder: (context) {
                                                    return VideoCallEndView();
                                                  }),
                                                );
                                              });
                                              // VideoCallServices().join(context, roomName);
                                            } catch (e) {
                                              print('Exception while joining:: $e');
                                            }
                                          },
                                        ),
                                      ],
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
                      "No upcoming appointment",
                      fontColor: ColorConstants.lightGray,
                      maxLines: 1,
                      fontSize: 14.sp,
                    ),
                  ),
      );
    });
  }
}
