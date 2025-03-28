import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taurus/Components/Buttons/CustomFillButton.dart';
import 'package:taurus/Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import 'package:taurus/Components/Text/StaticLocalizeText.dart';
import 'package:taurus/Screen/DoctorHome/DoctorFeedbackDialogUI.dart';
import 'package:taurus/Utils/Constants/ColorConstants.dart';
import 'package:taurus/Utils/globalvariables.dart';

import '../../../Utils/Constants/RouteConstants.dart';
import '../Prescriptions/AddPrescriptionViewUI.dart';

class VideoCallEndView extends StatefulWidget {
  const VideoCallEndView({super.key});

  @override
  State<VideoCallEndView> createState() => _JistiMeetEndViewState();
}

class _JistiMeetEndViewState extends State<VideoCallEndView> {
  @override
  Widget build(BuildContext context) {
    return CustomBackgroundLayer(
        child: Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Spacer(),
            CircleAvatar(
              radius: 86.r,
              backgroundColor: ColorConstants.appPrimaryColor,
              child: Icon(
                Icons.watch_later,
                color: ColorConstants.whiteColor,
                size: 104.sp,
              ),
            ),
            SizedBox(
              height: 35.sp,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 59.w),
              child: StaticLocalizedText(
                'The Consultation Session has been Ended.',
                fontSize: 18.sp,
                fontWeight: FontWeight.w700,
                textAlign: TextAlign.center,
              ),
            ),
            Spacer(),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 43.sp),
              child: Row(
                children: [
                  CustomFilledButton(
                    width: 160.w,
                    title: 'Back to home',
                    fontWeight: FontWeight.w300,
                    borderRadius: BorderRadius.circular(12.r),
                    borderColor: ColorConstants.textFieldBorderColor,
                    btnColor: ColorConstants.whiteColor,
                    textColor: ColorConstants.blackColor,
                    onPressed: () {
                      Navigator.of(context)
                          .pushNamedAndRemoveUntil(RouteConstant.initialRoute, (route) => true);
                    },
                  ),
                  Spacer(),
                  CustomFilledButton(
                    width: 160.w,
                    title: userType == 'doctor' ? 'Add Prescription' : 'Add reviews',
                    fontWeight: FontWeight.w300,
                    borderRadius: BorderRadius.circular(12.r),
                    borderColor: ColorConstants.textFieldBorderColor,
                    onPressed: () {
                      if (userType == 'doctor') {
                        Navigator.of(context).push(CupertinoPageRoute(builder: (context) {
                          return AddPrescriptionViewUI(
                            patientId: selectedAppointmentPatientId,
                            appointmentId: selectedAppointmentId,
                          );
                        }));
                      } else {
                        showDialog(
                            context: context,
                            builder: (context) {
                              return DoctorFeedbackDialogUI(
                                doctorId: selectedAppointmentDoctorId,
                              );
                            });
                      }
                    },
                  )
                ],
              ),
            )
          ],
        ),
      ),
    ));
  }
}
