import 'package:flutter/material.dart';
import 'package:sep3/Components/AppLoader/AppLoader.dart';
import 'package:sep3/Model/PrescriptionModel/PrescriptionResponseModel.dart';
import 'package:sep3/Screen/ErrorScreen/ErrorScreen.dart';
import 'package:sep3/Screen/PatientHome/Prescriptions/PrescriptionListViewUI.dart';
import 'package:sep3/Utils/globalvariables.dart' as globals;
import 'package:sep3/Service/Api/ApiCallResponse.dart';
import 'package:sep3/Service/PrescriptionService/PrescriptionService.dart';

class GeneralPatientPrescriptionScreen extends StatefulWidget {
  final String? title;
  final int? patientId;

  const GeneralPatientPrescriptionScreen({super.key, this.title, this.patientId});

  @override
  State<GeneralPatientPrescriptionScreen> createState() => _GeneralPatientPrescriptionScreenState();
}

class _GeneralPatientPrescriptionScreenState extends State<GeneralPatientPrescriptionScreen> {
  Future<List<ApiCallResponse<dynamic>>>? apisList;
  Future<ApiCallResponse<PrescriptionsResponseModel>>? _getPrescriptions;

  @override
  void initState() {
    super.initState();
    _getPrescriptions =
        PrescriptionService().getPatientPrescription(context, id: widget.patientId ?? globals.userProfileId);

    apisList = Future.wait([_getPrescriptions!]);
  }

  Future _handleRefresh() async {
    setState(() {
      _getPrescriptions = PrescriptionService()
          .getPatientPrescription(context, id: widget.patientId ?? globals.userProfileId);

      apisList = Future.wait([_getPrescriptions!]);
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
                  return PrescriptionListViewUI(
                    title: widget.title,
                    patientId: widget.patientId,
                    handleRefresh: _handleRefresh,
                  );
                } else if (snapshot.data![0].status == Status.ERROR) {
                  return ErrorScreen(
                    retry: _handleRefresh,
                    showAgainLoginButton: true,
                    errorMessage: snapshot.data![0].message,
                  );
                }
              }
              return ErrorScreen(
                showAgainLoginButton: true,
                retry: _handleRefresh,
              );
          }
        });
  }
}
