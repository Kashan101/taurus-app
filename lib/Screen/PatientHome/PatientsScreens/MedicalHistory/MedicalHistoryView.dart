import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Model/MedicalHistoryModel/MedicalHistoryResponseModel.dart';
import 'package:taurus/Provider/MedicalHistoryProvider/MedicalHistoryProvider.dart';
import 'package:taurus/Screen/PatientHome/PatientsScreens/MedicalHistory/addMedicalHistory.dart';
import 'package:taurus/Service/MedicalHistoryService/MedicalHistoryService.dart';
import 'package:taurus/Utils/globalvariables.dart';

import '../../../../Components/CustomAppBarWidget/CustomAppBarWidget.dart';
import '../../../../Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import '../../../../Service/Api/ApiCallResponse.dart';
import '../../../../Utils/Constants/ColorConstants.dart';
import 'MedicalHistoryViewUI.dart';

class MedicalHistoryView extends StatefulWidget {
  final int? patientId;

  const MedicalHistoryView({super.key, this.patientId});

  @override
  State<MedicalHistoryView> createState() => _MedicalHistoryViewState();
}

class _MedicalHistoryViewState extends State<MedicalHistoryView> {
  Future<ApiCallResponse<MedicalHistoryResponseModel>>? _getMedicalHistory;

  @override
  void initState() {
    // TODO: implement initState
    _getMedicalHistory = MedicalHistoryService().getMedicalHistory(context, id: widget.patientId);
    super.initState();
  }

  Future _handleRefresh() async {
    print("Refreshing");
    setState(() {
      _getMedicalHistory = MedicalHistoryService().getMedicalHistory(context, id: widget.patientId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return CustomBackgroundLayer(
        child: RefreshIndicator(
      onRefresh: _handleRefresh,
      child: Scaffold(
        floatingActionButton: userType == 'doctor' ? null : _buildFloatingAction(),
        backgroundColor: Colors.transparent,
        appBar: CustomAppBarWidget(
          title: 'Medical History',
          showBackButton: true,
        ),
        body: FutureBuilder<ApiCallResponse<MedicalHistoryResponseModel>?>(
            future: _getMedicalHistory,
            builder: (context, AsyncSnapshot<ApiCallResponse<MedicalHistoryResponseModel>?> snapshot) {
              if (!snapshot.hasData) {
                return const Center(child: CupertinoActivityIndicator());
              } else {
                return const MedicalHistoryViewUI();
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
            return AddMedicalHistory(patientId: widget.patientId);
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
            Icons.add,
            color: ColorConstants.whiteColor,
          ),
        ),
      ),
    );
  }
}
