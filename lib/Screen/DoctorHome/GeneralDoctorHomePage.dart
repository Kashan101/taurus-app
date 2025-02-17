import 'package:flutter/material.dart';
import 'package:sep3/Components/AppLoader/AppLoader.dart';
import 'package:sep3/Model/AppointmentModel/AppointmentResponseModel.dart';
import 'package:sep3/Model/AppointmentModel/DoctorOngoingAppointmentsResponseModel.dart';
import 'package:sep3/Model/DoctorModel/DoctorDataResponseModel.dart';
import 'package:sep3/Model/DoctorModel/GetDoctorPatientResponseModel.dart';
import 'package:sep3/Model/DoctorModel/GetDoctorSlotResponseModel.dart';
import 'package:sep3/Model/HealthLiteracyContentModel/HealthLiteracyContentResponseModel.dart';
import 'package:sep3/Model/UserProfileModel/UserProfileResponseModel.dart';
import 'package:sep3/Screen/DoctorHome/doctor_home_screen.dart';
import 'package:sep3/Screen/ErrorScreen/ErrorScreen.dart';
import 'package:sep3/Service/AddSlotServices/GetDoctorSlotService.dart';
import 'package:sep3/Service/Api/ApiCallResponse.dart';
import 'package:sep3/Service/AppointmentService/AppointmentService.dart';
import 'package:sep3/Service/DoctorService/DoctorService.dart';
import 'package:sep3/Service/DoctorService/GetDoctorPatientsService.dart';
import 'package:sep3/Service/HealthLiteracyContentService/HealthLiteracyContentService.dart';
import 'package:sep3/Service/UserProfileService/GetUserProfileService.dart';
import 'package:sep3/Utils/HelperFunction/AppointmentStatus.dart';
import 'package:sep3/Utils/globalvariables.dart' as globals;

class GeneralDoctorHomePage extends StatefulWidget {
  var data;

  GeneralDoctorHomePage({this.data});

  @override
  State<GeneralDoctorHomePage> createState() => _GeneralDoctorHomePageState();
}

class _GeneralDoctorHomePageState extends State<GeneralDoctorHomePage> {
  Future<List<ApiCallResponse<dynamic>>>? apisList;
  Future<ApiCallResponse<UserProfileResponseModel>>? _userProfileResponseModel;
  Future<ApiCallResponse<AppointmentResponseModel>>? _getRecentSessions;
  Future<ApiCallResponse<DoctorDataResponseModel>>? _getDoctorDataResponse;
  Future<ApiCallResponse<GetDoctorSlotResponseModel>>? _getDoctorSlotResponse;
  Future<ApiCallResponse<GetDoctorPatientResponseModel>>? _getDoctorPatientResponse;

  @override
  void initState() {
    super.initState();
    _userProfileResponseModel = GetUserProfileService().callGetUserProfileService(context);
    _getDoctorPatientResponse = GetDoctorPatientsService().callGetDoctorPatientsService(context);
    _getDoctorSlotResponse = GetDoctorSlotService().callGetDoctorSlotService(context);
    _getDoctorDataResponse = DoctorService().getDoctors(context, prams: "?is_available=true");
    _getRecentSessions = AppointmentService().getAppointments(context,
        prams: "?doctor_id=${globals.userProfileId}&status=${AppointmentStatus.Completed.name}",
        getRecentSessions: true);
    apisList = Future.wait([
      _userProfileResponseModel!,
      _getDoctorDataResponse!,
      _getDoctorSlotResponse!,
      _getDoctorPatientResponse!,
      _getRecentSessions!
    ]);
  }

  Future _handleRefresh() async {
    setState(() {
      _userProfileResponseModel = GetUserProfileService().callGetUserProfileService(context);
      _getDoctorPatientResponse = GetDoctorPatientsService().callGetDoctorPatientsService(context);
      _getDoctorSlotResponse = GetDoctorSlotService().callGetDoctorSlotService(context);
      _getDoctorDataResponse = DoctorService().getDoctors(context, prams: "?is_available=true");
      _getRecentSessions = AppointmentService().getAppointments(context,
          prams: "?doctor_id=${globals.userProfileId}&status=${AppointmentStatus.Completed.name}",
          getCompleteAppointment: true);
      apisList = Future.wait([
        _userProfileResponseModel!,
        _getDoctorDataResponse!,
        _getDoctorSlotResponse!,
        _getDoctorPatientResponse!,
        _getRecentSessions!
      ]);
    });
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: _handleRefresh,
      child: FutureBuilder<List<ApiCallResponse<dynamic>>>(
          future: apisList,
          builder: (context, AsyncSnapshot<List<ApiCallResponse<dynamic>>> snapshot) {
            switch (snapshot.connectionState) {
              case ConnectionState.waiting:
                return AppLoader(showScaffold: true);
                break;
              default:
                if (snapshot.hasData) {
                  if (snapshot.data![0].status == Status.LOADING ||
                      snapshot.data![1].status == Status.LOADING ||
                      snapshot.data![2].status == Status.LOADING ||
                      snapshot.data![3].status == Status.LOADING ||
                      snapshot.data![4].status == Status.LOADING) {
                    return AppLoader(
                      showScaffold: true,
                    );
                  } else if (snapshot.data![0].status == Status.COMPLETED &&
                      snapshot.data![1].status == Status.COMPLETED &&
                      snapshot.data![2].status == Status.COMPLETED &&
                      snapshot.data![3].status == Status.COMPLETED &&
                      snapshot.data![4].status == Status.COMPLETED) {
                    return DoctorHomeScreen();
                  } else if (snapshot.data![0].status == Status.ERROR) {
                    return ErrorScreen(
                      retry: _handleRefresh,
                      showAgainLoginButton: true,
                      errorMessage: snapshot.data![0].message,
                    );
                  } else if (snapshot.data![1].status == Status.ERROR) {
                    return ErrorScreen(
                      retry: _handleRefresh,
                      showAgainLoginButton: true,
                      errorMessage: snapshot.data![1].message,
                    );
                  } else if (snapshot.data![2].status == Status.ERROR) {
                    return ErrorScreen(
                      retry: _handleRefresh,
                      showAgainLoginButton: true,
                      errorMessage: snapshot.data![2].message,
                    );
                  } else if (snapshot.data![3].status == Status.ERROR) {
                    return ErrorScreen(
                      retry: _handleRefresh,
                      showAgainLoginButton: true,
                      errorMessage: snapshot.data![3].message,
                    );
                  } else if (snapshot.data![4].status == Status.ERROR) {
                    return ErrorScreen(
                      retry: _handleRefresh,
                      showAgainLoginButton: true,
                      errorMessage: snapshot.data![4].message,
                    );
                  }
                }
                return ErrorScreen(
                  showAgainLoginButton: true,
                  retry: _handleRefresh,
                );
            }
          }),
    );
  }
}
