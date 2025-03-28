import 'package:flutter/material.dart';
import 'package:taurus/Components/AppLoader/AppLoader.dart';
import 'package:taurus/Model/UserProfileModel/GetUserQualificationsResponseModel.dart';
import 'package:taurus/Screen/ErrorScreen/ErrorScreen.dart';
import 'package:taurus/Service/Api/ApiCallResponse.dart';
import 'package:taurus/Service/UserProfileService/GetUserQualificationsService.dart';

import 'doctor_update_profile.dart';

class GeneralDoctorProfileUpdate extends StatefulWidget {
  @override
  State<GeneralDoctorProfileUpdate> createState() => _GeneralDoctorProfileUpdateState();
}

class _GeneralDoctorProfileUpdateState extends State<GeneralDoctorProfileUpdate> {
  Future<List<ApiCallResponse<dynamic>>>? apisList;
  Future<ApiCallResponse<GetUserQualificationsResponseModel>>? _getUserQualificationsResponseModel;

  @override
  void initState() {
    super.initState();
    _getUserQualificationsResponseModel =
        GetUserQualificationsService().callGetUserQualificationsService(context);

    apisList = Future.wait([_getUserQualificationsResponseModel!]);
  }

  Future _handleRefresh() async {
    setState(() {
      _getUserQualificationsResponseModel =
          GetUserQualificationsService().callGetUserQualificationsService(context);

      apisList = Future.wait([_getUserQualificationsResponseModel!]);
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<ApiCallResponse<dynamic>>>(
        future: apisList,
        builder: (context, AsyncSnapshot<List<ApiCallResponse<dynamic>>> snapshot) {
          switch (snapshot.connectionState) {
            case ConnectionState.waiting:
              return AppLoader(showScaffold: true);
              break;
            default:
              if (snapshot.hasData) {
                if (snapshot.data![0].status == Status.LOADING) {
                  return AppLoader(
                    showScaffold: true,
                  );
                } else if (snapshot.data![0].status == Status.COMPLETED) {
                  return DoctorUpdateProfile();
                } else if (snapshot.data![0].status == Status.ERROR) {
                  return ErrorScreen(
                    retry: _handleRefresh,
                    errorMessage: snapshot.data![0].message,
                  );
                }
              }
              return ErrorScreen(
                retry: _handleRefresh,
              );
          }
        });
  }
}
