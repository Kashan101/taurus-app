import 'package:chips_choice/chips_choice.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taurus/Components/CustomAppBarWidget/CustomAppBarWidget.dart';
import 'package:taurus/Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import 'package:intl/intl.dart';
import '../../../Components/Text/StaticLocalizeText.dart';
import '../../../Model/DoctorModel/AddSlotResponseModel.dart';
import '../../../Utils/Constants/ColorConstants.dart';
import '../../../Utils/HelperFunction/AppointmentStatus.dart';

class DutyRoasterDetailView extends StatefulWidget {
  final List<DutyRoasterData>? dutyRoastersList;

  const DutyRoasterDetailView({super.key, this.dutyRoastersList});

  @override
  State<DutyRoasterDetailView> createState() => _DutyRoasterDetailViewState();
}

class _DutyRoasterDetailViewState extends State<DutyRoasterDetailView> {
  int selected = 0;
  String? fromTime;
  String? toTime;
  String? session;
  List<Appointments>? appointmentsList = [];

  setData(List<Appointments>? appointments) {
    setState(() {
      fromTime = appointments?.first.sTime;
      toTime = appointments?.last.eTime;
      session = getTimeDifferenceInMinutes(appointments?.first.sTime, appointments?.first.eTime);
      appointmentsList = appointments;
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    setData(widget.dutyRoastersList?[0].appointments);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return CustomBackgroundLayer(
        child: Scaffold(
      backgroundColor: Colors.transparent,
      appBar: CustomAppBarWidget(title: 'Duty Roaster', showBackButton: true),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: ListView(
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            StaticLocalizedText(
              "Time",
              textAlign: TextAlign.start,
              fontSize: 15.sp,
              fontWeight: FontWeight.w400,
              fontColor: ColorConstants.lightGray,
            ),
            SizedBox(
              height: 8.sp,
            ),
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: Padding(
                        padding: const EdgeInsets.only(right: 6.0),
                        child: Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(Radius.circular(12.r)),
                              border: Border.all(color: ColorConstants.appPrimaryColor.withOpacity(0.16))),
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 29.w, vertical: 18.sp),
                              child: StaticLocalizedText(
                                fromTime ?? "From",
                                fontSize: 15.sp,
                                fontWeight: FontWeight.w400,
                                fontColor: ColorConstants.lightGray,
                              ),
                            ),
                          ),
                        )),
                  ),
                  Expanded(
                    child: Padding(
                        padding: const EdgeInsets.only(left: 4.0),
                        child: Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(Radius.circular(12.r)),
                              border: Border.all(color: ColorConstants.appPrimaryColor.withOpacity(0.16))),
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 29.w, vertical: 18.sp),
                              child: StaticLocalizedText(
                                toTime ?? "To",
                                fontSize: 15.sp,
                                fontWeight: FontWeight.w400,
                                fontColor: ColorConstants.lightGray,
                              ),
                            ),
                          ),
                        )),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16.sp),
            StaticLocalizedText(
              "Session",
              textAlign: TextAlign.start,
              fontSize: 15.sp,
              fontWeight: FontWeight.w400,
              fontColor: ColorConstants.lightGray,
            ),
            SizedBox(
              height: 8.sp,
            ),
            Container(
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(12.r)),
                  border: Border.all(color: ColorConstants.appPrimaryColor.withOpacity(0.16))),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 29.w, vertical: 18.sp),
                  child: StaticLocalizedText(
                    session ?? "session",
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w400,
                    fontColor: ColorConstants.lightGray,
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 14.sp,
            ),
            StaticLocalizedText(
              "Select a date",
              textAlign: TextAlign.start,
              fontSize: 15.sp,
              fontWeight: FontWeight.w400,
              fontColor: ColorConstants.lightGray,
            ),
            SizedBox(
              height: 17.sp,
            ),
            SizedBox(
              height: 36.sp,
              child: ListView.builder(
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  itemCount: widget.dutyRoastersList?.length,
                  itemBuilder: (context, index) {
                    var dutyRoasterData = widget.dutyRoastersList?[index];
                    return InkWell(
                      onTap: () {
                        setState(() {
                          selected = index;
                          setData(dutyRoasterData.appointments);
                        });
                      },
                      child: Container(
                        height: 36.sp,
                        margin: EdgeInsets.only(right: 8.w),
                        padding: EdgeInsets.symmetric(horizontal: 18.w),
                        decoration: BoxDecoration(
                            color: selected == index ? ColorConstants.appPrimaryColor : Colors.transparent,
                            borderRadius: BorderRadius.circular(25.r),
                            border: selected == index ? null : Border.all(color: ColorConstants.lightGray)),
                        child: Center(
                          child: StaticLocalizedText(
                            formatDate(dutyRoasterData!.date!),
                            textAlign: TextAlign.start,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            fontColor:
                                selected == index ? ColorConstants.whiteColor : ColorConstants.lightGray,
                          ),
                        ),
                      ),
                    );
                  }),
            ),
            SizedBox(
              height: 27.sp,
            ),
            appointmentsList!.isNotEmpty
                ? StaticLocalizedText(
                    "Scheduled",
                    textAlign: TextAlign.start,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w400,
                    fontColor: ColorConstants.lightGray,
                  )
                : SizedBox(),
            SizedBox(
              height: 17.sp,
            ),
            appointmentsList!.isNotEmpty
                ? ChipsChoice.single(
                    padding: EdgeInsets.symmetric(horizontal: 0, vertical: 9.sp),
                    wrapped: true,
                    spacing: 7.w,
                    runSpacing: 12.sp,
                    choiceItems: C2Choice.listFrom<String, Appointments>(
                      source: appointmentsList!,
                      value: (i, v) => v.id.toString(),
                      label: (i, v) => v.sTime!,
                    ),
                    value: true,
                    onChanged: (val) {},
                    choiceBuilder: (context, index) {
                      var appointmentSlot = appointmentsList![index];
                      return Container(
                        height: 43.sp,
                        decoration: BoxDecoration(
                            color: appointmentSlot.status == AppointmentStatus.Booked.name
                                ? Colors.red
                                : Color(0xff6cdc37),
                            borderRadius: BorderRadius.circular(12.r)),
                        child: Align(
                          widthFactor: 1,
                          alignment: Alignment.center,
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 13.w),
                            child: StaticLocalizedText(
                              '${appointmentSlot.sTime}',
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w400,
                              fontColor: ColorConstants.whiteColor,
                              letterSpacing: -0.3,
                            ),
                          ),
                        ),
                      );
                    },
                  )
                : SizedBox()
          ],
        ),
      ),
    ));
  }

  String formatDate(String date) {
    // Parse the input date string into a DateTime object
    DateTime dateTime = DateFormat('dd MMMM yyyy').parse(date);

    // Format the DateTime object to the desired format
    String formattedDate = DateFormat('dd MMM').format(dateTime);

    return formattedDate;
  }

  String getTimeDifferenceInMinutes(String? startTime, String? endTime) {
    // Define the time format
    // DateFormat format = DateFormat.jm(); // 'jm' pattern corresponds to "09:00 PM"

    // Parse the time strings into DateTime objects
    DateTime startDateTime = DateFormat("h:mm a").parse(startTime!);
    DateTime endDateTime = DateFormat("h:mm a").parse(endTime!);

    // Calculate the difference in minutes
    int differenceInMinutes = endDateTime.difference(startDateTime).inMinutes;

    return differenceInMinutes.toString();
  }
}
