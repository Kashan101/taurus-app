import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/Buttons/CustomFillButton.dart';
import 'package:taurus/Components/Text/StaticLocalizeText.dart';
import 'package:taurus/Provider/AppointmentProvider/AppointmentProvider.dart';
import 'package:taurus/Utils/Constants/ColorConstants.dart';

class PatientUpcomingAppointment extends StatefulWidget {
  const PatientUpcomingAppointment({super.key});

  @override
  State<PatientUpcomingAppointment> createState() => _PatientUpcomingAppointmentState();
}

class _PatientUpcomingAppointmentState extends State<PatientUpcomingAppointment> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.sizeOf(context);
    return Consumer<AppointmentProvider>(builder: (context, appointmentProvider, child) {
      var onGoingAppointmentsList = appointmentProvider.bookedAppointmentResponse?.data?.toList() ?? [];
      return Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: StaticLocalizedText(
                    "Upcoming Appointments",
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w500,
                    fontColor: ColorConstants.blackColor,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 15.sp,
          ),
          SizedBox(
            width: size.width,
            height: 78.sp,
            child: onGoingAppointmentsList.isNotEmpty
                ? ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: onGoingAppointmentsList.length,
                    itemBuilder: (BuildContext context, int index) {
                      var appointmentData = onGoingAppointmentsList[index];
                      return Container(
                        width: onGoingAppointmentsList.length == 1 ? size.width * 0.93 : size.width * 0.83,
                        height: double.infinity,
                        margin: onGoingAppointmentsList.length == 1
                            ? EdgeInsets.zero
                            : EdgeInsets.only(right: 10.sp),
                        padding: EdgeInsets.only(left: 15.w, right: 22.w),
                        decoration: BoxDecoration(
                            color: ColorConstants.appDarkPrimaryColor,
                            borderRadius: BorderRadius.all(Radius.circular(9.sp))),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.only(right: 5.0),
                                    child: StaticLocalizedText(
                                      appointmentData.doctor?.fullName ?? "",
                                      fontColor: Colors.white,
                                      fontSize: 18.sp,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                                CustomFilledButton(
                                  width: 65.w,
                                  height: 30.0.sp,
                                  fontSize: 12.sp,
                                  title: "Join Now",
                                  textColor: ColorConstants.whiteColor,
                                  btnColor: ColorConstants.skyBlue,
                                  fontWeight: FontWeight.w500,
                                  onPressed: () {
                                    // selectedAppointmentPatientId =
                                    //     appointmentData.patient?.id ?? appointmentData.patientId;
                                    // selectedAppointmentId = appointmentData.id;
                                    //
                                    // var roomName = 'a${appointmentData.id}d${appointmentData.doctorId}'
                                    //     'p${userType == 'user' ? userProfileId : appointmentData.patientId}';
                                    // Navigator.of(context).push(
                                    //   CupertinoPageRoute(builder: (context) {
                                    //     return VideoCallScreenUI(
                                    //       webUrl:
                                    //       '${ApiUrl.videoCallBaseUrl}$roomName?creator_id=$userProfileId',
                                    //     );
                                    //   }),
                                    // ).then((value) {
                                    //   Navigator.of(context).push(
                                    //     CupertinoPageRoute(builder: (context) {
                                    //       return VideoCallEndView();
                                    //     }),
                                    //   );
                                    // });
                                  },
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 13.sp,
                            ),
                            Row(
                              children: [
                                Expanded(
                                  flex: 4,
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.date_range,
                                        color: Colors.white,
                                        size: 12.sp,
                                      ),
                                      SizedBox(
                                        width: 6,
                                      ),
                                      StaticLocalizedText(
                                        appointmentData.date!,
                                        fontColor: Colors.white,
                                        fontSize: 12.sp,
                                      ),
                                    ],
                                  ),
                                ),
                                Expanded(
                                  flex: 6,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Icon(
                                        Icons.access_time,
                                        color: Colors.white,
                                        size: 12.sp,
                                      ),
                                      SizedBox(
                                        width: 6,
                                      ),
                                      StaticLocalizedText(
                                        appointmentData.sTime!,
                                        fontColor: Colors.white,
                                        fontSize: 12.sp,
                                      ),
                                      StaticLocalizedText(
                                        " - ",
                                        fontColor: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      StaticLocalizedText(
                                        appointmentData.eTime!,
                                        fontColor: Colors.white,
                                        fontSize: 12.sp,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  )
                : Center(
                    child: StaticLocalizedText(
                      "No upcoming appointments",
                      fontSize: 14.sp,
                      fontColor: ColorConstants.lightGray,
                    ),
                  ),
          ),
        ],
      );
    });
  }
}
