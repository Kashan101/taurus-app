import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Provider/AppointmentProvider/AppointmentProvider.dart';
import 'package:taurus/Screen/CalendarScreens/CalendarLogDetailView.dart';
import 'package:taurus/Utils/Constants/ColorConstants.dart';
import 'package:table_calendar/table_calendar.dart';

class CalendarViewUI extends StatefulWidget {
  const CalendarViewUI({super.key});

  @override
  State<CalendarViewUI> createState() => _CalendarViewUIState();
}

class _CalendarViewUIState extends State<CalendarViewUI> {
  @override
  void initState() {
    // TODO: implement initState
    Future.delayed(Duration.zero, () {
      context.read<AppointmentProvider>().fetchAppointmentDates();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppointmentProvider>(builder: (context, appointmentProvider, child) {
      return ListView.builder(
        itemCount: 12, // number of months to show
        itemBuilder: (context, index) {
          final dateNow = DateTime.now();
          final firstDay = DateTime(dateNow.year, dateNow.month + index, 1);
          final lastDay = DateTime(dateNow.year, dateNow.month + index + 1, 0);

          return TableCalendar(
            calendarStyle: CalendarStyle(
              isTodayHighlighted: false,
              defaultTextStyle: GoogleFonts.rubik(
                textStyle: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    letterSpacing: -0.3,
                    color: ColorConstants.lightGray),
              ),
              selectedTextStyle: GoogleFonts.rubik(
                textStyle: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    letterSpacing: -0.3,
                    color: ColorConstants.whiteColor),
              ),
              selectedDecoration:
                  BoxDecoration(color: ColorConstants.appPrimaryColor, shape: BoxShape.circle),
              rowDecoration: BoxDecoration(
                  border: Border(bottom: BorderSide(color: ColorConstants.blackColor.withOpacity(0.06)))),
            ),
            headerStyle: HeaderStyle(
              titleTextStyle: GoogleFonts.rubik(
                textStyle: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w500,
                    letterSpacing: -0.3,
                    color: ColorConstants.appPrimaryColor),
              ),
              headerPadding: EdgeInsets.symmetric(horizontal: 25.w, vertical: 28.sp),
              formatButtonVisible: false,
              leftChevronVisible: false,
              rightChevronVisible: false,
            ),
            availableGestures: AvailableGestures.none,
            firstDay: firstDay,
            lastDay: lastDay,
            focusedDay: firstDay,
            selectedDayPredicate: (day) => appointmentProvider.selectedDays.contains(day),
            onDaySelected: (selectedDay, focusedDay) {
              if (appointmentProvider.selectedDays.contains(selectedDay)) {
                Navigator.of(context).push(
                  CupertinoPageRoute(builder: (context) {
                    return CalendarLogDetailView(
                      monthName: DateFormat.MMMM().format(selectedDay),
                      selectedDate: DateFormat.MMMMEEEEd().format(selectedDay),
                      appointments: appointmentProvider.bookedAppointmentResponse?.data
                              ?.where((element) =>
                                  DateFormat("dd MMM yyyy").parse(element.date!).day == selectedDay.day)
                              .toList() ??
                          [],
                    );
                  }),
                );
              }
            },
            // holidayPredicate: (day) => appointmentProvider.selectedDays.contains(day),
            startingDayOfWeek: StartingDayOfWeek.monday,
            rowHeight: 76.sp,
            daysOfWeekHeight: 30.sp,
            daysOfWeekStyle: DaysOfWeekStyle(
              dowTextFormatter: (date, locale) => DateFormat.E(locale).format(date).characters.first,
              decoration: BoxDecoration(
                  border: Border(bottom: BorderSide(color: ColorConstants.blackColor.withOpacity(0.06)))),
              weekdayStyle: GoogleFonts.rubik(
                textStyle: TextStyle(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.3,
                    color: ColorConstants.appPrimaryColor),
              ),
              weekendStyle: GoogleFonts.rubik(
                textStyle: TextStyle(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.3,
                    color: ColorConstants.appPrimaryColor),
              ),
            ),
          );
        },
      );
    });
  }
}
