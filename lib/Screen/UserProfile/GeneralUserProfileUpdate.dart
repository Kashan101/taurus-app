import 'package:flutter/material.dart';
import 'package:taurus/Components/AppLoader/AppLoader.dart';
import 'package:taurus/Model/UserProfileModel/GetAreaResponseModel.dart';
import 'package:taurus/Model/UserProfileModel/GetCitiesResponseModel.dart';
import 'package:taurus/Model/UserProfileModel/GetCountriesResponseModel.dart';
import 'package:taurus/Model/UserProfileModel/GetDistrictsResponseModel.dart';
import 'package:taurus/Model/UserProfileModel/GetTehsilResponseModel.dart';
import 'package:taurus/Model/UserProfileModel/GetUserQualificationsResponseModel.dart';
import 'package:taurus/Screen/ErrorScreen/ErrorScreen.dart';
import 'package:taurus/Service/Api/ApiCallResponse.dart';
import 'package:taurus/Service/UserProfileService/GetAreaDataService.dart';
import 'package:taurus/Service/UserProfileService/GetCitiesService.dart';
import 'package:taurus/Service/UserProfileService/GetCountriesService.dart';
import 'package:taurus/Service/UserProfileService/GetDistrictsDataService.dart';
import 'package:taurus/Service/UserProfileService/GetTehsilsDataService.dart';
import 'package:taurus/Service/UserProfileService/GetUserQualificationsService.dart';

import 'UserProfileUpdate.dart';

class GeneralUserProfileUpdate extends StatefulWidget {
  @override
  State<GeneralUserProfileUpdate> createState() => _GeneralUserProfileUpdateState();
}

class _GeneralUserProfileUpdateState extends State<GeneralUserProfileUpdate> {
  Future<List<ApiCallResponse<dynamic>>>? apisList;

  // Future<ApiCallResponse<GetDistrictsResponseModel>>? _getDistrictsResponseModel;
  // Future<ApiCallResponse<GetTehsilResponseModel>>? _getTehsilsResponseModel;
  // Future<ApiCallResponse<GetAreaResponseModel>>? _getAreaResponseModel;
  Future<ApiCallResponse<GetCountriesResponseModel>>? _getCountriesResponseModel;
  Future<ApiCallResponse<GetCitiesResponseModel>>? _getCitiesResponseModel;
  Future<ApiCallResponse<GetUserQualificationsResponseModel>>? _getUserQualificationsResponseModel;

  @override
  void initState() {
    super.initState();
    // _getDistrictsResponseModel = GetDistrictsDataService().callGetDistrictsDataService(context);
    // _getTehsilsResponseModel = GetTehsilDataService().callGetTehsilDataService(context);
    // _getAreaResponseModel = GetAreaDataService().callGetAreaDataService(context);
    _getCountriesResponseModel = GetCountriesService().callGetCountriesService(context);
    _getCitiesResponseModel = GetCitiesService().callGetCitiesService(context);
    _getUserQualificationsResponseModel =
        GetUserQualificationsService().callGetUserQualificationsService(context);

    apisList = Future.wait(
        [_getCountriesResponseModel!, _getCitiesResponseModel!, _getUserQualificationsResponseModel!]);
  }

  Future _handleRefresh() async {
    setState(() {
      // _getDistrictsResponseModel = GetDistrictsDataService().callGetDistrictsDataService(context);
      // _getTehsilsResponseModel = GetTehsilDataService().callGetTehsilDataService(context);
      // _getAreaResponseModel = GetAreaDataService().callGetAreaDataService(context);
      _getCountriesResponseModel = GetCountriesService().callGetCountriesService(context);
      _getCitiesResponseModel = GetCitiesService().callGetCitiesService(context);
      _getUserQualificationsResponseModel =
          GetUserQualificationsService().callGetUserQualificationsService(context);

      apisList = Future.wait(
          [_getCountriesResponseModel!, _getCitiesResponseModel!, _getUserQualificationsResponseModel!]);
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
                if (snapshot.data![0].status == Status.LOADING &&
                    snapshot.data![1].status == Status.LOADING &&
                    snapshot.data![2].status == Status.LOADING) {
                  return AppLoader(
                    showScaffold: true,
                  );
                } else if (snapshot.data![0].status == Status.COMPLETED &&
                    snapshot.data![1].status == Status.COMPLETED &&
                    snapshot.data![2].status == Status.COMPLETED) {
                  return UserProfileUpdate();
                } else if (snapshot.data![0].status == Status.ERROR) {
                  return ErrorScreen(
                    retry: _handleRefresh,
                    errorMessage: snapshot.data![0].message,
                  );
                } else if (snapshot.data![1].status == Status.ERROR) {
                  return ErrorScreen(
                    retry: _handleRefresh,
                    errorMessage: snapshot.data![1].message,
                  );
                } else if (snapshot.data![2].status == Status.ERROR) {
                  return ErrorScreen(
                    retry: _handleRefresh,
                    errorMessage: snapshot.data![2].message,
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
