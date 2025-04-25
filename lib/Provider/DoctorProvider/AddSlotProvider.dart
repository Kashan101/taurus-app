import 'dart:collection';
import 'package:flutter/cupertino.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:taurus/Components/ShowToast/ShowToast.dart';
import 'package:taurus/Model/DoctorModel/GetDoctorSlotResponseModel.dart';
import 'package:taurus/Screen/DoctorHome/DutyRoasterScreen/DutyRoasterDetailView.dart';
import 'package:taurus/Service/AddSlotServices/AddSlotServices.dart';
import 'package:taurus/Service/AddSlotServices/GetDoctorSlotService.dart';
import 'package:taurus/Utils/HelperFunction/HelperFunction.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../Model/DoctorModel/AddSlotRequestModel.dart';
import '../../Utils/globalvariables.dart';

class AddSlotProvider extends ChangeNotifier {
  DateTime? currentFocusedDay = DateTime.now();
  GetDoctorSlotResponseModel? getDoctorSlotResponse;
  List<String> sessionsList = ['15', '30', '45'];
  TextEditingController slotPriceController = TextEditingController();

  String? selectedSession;
  DateTime? selectedFromSlotTime;
  DateTime? selectedToSlotTime;

  // List<DateTime> selectedDates = [];
  final Set<DateTime> selectedDays = LinkedHashSet<DateTime>(
    equals: isSameDay,
    hashCode: getHashCode,
  );
  final Set<DateTime> previousDays = LinkedHashSet<DateTime>(
    equals: isSameDay,
    hashCode: getHashCode,
  );
  List<DateTime> cannotRemovesTheseDates = [];
  final DateTime firstDate = DateTime.now();
  final DateTime lastDate = DateTime.now().add(const Duration(days: 30));

  bool isLoading = false;

  set setLoading(value) {
    isLoading = value;
    notifyListeners();
  }

  setDoctorSlotResponse(GetDoctorSlotResponseModel response) {
    getDoctorSlotResponse = response;
    if (getDoctorSlotResponse != null &&
        getDoctorSlotResponse!.data != null &&
        getDoctorSlotResponse!.data != [] &&
        getDoctorSlotResponse!.data!.isNotEmpty) {
      for (int i = 0; i < getDoctorSlotResponse!.data!.length; i++) {
        var slotData = getDoctorSlotResponse!.data![i];
        DateTime date = DateFormat('dd MMMM yyyy').parse(slotData.date!);
        previousDays.add(date);
        cannotRemovesTheseDates.add(date);
      }
      List<Appointments>? appointmentsList = getDoctorSlotResponse!.data!.first.appointments;
      Appointments? appointments = appointmentsList?.first;
      final timeFormat = DateFormat('hh:mm a');
      // DateTime startTime = timeFormat.parse(appointments!.sTime!);
      // DateTime endTime = timeFormat.parse(appointments.eTime!);
      // selectedFromSlotTime = timeFormat.parse(appointmentsList!.first.sTime!);
      // selectedToSlotTime = timeFormat.parse(appointmentsList.last.eTime!);

      // var sessionTime = endTime.difference(startTime);
      // selectedSessionDuration = "${sessionTime.inMinutes} mint";
    }
    notifyListeners();
  }

  bool checkDifferenceWithSession() {
    if (selectedFromSlotTime != null && selectedToSlotTime != null) {
      print("Difference in min:: ${selectedToSlotTime!.difference(selectedFromSlotTime!).inMinutes}");
      if (selectedToSlotTime!.difference(selectedFromSlotTime!).inMinutes < int.parse(selectedSession!)) {
        return true;
      } else {
        return false;
      }
    } else {
      return false;
    }
  }

