import 'dart:collection';

import 'package:collection/collection.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_date_pickers/flutter_date_pickers.dart' as dp;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/AppLoader/ShowLoaderLayer.dart';
import 'package:taurus/Components/Buttons/CustomFillButton.dart';
import 'package:taurus/Components/CustomAppBarWidget/CustomAppBarWidget.dart';
import 'package:taurus/Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import 'package:taurus/Components/CustomOutlineTextField/CustomOutlineTextField.dart';
import 'package:taurus/Components/ShowToast/ShowToast.dart';
import 'package:taurus/Components/TableCalenderWidget/CustomTableCalenderWidget.dart';
import 'package:taurus/Provider/BottomNavigationProvider/BottomNavigationProvider.dart';
import 'package:taurus/Provider/DoctorProvider/AddSlotProvider.dart';
import 'package:taurus/Provider/LoadingProvider/LoadingProvider.dart';
import 'package:taurus/Service/AddSlotServices/AddSlotServices.dart';
import 'package:taurus/Service/AddSlotServices/GetDoctorSlotService.dart';
import 'package:taurus/Utils/HelperFunction/HelperFunction.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../Components/SideMenu/doctor_side_menu.dart';
import '../../../Components/Text/StaticLocalizeText.dart';
import '../../../Utils/Constants/AssetsConstants.dart';
import '../../../Utils/Constants/ColorConstants.dart';
import '../../../Utils/Constants/RouteConstants.dart';

class AddDutyRoaster extends StatefulWidget {
  const AddDutyRoaster({super.key, required this.title});

  final Object title;

  @override
  State<AddDutyRoaster> createState() => _AddDutyRoasterState();
}

class _AddDutyRoasterState extends State<AddDutyRoaster> {
  late final Object title;

  @override
  initState() {
    super.initState();
    title = widget.title;
  }

