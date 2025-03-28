import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Model/DoctorModel/SpecializationsResponseModel.dart';
import 'package:taurus/Provider/HouseholdProvider/houselholdProvider.dart';
import 'package:taurus/Provider/PatientsProvider/PatientsProvider.dart';
import 'package:taurus/Screen/DoctorHome/RequestDoctorScreen/RequestDoctorViewUI.dart';
import 'package:taurus/Service/DoctorService/SpecializationsService.dart';

import '../../../Components/CustomAppBarWidget/CustomAppBarWidget.dart';
import '../../../Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import '../../../Model/HouseholdModel/householdResponseModel.dart';
import '../../../Service/Api/ApiCallResponse.dart';
import '../../../Service/HouseholdServices/HouseholdServices.dart';

class RequestDoctorView extends StatefulWidget {
  const RequestDoctorView({super.key});

  @override
  State<RequestDoctorView> createState() => _RequestDoctorViewState();
}

class _RequestDoctorViewState extends State<RequestDoctorView> {
  Future<ApiCallResponse<HouseHoldResponseModel>>? _getHouseholds;
  Future<ApiCallResponse<SpecializationsResponseModel>>? _getSpecializations;
  Future<List<ApiCallResponse<dynamic>>>? apisList;

  @override
  void initState() {
    // TODO: implement initState
    _getHouseholds = HouseholdServices().getHouseholdList(context);
    _getSpecializations = SpecializationsService().getSpecializations(context);
    apisList = Future.wait([_getHouseholds!, _getSpecializations!]);
    super.initState();
  }

  Future _handleRefresh() async {
    print("Refreshing");
    setState(() {
      _getHouseholds = HouseholdServices().getHouseholdList(context);
      _getSpecializations = SpecializationsService().getSpecializations(context);
      apisList = Future.wait([_getHouseholds!, _getSpecializations!]);
    });
  }

  clearData() {
    context.read<HouseholdProvider>().setHousehold = null;
    context.read<PatientsProvider>().resetProvider();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvoked: (val) {
        clearData();
      },
      child: CustomBackgroundLayer(
          child: RefreshIndicator(
        onRefresh: _handleRefresh,
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: CustomAppBarWidget(
              title: 'Request',
              showBackButton: true,
              onBack: () {
                clearData();
                Navigator.pop(context);
              }),
          body: FutureBuilder<List<ApiCallResponse<dynamic>>?>(
              future: apisList,
              builder: (context, AsyncSnapshot<List<ApiCallResponse<dynamic>>?> snapshot) {
                if (!snapshot.hasData) {
                  return Center(child: CupertinoActivityIndicator());
                } else {
                  return RequestDoctorViewUI();
                }
              }),
        ),
      )),
    );
  }
}
