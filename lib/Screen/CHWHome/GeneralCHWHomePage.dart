import 'package:flutter/material.dart';
import 'package:sep3/Components/AppLoader/AppLoader.dart';
import 'package:sep3/Model/DoctorModel/DoctorDataResponseModel.dart';
import 'package:sep3/Model/UserProfileModel/UserProfileResponseModel.dart';
import 'package:sep3/Screen/ErrorScreen/ErrorScreen.dart';
import 'package:sep3/Service/Api/ApiCallResponse.dart';
import 'package:sep3/Service/DoctorService/DoctorService.dart';
import 'package:sep3/Service/UserProfileService/GetUserProfileService.dart';

import 'chw_home_screen.dart';

class GeneralCHWHomePage extends StatefulWidget {
  @override
  State<GeneralCHWHomePage> createState() => _GeneralCHWHomePageState();
}

class _GeneralCHWHomePageState extends State<GeneralCHWHomePage> {
  Future<List<ApiCallResponse<dynamic>>>? apisList;
  Future<ApiCallResponse<UserProfileResponseModel>>? _userProfileResponseModel;
  Future<ApiCallResponse<DoctorDataResponseModel>>? _getDoctorsList;

  @override
  void initState() {
    super.initState();
    _userProfileResponseModel = GetUserProfileService().callGetUserProfileService(context);
    _getDoctorsList = DoctorService().getDoctors(context, prams: "");
    apisList = Future.wait([_userProfileResponseModel!, _getDoctorsList!]);
  }

  Future _handleRefresh() async {
    setState(() {
      _userProfileResponseModel = GetUserProfileService().callGetUserProfileService(context);
      _getDoctorsList = DoctorService().getDoctors(context, prams: "");
      apisList = Future.wait([_userProfileResponseModel!, _getDoctorsList!]);
      apisList = Future.wait([_userProfileResponseModel!]);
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
                  if (snapshot.data?[0].status == Status.LOADING) {
                    return AppLoader(
                      showScaffold: true,
                    );
                  } else if (snapshot.data?[0].status == Status.COMPLETED) {
                    return CHWHomeScreen();
                  } else if (snapshot.data?[0].status == Status.ERROR) {
                    return ErrorScreen(
                      showAgainLoginButton: true,
                      retry: _handleRefresh,
                      errorMessage: snapshot.data?[0].message,
                    );
                  }
                }
                return ErrorScreen(
                  retry: _handleRefresh,
                );
            }
          }),
    );
  }
}