  Future<void> _selectTime(BuildContext context, String fromOrTo) async {
    var addSlotProvider = Provider.of<AddSlotProvider>(context, listen: false);
    final TimeOfDay? picked_s = await showTimePicker(
        context: context,
        initialTime: addSlotProvider.selectedFromSlotTime != null && fromOrTo == 'from'
            ? TimeOfDay(
                hour: addSlotProvider.selectedFromSlotTime!.hour,
                minute: addSlotProvider.selectedFromSlotTime!.minute)
            : addSlotProvider.selectedToSlotTime != null && fromOrTo == 'to'
                ? TimeOfDay(
                    hour: addSlotProvider.selectedToSlotTime!.hour,
                    minute: addSlotProvider.selectedToSlotTime!.minute)
                : TimeOfDay.now(),
        builder: (BuildContext context, Widget? child) {
          return MediaQuery(
            data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false),
            child: child!,
          );
        });
    if (picked_s != null) {
      addSlotProvider.setSlotTime(context, fromOrTo, picked_s);
      if (fromOrTo == 'from') {}
    }
  }

  @override
  Widget build(BuildContext context) {
    return CustomBackgroundLayer(
      child: Consumer3<AddSlotProvider, LoadingProvider, BottomNavigationProvider>(
          builder: (context, addSlotProvider, loadingProvider, bottomNavigationProvider, _) {
        return Scaffold(
            drawer: const DoctorSideMenu(),
            backgroundColor: Colors.transparent,
            appBar: CustomAppBarWidget(
              title: 'Working Hours',
              showActions: true,
              // onNotificationPressed: () {
              //   Navigator.of(context)
              //       .pushNamedAndRemoveUntil(RouteConstant.notificationsUI, (route) => true, arguments: title);
              // }
            ),
            body: ShowLoaderLayer(
              startLoading: loadingProvider.isLoading,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Expanded(
                        child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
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
                                      child: InkWell(
                                        onTap: () {
                                          _selectTime(context, "from");
                                        },
                                        child: Container(
                                          decoration: BoxDecoration(
                                              borderRadius: BorderRadius.all(Radius.circular(12.r)),
                                              border: Border.all(
                                                  color: ColorConstants.appPrimaryColor.withOpacity(0.16))),
                                          child: Align(
                                            alignment: Alignment.centerLeft,
                                            child: Padding(
                                              padding:
                                                  EdgeInsets.symmetric(horizontal: 29.w, vertical: 18.sp),
                                              child: StaticLocalizedText(
                                                addSlotProvider.selectedFromSlotTime != null
                                                    ? HelperFunction().changeDateTimeFormat(
                                                        "hh:mm a", "${addSlotProvider.selectedFromSlotTime!}")
                                                    : "From",
                                                fontSize: 15.sp,
                                                fontWeight: FontWeight.w400,
                                                fontColor: ColorConstants.lightGray,
                                              ),
                                            ),
                                          ),
                                        ),
                                      )),
                                ),
                                Expanded(
                                  child: Padding(
                                      padding: const EdgeInsets.only(left: 4.0),
                                      child: InkWell(
                                        onTap: () {
                                          _selectTime(context, "to");
                                        },
                                        child: Container(
                                          decoration: BoxDecoration(
                                              borderRadius: BorderRadius.all(Radius.circular(12.r)),
                                              border: Border.all(
                                                  color: ColorConstants.appPrimaryColor.withOpacity(0.16))),
                                          child: Align(
                                            alignment: Alignment.centerLeft,
                                            child: Padding(
                                              padding:
                                                  EdgeInsets.symmetric(horizontal: 29.w, vertical: 18.sp),
                                              child: StaticLocalizedText(
                                                addSlotProvider.selectedToSlotTime != null
                                                    ? HelperFunction().changeDateTimeFormat(
                                                        "hh:mm a",
                                                        "${addSlotProvider.selectedToSlotTime!}",
                                                      )
                                                    : "To",
                                                fontSize: 15.sp,
                                                fontWeight: FontWeight.w400,
                                                fontColor: ColorConstants.lightGray,
                                              ),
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
                          DropdownButtonFormField(
                            hint: Padding(
                              padding: const EdgeInsets.only(left: 8.0),
                              child: StaticLocalizedText(
                                "Select Session",
                                fontSize: 15.sp,
                                fontWeight: FontWeight.w400,
                                fontColor: ColorConstants.lightGray,
                              ),
                            ),
                            icon: const Padding(
                              padding: EdgeInsets.only(right: 8.0),
                              child: Icon(
                                Icons.keyboard_arrow_down,
                                color: ColorConstants.lightGray,
                              ),
                            ),
                            padding: EdgeInsets.zero,
                            decoration: InputDecoration(
                              contentPadding: EdgeInsets.all(12.sp),
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: ColorConstants.appPrimaryColor.withOpacity(0.16),
                                ),
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: ColorConstants.textFieldBorderColor),
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                            ),
                            dropdownColor: ColorConstants.whiteColor,
                            value: addSlotProvider.selectedSession,
                            items: addSlotProvider.sessionsList.map((value) {
                              return DropdownMenuItem(
                                  value: value,
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 8.0),
                                    child: StaticLocalizedText(
                                      value,
                                      fontColor: ColorConstants.lightGray,
                                      fontSize: 15.sp,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ));
                            }).toList(),
                            onChanged: (value) {
                              addSlotProvider.setSelectSessionDuration(value!);
                            },
                          ),
                          SizedBox(
                            height: 8.sp,
                          ),
                          StaticLocalizedText(
                            "Price",
                            textAlign: TextAlign.start,
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w400,
                            fontColor: ColorConstants.lightGray,
                          ),
                          SizedBox(
                            height: 8.sp,
                          ),
                          CustomOutlineTextFormField(
                            hintText: "Price per slot",
                            keyboardType: TextInputType.number,
                            controller: addSlotProvider.slotPriceController,
                          ),

                          SizedBox(
                            height: 23.sp,
                          ),
                          StaticLocalizedText(
                            "Select Day and Date",
                            textAlign: TextAlign.start,
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w500,
                          ),
                          const SizedBox(
                            height: 8.0,
                          ),
                          // addSlotProvider.selectedFromSlotTime != null &&
                          //         addSlotProvider.selectedToSlotTime != null &&
                          //         (addSlotProvider.selectedSession != null)
                          //     ?
                          CustomTableCalendarWidget(
                              focusedDay: addSlotProvider.selectedDays.isNotEmpty
                                  ? addSlotProvider.selectedDays.first
                                  : addSlotProvider.currentFocusedDay!,
                              onDaySelected: addSlotProvider.onDaySelected,
                              selectedDayPredicate: (day) {
                                return addSlotProvider.selectedDays.contains(day);
                              },
                              holidayPredicate: (day) {
                                return addSlotProvider.previousDays.contains(day);
                              },
                              todayDecoration:
                                  addSlotProvider.previousDays.contains(addSlotProvider.currentFocusedDay)
                                      ? const BoxDecoration(
                                          border: Border.fromBorderSide(
                                              BorderSide(color: Color(0xFF9FA8DA), width: 1.4)),
                                          shape: BoxShape.circle)
                                      : null,
                              todayTextStyle:
                                  addSlotProvider.previousDays.contains(addSlotProvider.currentFocusedDay)
                                      ? const TextStyle(color: Color(0xFF5C6BC0))
                                      : null)
                          // : Center(
                          //     child: Padding(
                          //       padding: const EdgeInsets.all(20),
                          //       child: StaticLocalizedText(
                          //         textAlign: TextAlign.center,
                          //         "Please select available time and duration session",
                          //         fontColor: ColorConstants.lightGray,
                          //         fontSize: 12.sp,
                          //         maxLines: 2,
                          //       ),
                          //     ),
                          //   ),
                        ],
                      ),
                    )),
                    addSlotProvider.isLoading
                        ? CupertinoActivityIndicator()
                        : CustomFilledButton(
                            title: "Add Schedule",
                            btnColor: ColorConstants.appPrimaryColor,
                            fontWeight: FontWeight.w700,
                            onPressed: () {
                              if (addSlotProvider.selectedFromSlotTime != null &&
                                  addSlotProvider.selectedToSlotTime != null &&
                                  addSlotProvider.selectedDays.toList().isNotEmpty &&
                                  (addSlotProvider.selectedSession != null &&
                                      addSlotProvider.slotPriceController.text.isNotEmpty)) {
                                if (addSlotProvider.checkDifferenceWithSession()) {
                                  ShowToast()
                                      .showToast(context, 'Time difference should be greater than session');
                                } else {
                                  addSlotProvider.addDutyRoasterSlot(context);
                                }
                              } else {
                                ShowToast().showToast(context,
                                    "Make sure you have added time, session, slot price and select day and date.");
                              }
                            },
                          ),
                  ],
                ),
              ),
            ));
      }),
    );
  }
}
