import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import 'package:taurus/Model/InterestsModel/InterestsResponseModel.dart';
import 'package:taurus/Model/UserProfileModel/GetCitiesResponseModel.dart';
import 'package:taurus/Model/UserProfileModel/GetCountriesResponseModel.dart';
import 'package:taurus/Model/UserProfileModel/GetUserQualificationsResponseModel.dart';
import 'package:taurus/Provider/PatientsProvider/PatientsProvider.dart';
import 'package:taurus/Screen/PatientHome/PatientsScreens/PatientProfileEditViewUI.dart';
import 'package:taurus/Service/InterestServices/InterestServices.dart';
import 'package:taurus/Service/UserProfileService/GetCitiesService.dart';
import 'package:taurus/Service/UserProfileService/GetCountriesService.dart';
import 'package:taurus/Service/UserProfileService/GetUserQualificationsService.dart';

import '../../../Model/UserProfileModel/GetAreaResponseModel.dart';
import '../../../Model/UserProfileModel/GetDistrictsResponseModel.dart';
import '../../../Model/UserProfileModel/GetTehsilResponseModel.dart';
import '../../../Service/Api/ApiCallResponse.dart';
import '../../../Service/UserProfileService/GetAreaDataService.dart';
import '../../../Service/UserProfileService/GetDistrictsDataService.dart';
import '../../../Service/UserProfileService/GetTehsilsDataService.dart';

class PatientProfileEditView extends StatefulWidget {
  final bool isFamilyMember;

  const PatientProfileEditView({super.key, this.isFamilyMember = false});

  @override
  State<PatientProfileEditView> createState() => _PatientProfileEditViewState();
}

class _PatientProfileEditViewState extends State<PatientProfileEditView> {
  // Future<ApiCallResponse<GetDistrictsResponseModel>>? _getDistrictResponse;
  // Future<ApiCallResponse<GetTehsilResponseModel>>? _getTehsilResponse;
  // Future<ApiCallResponse<GetAreaResponseModel>>? _getAreaResponse;
  // Future<ApiCallResponse<InterestsResponseModel>>? _getInterestsList;
  Future<ApiCallResponse<GetCountriesResponseModel>>? _getCountriesResponseModel;
  Future<ApiCallResponse<GetCitiesResponseModel>>? _getCitiesResponseModel;
  Future<ApiCallResponse<GetUserQualificationsResponseModel>>? _getUserQualificationsResponseModel;
  Future<List<ApiCallResponse<dynamic>>>? apisList;

  @override
  void initState() {
    // TODO: implement initState
    // _getDistrictResponse = GetDistrictsDataService().callGetDistrictsDataService(context);
    // _getTehsilResponse = GetTehsilDataService().callGetTehsilDataService(context);
    // _getAreaResponse = GetAreaDataService().callGetAreaDataService(context);
    // _getInterestsList = InterestServices().getInterestLists(context);
    _getCountriesResponseModel = GetCountriesService().callGetCountriesService(context);
    _getCitiesResponseModel = GetCitiesService().callGetCitiesService(context);
    _getUserQualificationsResponseModel =
        GetUserQualificationsService().callGetUserQualificationsService(context);

    apisList = Future.wait(
        [_getCountriesResponseModel!, _getCitiesResponseModel!, _getUserQualificationsResponseModel!]);
    super.initState();
  }

  Future _handleRefresh() async {
    print("Refreshing");
    _getCountriesResponseModel = GetCountriesService().callGetCountriesService(context);
    _getCitiesResponseModel = GetCitiesService().callGetCitiesService(context);
    _getUserQualificationsResponseModel =
        GetUserQualificationsService().callGetUserQualificationsService(context);

    apisList = Future.wait(
        [_getCountriesResponseModel!, _getCitiesResponseModel!, _getUserQualificationsResponseModel!]);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvoked: (val) {
        context.read<PatientsProvider>().resetProviders(context);
      },
      child: CustomBackgroundLayer(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: FutureBuilder<List<ApiCallResponse<dynamic>>?>(
              future: apisList,
              builder: (context, AsyncSnapshot<List<ApiCallResponse<dynamic>>?> snapshot) {
                if (!snapshot.hasData) {
                  return Center(child: CupertinoActivityIndicator());
                } else {
                  return PatientProfileEditViewUI(
                    isFamilyMember: widget.isFamilyMember,
                  );
                }
              }),
        ),
      ),
    );
  }
}
