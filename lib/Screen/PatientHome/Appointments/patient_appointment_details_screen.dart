import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:radio_group_v2/radio_group_v2.dart';
import 'package:taurus/Components/AppNetworkImage/AppNetworkImage.dart';
import 'package:taurus/Components/CustomAppBarWidget/CustomAppBarWidget.dart';
import 'package:taurus/Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import 'package:taurus/Model/AppointmentModel/AppointmentResponseModel.dart';
import 'package:taurus/Provider/AppointmentProvider/AppointmentProvider.dart';

import '../../../Components/Text/StaticLocalizeText.dart';
import '../../../Utils/Constants/ColorConstants.dart';

class PatientAppointmentDetailsScreen extends StatefulWidget {
  var data;

  PatientAppointmentDetailsScreen({this.data});

  @override
  State<PatientAppointmentDetailsScreen> createState() => _PatientAppointmentDetailsScreenState();
}

class _PatientAppointmentDetailsScreenState extends State<PatientAppointmentDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Consumer<AppointmentProvider>(builder: (context, appointmentProvider, _) {
      var appointmentResponse = widget.data["comeFrom"] == "upcoming"
          ? appointmentProvider.bookedAppointmentResponse
          : widget.data["comeFrom"] == "complete"
              ? appointmentProvider.appointmentCompleteResponse
              : appointmentProvider.appointmentCancelResponse;
      AppointmentData? appointmentData = appointmentResponse != null &&
              appointmentResponse.data != null &&
              appointmentResponse.data != [] &&
              appointmentResponse.data!.isNotEmpty
          ? appointmentResponse.data!.where((element) => element.id == widget.data["appointmentId"]).first
          : null;
      return CustomBackgroundLayer(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: CustomAppBarWidget(title: 'Appointment Detail', showBackButton: true),
          body: Padding(
            padding: EdgeInsets.fromLTRB(20.w, 10.sp, 20.w, 16.0),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Card(
                            semanticContainer: true,
                            clipBehavior: Clip.antiAliasWithSaveLayer,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                            color: Colors.white,
                            shadowColor: Colors.white,
                            elevation: 5,
                            child: Stack(
                              alignment: Alignment.center,
                              children: <Widget>[
                                appNetworkImage(
                                    appointmentData?.doctor?.file?.path, 128.38.w, 116.67.sp, BoxFit.cover),
                              ],
                            ),
                          ),
                          SizedBox(
                            width: 18.62.w,
                          ),
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                StaticLocalizedText(
                                  appointmentData?.doctor?.fullName ?? 'Doctor',
                                  fontWeight: FontWeight.w500,
                                  fontSize: 19.sp,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Padding(
                                  padding: EdgeInsets.only(top: 8.sp),
                                  child: Align(
                                    alignment: Alignment.topLeft,
                                    child: RatingBar.builder(
                                      ignoreGestures: true,
                                      initialRating: double.parse(appointmentData?.doctor?.rating ?? "0.0"),
                                      minRating: 1,
                                      direction: Axis.horizontal,
                                      allowHalfRating: true,
                                      itemCount: 5,
                                      itemSize: 16.0,
                                      itemPadding: EdgeInsets.only(right: 8.0),
                                      itemBuilder: (context, _) => Icon(
                                        Icons.star_rate,
                                        color: Colors.amber,
                                      ),
                                      onRatingUpdate: (rating) {
                                        print(rating);
                                      },
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(top: 4.0),
                                  child: StaticLocalizedText(
                                    fontSize: 10.0,
                                    appointmentData?.doctor?.specializations?.first.title ?? 'Specialization',
                                    fontColor: ColorConstants.appLightPrimaryColor,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(top: 8.0),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      StaticLocalizedText(
                                        appointmentData!.date!.split(" ").take(2).join(" "),
                                        fontWeight: FontWeight.w300,
                                        fontSize: 10.sp,
                                      ),
                                      StaticLocalizedText(
                                        " ${appointmentData.sTime!}-${appointmentData.eTime!}",
                                        fontColor: ColorConstants.redLight,
                                        fontWeight: FontWeight.w300,
                                        fontSize: 10.sp,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    ],
                  ),
                  Divider(
                    height: 26.sp,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: StaticLocalizedText(
                      "Scheduled Appointment",
                      fontWeight: FontWeight.w600,
                      fontColor: ColorConstants.blackColor,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: StaticLocalizedText(
                            "Date :",
                            fontWeight: FontWeight.w600,
                            fontSize: 14.sp,
                            fontColor: ColorConstants.appLightPrimaryColor,
                          ),
                        ),
                        Expanded(
                          child: StaticLocalizedText(
                            appointmentData.date!,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                            fontColor: ColorConstants.lightGray,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: StaticLocalizedText(
                            "Time :",
                            fontWeight: FontWeight.w600,
                            fontSize: 14.sp,
                            fontColor: ColorConstants.appLightPrimaryColor,
                          ),
                        ),
                        Expanded(
                          child: StaticLocalizedText(
                            appointmentData.sTime!,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                            fontColor: ColorConstants.lightGray,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: StaticLocalizedText(
                            "Booking For :",
                            fontWeight: FontWeight.w600,
                            fontSize: 14.sp,
                            fontColor: ColorConstants.appLightPrimaryColor,
                          ),
                        ),
                        Expanded(
                          child: StaticLocalizedText(
                            "Self",
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                            fontColor: ColorConstants.lightGray,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Divider(),
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: StaticLocalizedText(
                      "Patient Information",
                      fontWeight: FontWeight.w600,
                      fontSize: 16.sp,
                      fontColor: ColorConstants.blackColor,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: StaticLocalizedText(
                            "Name :",
                            fontWeight: FontWeight.w600,
                            fontSize: 14.sp,
                            fontColor: ColorConstants.appLightPrimaryColor,
                          ),
                        ),
                        Expanded(
                          child: StaticLocalizedText(
                            appointmentData.patient!.fullName!,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                            fontColor: ColorConstants.lightGray,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: StaticLocalizedText(
                            "Gender :",
                            fontWeight: FontWeight.w600,
                            fontSize: 14.sp,
                            fontColor: ColorConstants.appLightPrimaryColor,
                          ),
                        ),
                        Expanded(
                          child: StaticLocalizedText(
                            appointmentData.patient?.gender ?? '-',
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                            fontColor: ColorConstants.lightGray,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: StaticLocalizedText(
                            "Age :",
                            fontWeight: FontWeight.w600,
                            fontSize: 14.sp,
                            fontColor: ColorConstants.appLightPrimaryColor,
                          ),
                        ),
                        Expanded(
                          child: StaticLocalizedText(
                            "${appointmentData.patient?.age ?? '0'} Years",
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                            fontColor: ColorConstants.lightGray,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Divider(),
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: StaticLocalizedText(
                      "Allergic",
                      fontWeight: FontWeight.w600,
                      fontSize: 16.sp,
                      fontColor: ColorConstants.blackColor,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 16.0),
                    child: StaticLocalizedText(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w400,
                      fontColor: ColorConstants.lightGray,
                      "N/A",
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}