  setSlotTime(BuildContext context, String? timeType, TimeOfDay value) {
    if (timeType == "from") {
      selectedFromSlotTime = DateTime.now().copyWith(hour: value.hour, minute: value.minute);
      debugPrint('Selected From:: $selectedFromSlotTime');
      selectedToSlotTime = null;
    }

    if (timeType == "to") {
      DateTime endTime = DateTime.now().copyWith(hour: value.hour, minute: value.minute);
      if (endTime.isAfter(selectedFromSlotTime!)) {
        if (HelperFunction().checkMinimumTimeDifference(selectedFromSlotTime!, endTime)) {
          selectedToSlotTime = DateTime.now().copyWith(hour: value.hour, minute: value.minute);
        } else {
          selectedToSlotTime = null;
          ShowToast().showToast(
              context, "The difference between start time and end time is less than 15 minutes",
              error: true);
        }
      } else {
        selectedToSlotTime = null;
        ShowToast().showToast(context, "Please select valid end time", error: true);
      }
    }
    notifyListeners();
  }

  setSelectSessionDuration(String value) {
    selectedSession = value;
    notifyListeners();
  }

  void onDaySelected(DateTime selectedDay, DateTime focusedDay) {
    if (previousDays.contains(selectedDay)) {
      // Move to detail page right?
    } else {
      if (selectedDays.contains(selectedDay)) {
        selectedDays.remove(selectedDay);
        notifyListeners();
      } else {
        selectedDays.add(selectedDay);
      }
    }
    notifyListeners();
  }

  addDutyRoasterSlot(BuildContext context) async {
    setLoading = true;
    var sTimeFormatted = HelperFunction().changeDateTimeFormat("HH:mm", "$selectedFromSlotTime");
    var eTimeFormatted = HelperFunction().changeDateTimeFormat("HH:mm", "$selectedToSlotTime");

    List<AppointmentsTime>? appointments = HelperFunction().generateTimeSlots(
        "${HelperFunction().changeDateTimeFormat("HH:mm", "$selectedFromSlotTime")}",
        "${HelperFunction().changeDateTimeFormat("HH:mm", "$selectedToSlotTime")}",
        int.parse(selectedSession!));
    List<DutyRoasters>? dutyRoastersList = [];

    // List<DateTime> selectedDates = selectedDays.toList();
    for (var date in selectedDays) {
      dutyRoastersList.add(DutyRoasters(
          date: HelperFunction().changeDateTimeFormat("dd MMM yyyy", "$date"), appointments: appointments));
    }

    AddDutyRoasterSlotRequestModel requestModel = AddDutyRoasterSlotRequestModel(
        createdBy: userEncryptedId,
        doctorId: userEncryptedId,
        sTime: sTimeFormatted,
        eTime: eTimeFormatted,
        session: selectedSession,
        totalFee: double.parse(slotPriceController.text),
        dutyRoasters: dutyRoastersList);

    print('RequestModel:: ${requestModel.toJson()}');

    try {
      var response = await AddSlotService().addDutyRoasterSlots(context, requestModel.toJson());
      if (response.responseData != null && response.responseData!.success!) {
        ShowToast().showToast(context, 'Duty Roaster Added Successfully');
        reset();
        await GetDoctorSlotService().callGetDoctorSlotService(context);
        Navigator.of(context).push(
          CupertinoPageRoute(builder: (context) {
            return DutyRoasterDetailView(
              dutyRoastersList: response.responseData?.data?.toList() ?? [],
            );
          }),
        );
        //Move to next page
      } else {
        ShowToast().showToast(context, 'something went wrong', error: true);
      }
    } catch (e) {
      debugPrint(e.toString());
      ShowToast().showToast(context, 'something went wrong');
    } finally {
      setLoading = false;
    }
  }

  reset() {
    selectedFromSlotTime = null;
    selectedToSlotTime = null;
    selectedSession = null;
    slotPriceController.clear();
    // selectedDates = [];
    cannotRemovesTheseDates = [];
    previousDays.clear();
    selectedDays.clear();
    notifyListeners();
  }
}

int getHashCode(DateTime key) {
  return key.day * 1000000 + key.month * 10000 + key.year;
}
