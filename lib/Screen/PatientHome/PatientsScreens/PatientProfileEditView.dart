import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sep3/Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import 'package:sep3/Model/InterestsModel/InterestsResponseModel.dart';
import 'package:sep3/Provider/PatientsProvider/PatientsProvider.dart';
import 'package:sep3/Screen/PatientHome/PatientsScreens/PatientProfileEditViewUI.dart';
import 'package:sep3/Service/InterestServices/InterestServices.dart';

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
  Future<ApiCallResponse<GetDistrictsResponseModel>>? _getDistrictResponse;
  Future<ApiCallResponse<GetTehsilResponseModel>>? _getTehsilResponse;
  Future<ApiCallResponse<GetAreaResponseModel>>? _getAreaResponse;
  Future<ApiCallResponse<InterestsResponseModel>>? _getInterestsList;
  Future<List<ApiCallResponse<dynamic>>>? apisList;

  @override
  void initState() {
    // TODO: implement initState
    _getDistrictResponse = GetDistrictsDataService().callGetDistrictsDataService(context);
    _getTehsilResponse = GetTehsilDataService().callGetTehsilDataService(context);
    _getAreaResponse = GetAreaDataService().callGetAreaDataService(context);
    _getInterestsList = InterestServices().getInterestLists(context);
    apisList =
        Future.wait([_getDistrictResponse!, _getTehsilResponse!, _getAreaResponse!, _getInterestsList!]);
    super.initState();
  }

  Future _handleRefresh() async {
    print("Refreshing");
    setState(() {
      apisList = Future.wait([_getDistrictResponse!, _getTehsilResponse!, _getAreaResponse!]);
    });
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
