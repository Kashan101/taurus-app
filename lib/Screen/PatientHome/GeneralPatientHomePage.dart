import 'package:flutter/material.dart';
import 'package:sep3/Components/AppLoader/AppLoader.dart';
import 'package:sep3/Model/AppointmentModel/AppointmentResponseModel.dart';
import 'package:sep3/Model/DailyActivityModel/DailyActivityResponseModel.dart';
import 'package:sep3/Model/DoctorModel/DoctorDataResponseModel.dart';
import 'package:sep3/Model/DoctorModel/SpecializationsResponseModel.dart';
import 'package:sep3/Model/TranslationResponseModel/TranslationResponseModel.dart';
import 'package:sep3/Model/UserProfileModel/UserProfileResponseModel.dart';
import 'package:sep3/Screen/ErrorScreen/ErrorScreen.dart';
import 'package:sep3/Screen/PatientHome/patient_home_screen.dart';
import 'package:sep3/Service/Api/ApiCallResponse.dart';
import 'package:sep3/Service/AppointmentService/AppointmentService.dart';
import 'package:sep3/Service/DailyActivityService/DailyActivityServices.dart';
import 'package:sep3/Service/DoctorService/DoctorService.dart';
import 'package:sep3/Service/DoctorService/SpecializationsService.dart';
import 'package:sep3/Service/TranslationService/TranslationService.dart';
import 'package:sep3/Service/UserProfileService/GetUserProfileService.dart';
import 'package:sep3/Utils/HelperFunction/AppointmentStatus.dart';
import 'package:sep3/Utils/globalvariables.dart' as globals;

class GeneralPatientHomePage extends StatefulWidget {
  var data;

  GeneralPatientHomePage({this.data});

  @override
  State<GeneralPatientHomePage> createState() => _GeneralPatientHomePageState();
}

class _GeneralPatientHomePageState extends State<GeneralPatientHomePage> {
  Future<List<ApiCallResponse<dynamic>>>? apisList;
  Future<ApiCallResponse<UserProfileResponseModel>>? _userProfileResponseModel;
  Future<ApiCallResponse<AppointmentResponseModel>>? _getAppointmentResponseMode;
  Future<ApiCallResponse<DoctorDataResponseModel>>? _getDoctorDataResponse;

  // Future<ApiCallResponse<DailyActivityResponseModel>>? _getUserDailyActivityResponse;
  Future<ApiCallResponse<SpecializationsResponseModel>>? _getSpecializationsResponse;

  @override
  void initState() {
    super.initState();
    _userProfileResponseModel = GetUserProfileService().callGetUserProfileService(context);
    _getSpecializationsResponse = SpecializationsService().getSpecializations(context);
    // _getUserDailyActivityResponse = DailyActivityServices().callDailyActivityServices(context);
    _getDoctorDataResponse = DoctorService().getDoctors(context, prams: "?is_available=true");
    _getAppointmentResponseMode = AppointmentService().getAppointments(context,
        prams: "?patient_id=${globals.userProfileId}&status=${AppointmentStatus.Booked.name}");
    apisList = Future.wait([
      _userProfileResponseModel!,
      _getAppointmentResponseMode!,
      _getDoctorDataResponse!,
      _getSpecializationsResponse!,
      // _getUserDailyActivityResponse!
    ]);
  }

  Future _handleRefresh() async {
    setState(() {
      _getSpecializationsResponse = SpecializationsService().getSpecializations(context);
      // _getUserDailyActivityResponse = DailyActivityServices().callDailyActivityServices(context);
      _userProfileResponseModel = GetUserProfileService().callGetUserProfileService(context);
      _getDoctorDataResponse = DoctorService().getDoctors(context, prams: "");
      _getAppointmentResponseMode = AppointmentService().getAppointments(context,
          prams: "?patient_id=${globals.userProfileId}&status=${AppointmentStatus.Booked.name}");
      apisList = Future.wait([
        _userProfileResponseModel!,
        _getAppointmentResponseMode!,
        _getSpecializationsResponse!,
        _getDoctorDataResponse!,
        // _getUserDailyActivityResponse!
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
                      snapshot.data![3].status == Status.LOADING) {
                    return AppLoader(
                      showScaffold: true,
                    );
                  } else if (snapshot.data![0].status == Status.COMPLETED &&
                      snapshot.data![1].status == Status.COMPLETED &&
                      snapshot.data![2].status == Status.COMPLETED &&
                      snapshot.data![3].status == Status.COMPLETED) {
                    return PatientHomeScreen();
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
