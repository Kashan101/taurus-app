import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taurus/Components/CustomAppBarWidget/CustomAppBarWidget.dart';
import 'package:taurus/Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import 'package:taurus/Screen/PatientHome/PatientsScreens/PatientsListViewUI.dart';
import 'package:taurus/Service/Api/ApiCallResponse.dart';
import 'package:taurus/Service/PatientServices/PatientServices.dart';
import 'package:taurus/Utils/HelperFunction/HelperFunction.dart';
import 'package:taurus/Utils/globalvariables.dart';

import '../../../Model/PatientsModel/PatientsResponseModel.dart';
import '../../../Utils/Constants/ColorConstants.dart';
import '../RegisterPatientScreens/RegisterPatientView.dart';

class PatientsListView extends StatefulWidget {
  const PatientsListView({super.key});

  @override
  State<PatientsListView> createState() => _PatientsListViewState();
}

class _PatientsListViewState extends State<PatientsListView> {
  Future<ApiCallResponse<PatientsResponseModel>>? _getPatients;

  @override
  void initState() {
    // TODO: implement initState
    _getPatients = PatientServices().getPatients(context);
    super.initState();
  }

  Future _handleRefresh() async {
    print("Refreshing");
    setState(() {
      _getPatients = PatientServices().getPatients(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return CustomBackgroundLayer(
        child: RefreshIndicator(
      onRefresh: _handleRefresh,
      child: Scaffold(
        drawer: HelperFunction().getDrawer(context),
        floatingActionButton: userType == 'chw' ? _buildFloatingAction() : null,
        backgroundColor: Colors.transparent,
        appBar: CustomAppBarWidget(
          title: 'Patients',
        ),
        body: FutureBuilder<ApiCallResponse<PatientsResponseModel>?>(
            future: _getPatients,
            builder: (context, AsyncSnapshot<ApiCallResponse<PatientsResponseModel>?> snapshot) {
              if (!snapshot.hasData) {
                return Center(child: CupertinoActivityIndicator());
              } else {
                return PatientsListViewUI();
              }
            }),
      ),
    ));
  }

  _buildFloatingAction() {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: InkWell(
        onTap: () {
          Navigator.of(context).push(CupertinoPageRoute(builder: (context) {
            return const RegisterPatientView();
          })).then((value) {
            if (value != null && value) {
              _handleRefresh();
            }
          });
        },
        child: CircleAvatar(
          radius: 29.r,
          backgroundColor: ColorConstants.appPrimaryColor,
          child: const Icon(
            Icons.person_add,
            color: ColorConstants.whiteColor,
          ),
        ),
      ),
    );
  }
}
