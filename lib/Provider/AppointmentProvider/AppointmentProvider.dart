import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/ShowToast/ShowToast.dart';
import 'package:taurus/Model/AppointmentModel/AppointmentResponseModel.dart';
import 'package:taurus/Model/AppointmentModel/BookAppointmentRequestModel.dart';
import 'package:taurus/Provider/HouseholdProvider/houselholdProvider.dart';
import 'package:taurus/Provider/PatientsProvider/PatientsProvider.dart';
import 'package:taurus/Screen/CHWHome/BookAvailableDoctorScreen/AppointmentSuccessfulDialog.dart';
import 'package:taurus/Service/AppointmentService/AppointmentService.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../Model/AppointmentModel/DoctorOngoingAppointmentsResponseModel.dart';
import '../DoctorProvider/AddSlotProvider.dart';
import '../VisitsProvider/visitsProvider.dart';

class AppointmentProvider extends ChangeNotifier {
  DoctorOngoingAppointmentsResponseModel? _ongoingAppointmentsResponseModel;

  DoctorOngoingAppointmentsResponseModel? get doctorOngoingAppointmentsResponseModel =>
      _ongoingAppointmentsResponseModel;
  AppointmentResponseModel? bookedAppointmentResponse;
  AppointmentResponseModel? ongoingAppointmentResponse;
  List<AppointmentData>? appointmentSlotsResponse = [];
  AppointmentResponseModel? appointmentCompleteResponse;
  AppointmentResponseModel? appointmentCancelResponse;
  AppointmentResponseModel? recentSessionsResponse;
  CardFieldInputDetails? cardDetails;
  // List<AppointmentData>? sortedAppointmentsSlots = [];
  bool isLoading = false;
  bool isBooking = false;
  bool isFromVisit = false;

  dynamic totalFee;


  setAppointmentFee(dynamic value) {
    totalFee = value;
    print(value);
    notifyListeners();
  }

  setAppointmentResponse(AppointmentResponseModel response,
      {bool appointmentSlots = false,
      bool getCompleteAppointment = false,
      bool getCancelAppointment = false,
      bool getRecentSessions = false,
      bool isOngoingAppointments = false}) {
    if (appointmentSlots) {
      appointmentSlotsResponse = response.data;
      appointmentSlotsResponse?.sort((a, b) => a.id!.compareTo(b.id!));
    } else if (getCompleteAppointment) {
      appointmentCompleteResponse = response;
    } else if (getRecentSessions) {
      recentSessionsResponse = response;
    } else if (getCancelAppointment) {
      appointmentCancelResponse = response;
    } else if (isOngoingAppointments) {
      ongoingAppointmentResponse = response;
    } else {
      bookedAppointmentResponse = response;
    }

    notifyListeners();
  }

  // set setOngoingAppointmentsResponse(DoctorOngoingAppointmentsResponseModel responseModel){
  //   _ongoingAppointmentsResponseModel = responseModel;
  //   notifyListeners();
  // }

  setLoading(bool value) {
    isLoading = value;
    notifyListeners();
  }

  set setBooking(bool value) {
    isBooking = value;
    notifyListeners();
  }

  set setIsFromVisit(bool value) {
    isFromVisit = value;
    notifyListeners();
  }

  int? selectedAppointmentId;

  set setAppointmentId(value) {
    selectedAppointmentId = value;
    notifyListeners();
  }

  bookAppointmentWithVisit(BuildContext context,
      {required int doctorId, required int patientId, required String status}) async {
    setBooking = true;
    var visitsProvider = context.read<VisitsProvider>();
    var houseHoldProvider = context.read<HouseholdProvider>();
    var patientsProvider = context.read<PatientsProvider>();
    var visitsResponse = await visitsProvider.addVisit(context);
    if (visitsResponse != null && visitsResponse.data != null) {
      BookAppointmentRequestModel requestModel = BookAppointmentRequestModel(
          doctorId: doctorId,
          patientId: patientId,
          appointmentId: selectedAppointmentId,
          status: status,
          visitId: visitsResponse.data?.id);

      try {
        var response = await AppointmentService().bookOrCancelAppointment(context, requestModel.toJson());
        if (response.responseData != null && response.responseData!.success!) {
          houseHoldProvider.setHousehold = null;
          patientsProvider.resetProvider();
          reset();
          showDialog(
              context: context,
              builder: (context) {
                return AppointmentSuccessfulDialog();
              }).then((value) {
            Navigator.popUntil(context, (route) => route.isFirst);
          });
        } else {
          ShowToast().showToast(context, 'Something went wrong', error: true);
        }
      } catch (e) {
        ShowToast().showToast(context, 'Something went wrong', error: true);
      } finally {
        setBooking = false;
      }
    } else {
      setBooking = false;
      ShowToast().showToast(context, 'something went wrong while submitting survey');
    }
  }

  bookAppointment(BuildContext context,
      {required int doctorId, required int patientId, required String status}) async {
    setBooking = true;
    BookAppointmentRequestModel requestModel = BookAppointmentRequestModel(
        doctorId: doctorId, patientId: patientId, appointmentId: selectedAppointmentId, status: status);

    try {
      var response = await AppointmentService().bookOrCancelAppointment(context, requestModel.toJson());
      if (response.responseData != null && response.responseData!.success!) {
        // ShowToast().showToast(context, 'You booked an Appointment Successfully');
        context.read<HouseholdProvider>().setHousehold = null;
        context.read<PatientsProvider>().resetProvider();
        showDialog(
            context: context,
            builder: (context) {
              return AppointmentSuccessfulDialog();
            }).then((value) {
          Navigator.popUntil(context, (route) => route.isFirst);
        });
      } else {
        ShowToast().showToast(context, 'Something went wrong', error: true);
      }
    } catch (e) {
      ShowToast().showToast(context, 'Something went wrong', error: true);
    } finally {
      setBooking = false;
    }
  }

  reset() {
    appointmentSlotsResponse = null;
    isFromVisit = false;
    selectedAppointmentId = null;
    notifyListeners();
  }

  /// calender View
  final Set<DateTime> selectedDays = LinkedHashSet<DateTime>(
    equals: isSameDay,
    hashCode: getHashCode,
  );

  fetchAppointmentDates() {
    var appointmentsList = bookedAppointmentResponse?.data?.toList() ?? [];
    for (var appoints in appointmentsList) {
      DateTime date = DateFormat("dd MMM yyyy").parse(appoints.date!);
      selectedDays.add(date);
    }
    print('SelectedDays:: ${selectedDays}');
    notifyListeners();
  }
}
