import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:taurus/Components/SideMenu/chw_side_menu.dart';
import 'package:taurus/Components/SideMenu/doctor_side_menu.dart';
import 'package:taurus/Model/PatientsModel/PatientDetailedResponseModel.dart';
import 'package:taurus/Screen/PatientHome/PatientsScreens/PatientDetailViewUI.dart';
import 'package:taurus/Utils/HelperFunction/HelperFunction.dart';
import 'package:taurus/Utils/globalvariables.dart';

import '../../../Components/CustomAppBarWidget/CustomAppBarWidget.dart';
import '../../../Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import '../../../Model/PatientsModel/PatientsResponseModel.dart';
import '../../../Service/Api/ApiCallResponse.dart';
import '../../../Service/PatientServices/PatientServices.dart';

class PatientDetailView extends StatefulWidget {
  final int? patientId;
  final bool isFamilyMember;

  const PatientDetailView({super.key, this.patientId, this.isFamilyMember = false});

  @override
  State<PatientDetailView> createState() => _PatientDetailViewState();
}

class _PatientDetailViewState extends State<PatientDetailView> {
  Future<ApiCallResponse<PatientDetailedResponseModel>>? _getPatientDetail;

  @override
  void initState() {
    // TODO: implement initState
    _getPatientDetail = PatientServices().getPatientDetailedProfile(context, patientId: widget.patientId);
    super.initState();
  }

  Future _handleRefresh() async {
    print("Refreshing");
    setState(() {
      _getPatientDetail = PatientServices().getPatientDetailedProfile(context, patientId: widget.patientId);
    });
    await Future.delayed(const Duration(milliseconds: 1500));
  }

  @override
  Widget build(BuildContext context) {
    return CustomBackgroundLayer(
        child: RefreshIndicator(
      onRefresh: _handleRefresh,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        drawer: HelperFunction().getDrawer(context),
        appBar: CustomAppBarWidget(
            title: 'My Profile', showBackButton: userType != 'user' || widget.isFamilyMember ? true : false),
        body: FutureBuilder<ApiCallResponse<PatientDetailedResponseModel>?>(
            future: _getPatientDetail,
            builder: (context, AsyncSnapshot<ApiCallResponse<PatientDetailedResponseModel>?> snapshot) {
              if (!snapshot.hasData) {
                return const Center(child: CupertinoActivityIndicator());
              } else {
                return PatientDetailViewUI(
                  handleRefresh: _handleRefresh,
                  isFamilyMember: widget.isFamilyMember,
                );
              }
            }),
      ),
    ));
  }
}
