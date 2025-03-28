import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Model/InterestsModel/InterestsResponseModel.dart';
import 'package:taurus/Provider/PatientsProvider/PatientsProvider.dart';
import 'package:taurus/Screen/PatientHome/RegisterPatientScreens/RegisterPatientViewUI.dart';
import 'package:taurus/Service/InterestServices/InterestServices.dart';

import '../../../Components/CustomAppBarWidget/CustomAppBarWidget.dart';
import '../../../Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import '../../../Model/HouseholdModel/householdResponseModel.dart';
import '../../../Model/UserProfileModel/GetAreaResponseModel.dart';
import '../../../Model/UserProfileModel/GetDistrictsResponseModel.dart';
import '../../../Model/UserProfileModel/GetTehsilResponseModel.dart';
import '../../../Service/Api/ApiCallResponse.dart';
import '../../../Service/HouseholdServices/HouseholdServices.dart';
import '../../../Service/PatientServices/PatientServices.dart';
import '../../../Service/UserProfileService/GetAreaDataService.dart';
import '../../../Service/UserProfileService/GetDistrictsDataService.dart';
import '../../../Service/UserProfileService/GetTehsilsDataService.dart';

class RegisterPatientView extends StatefulWidget {
  const RegisterPatientView({super.key});

  @override
  State<RegisterPatientView> createState() => _RegisterPatientViewState();
}

class _RegisterPatientViewState extends State<RegisterPatientView> {
  Future<ApiCallResponse<HouseHoldResponseModel>>? _getHouseholds;
  Future<ApiCallResponse<GetDistrictsResponseModel>>? _getDistrictResponse;
  Future<ApiCallResponse<GetTehsilResponseModel>>? _getTehsilResponse;
  Future<ApiCallResponse<GetAreaResponseModel>>? _getAreaResponse;
  Future<ApiCallResponse<InterestsResponseModel>>? _getInterestsList;
  Future<List<ApiCallResponse<dynamic>>>? apisList;

  @override
  void initState() {
    // TODO: implement initState
    _getHouseholds = HouseholdServices().getHouseholdList(context);
    _getDistrictResponse = GetDistrictsDataService().callGetDistrictsDataService(context);
    _getTehsilResponse = GetTehsilDataService().callGetTehsilDataService(context);
    _getAreaResponse = GetAreaDataService().callGetAreaDataService(context);
    _getInterestsList = InterestServices().getInterestLists(context);
    apisList = Future.wait(
        [_getHouseholds!, _getDistrictResponse!, _getTehsilResponse!, _getAreaResponse!, _getInterestsList!]);
    Future.delayed(Duration.zero, () {
      context.read<PatientsProvider>().resetProviders(context);
    });
    super.initState();
  }

  Future _handleRefresh() async {
    print("Refreshing");
    setState(() {
      apisList =
          Future.wait([_getHouseholds!, _getDistrictResponse!, _getTehsilResponse!, _getAreaResponse!]);
    });
  }

  @override
  Widget build(BuildContext context) {
    return CustomBackgroundLayer(
        child: RefreshIndicator(
      onRefresh: _handleRefresh,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: CustomAppBarWidget(title: 'Register Patient', showBackButton: true),
        body: FutureBuilder<List<ApiCallResponse<dynamic>>?>(
            future: apisList,
            builder: (context, AsyncSnapshot<List<ApiCallResponse<dynamic>>?> snapshot) {
              if (!snapshot.hasData) {
                return Center(child: CupertinoActivityIndicator());
              } else {
                return RegisterPatientViewUI();
              }
            }),
      ),
    ));
  }
}
