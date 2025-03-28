import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/CustomAppBarWidget/CustomAppBarWidget.dart';
import 'package:taurus/Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import 'package:taurus/Service/FamilyMemberServices/FamilyMembersService.dart';
import 'package:taurus/Utils/globalvariables.dart';

import '../../../Model/HouseholdModel/householdResponseModel.dart';
import '../../../Model/UserProfileModel/FamilyMembersResponseModel.dart';
import '../../../Provider/HouseholdProvider/houselholdProvider.dart';
import '../../../Provider/PatientsProvider/PatientsProvider.dart';
import '../../../Service/Api/ApiCallResponse.dart';
import '../../../Service/HouseholdServices/HouseholdServices.dart';
import 'BookAvailableDoctorViewUI.dart';

class BookAvailableDoctorView extends StatefulWidget {
  final String? doctorName;
  final int? doctorId;

  const BookAvailableDoctorView({super.key, this.doctorName, this.doctorId});

  @override
  State<BookAvailableDoctorView> createState() => _BookAvailableDoctorViewState();
}

class _BookAvailableDoctorViewState extends State<BookAvailableDoctorView> {
  Future<ApiCallResponse<HouseHoldResponseModel>>? _getHouseholds;
  Future<ApiCallResponse<FamilyMembersResponseModel>>? _getFamilyMember;
  Future<List<ApiCallResponse<dynamic>>>? apisList;

  @override
  void initState() {
    // TODO: implement initState
    _getHouseholds = HouseholdServices().getHouseholdList(context);
    apisList = Future.wait([_getHouseholds!]);
    if (userType == 'user') {
      _getFamilyMember = FamilyMembersService().getFamilyMembers(context);
      apisList = Future.wait([_getHouseholds!, _getFamilyMember!]);
    }

    super.initState();
  }

  Future _handleRefresh() async {
    print("Refreshing");
    setState(() {
      if (userType == 'user') {
        apisList = Future.wait([_getHouseholds!, _getFamilyMember!]);
      } else {
        apisList = Future.wait([_getHouseholds!]);
      }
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
              title: widget.doctorName,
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
                  return BookAvailableDoctorViewUI(
                    doctorId: widget.doctorId,
                  );
                }
              }),
        ),
      )),
    );
  }
}
