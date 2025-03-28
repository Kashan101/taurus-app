import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taurus/Utils/Constants/ColorConstants.dart';
import 'package:table_calendar/table_calendar.dart';

class CustomTableCalendarWidget extends StatelessWidget {
  final bool Function(DateTime)? selectedDayPredicate;
  final bool Function(DateTime)? enableDayPredicate;
  final bool Function(DateTime)? holidayPredicate;
  final Function(DateTime, DateTime)? onDaySelected;
  final DateTime focusedDay;
  final DateTime? rangeStartDay;
  final DateTime? rangeEndDay;
  final Decoration? todayDecoration;
  final TextStyle? todayTextStyle;
  final bool isTodayHighlighted;
  final Function(DateTime?, DateTime?, DateTime)? onRangeSelected;

  const CustomTableCalendarWidget(
      {super.key,
      this.selectedDayPredicate,
      this.onDaySelected,
      required this.focusedDay,
      this.rangeStartDay,
      this.rangeEndDay,
      this.onRangeSelected,
      this.enableDayPredicate,
      this.holidayPredicate,
      this.todayDecoration,
      this.todayTextStyle,
      this.isTodayHighlighted = true});

  @override
  Widget build(BuildContext context) {
    return Container(
      // height: 280.sp,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(color: ColorConstants.blackColor.withOpacity(0.37))),
      child: TableCalendar(
        availableGestures: AvailableGestures.horizontalSwipe,
        firstDay: DateTime.now(),
        lastDay: DateTime.utc(2100, 12, 31),
        rowHeight: 40.sp,
        daysOfWeekHeight: 26.sp,
        onDaySelected: onDaySelected,
        focusedDay: focusedDay,
        currentDay: focusedDay,
        calendarStyle: CalendarStyle(
          isTodayHighlighted: isTodayHighlighted,
          defaultTextStyle: TextStyle(color: Colors.black, fontSize: 15.sp, fontWeight: FontWeight.w400),
          weekendTextStyle: TextStyle(color: Colors.black, fontSize: 15.sp),
          todayTextStyle: todayTextStyle ?? TextStyle(color: const Color(0xFFFAFAFA), fontSize: 16.0),
          todayDecoration: todayDecoration ??
              const BoxDecoration(
                color: ColorConstants.appPrimaryColor,
                shape: BoxShape.circle,
              ),
          selectedDecoration: const BoxDecoration(
            color: ColorConstants.appPrimaryColor,
            shape: BoxShape.circle,
          ),
          // disabledDecoration: BoxDecoration(
          //   color: ColorConstants.appLightPrimaryColor,
          //   shape: BoxShape.circle,
          // ),
          // holidayDecoration: BoxDecoration(
          //   color: ColorConstants.appLightPrimaryColor,
          //   shape: BoxShape.circle,
          // ),
          outsideDaysVisible: false,
          markerDecoration: BoxDecoration(
            color: ColorConstants.appPrimaryColor,
            shape: BoxShape.circle,
          ),
        ),
        headerStyle: HeaderStyle(
          headerMargin: EdgeInsets.zero,
          headerPadding: EdgeInsets.zero,
          formatButtonVisible: false,
          titleCentered: true,
          titleTextStyle: TextStyle(color: Colors.white, fontSize: 16.sp, fontWeight: FontWeight.w500),
          leftChevronIcon: const Icon(
            Icons.chevron_left,
            color: Colors.white,
          ),
          rightChevronIcon: const Icon(
            Icons.chevron_right,
            color: Colors.white,
          ),
          decoration: BoxDecoration(
            color: ColorConstants.appPrimaryColor,
            // borderRadius: BorderRadius.circular(10.0),
          ),
        ),
        daysOfWeekStyle: const DaysOfWeekStyle(
          weekdayStyle: TextStyle(color: Colors.black),
          weekendStyle: TextStyle(color: Colors.black),
        ),
        selectedDayPredicate: selectedDayPredicate,
        startingDayOfWeek: StartingDayOfWeek.monday,
        enabledDayPredicate: enableDayPredicate,
        holidayPredicate: holidayPredicate,

        /// multipleDates
        rangeStartDay: rangeStartDay,
        rangeEndDay: rangeEndDay,
        onRangeSelected: onRangeSelected,
      ),
    );
  }
}
