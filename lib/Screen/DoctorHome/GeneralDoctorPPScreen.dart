import 'package:flutter/material.dart';
import 'package:taurus/Model/TermsAndCondtiotonsResponseModel/TermsAndCondtiotonsResponseModel.dart';
import 'package:taurus/Screen/DoctorHome/Drawer/doctor_pp_screen.dart';
import 'package:taurus/Service/TermsAndConditionService/TermsAndConditionService.dart';

import '../../Components/AppLoader/AppLoader.dart';
import '../../Service/Api/ApiCallResponse.dart';
import '../ErrorScreen/ErrorScreen.dart';

class GeneralDoctorPPPage extends StatefulWidget {
  @override
  State<GeneralDoctorPPPage> createState() => _GeneralDoctorPPPageState();
}

class _GeneralDoctorPPPageState extends State<GeneralDoctorPPPage> {
  Future<List<ApiCallResponse<dynamic>>>? apisList;
  Future<ApiCallResponse<TermsAndConditionsResponseModel>>? _termsAndConditionsResponseModel;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _termsAndConditionsResponseModel =
        TermsAndConditionsService().getTermsAndConditions(context, params: "privacy_policy");
    apisList = Future.wait([_termsAndConditionsResponseModel!]);
  }

  Future _handleRefresh() async {
    setState(() {
      _termsAndConditionsResponseModel =
          TermsAndConditionsService().getTermsAndConditions(context, params: "privacy_policy");
      apisList = Future.wait([_termsAndConditionsResponseModel!]);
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
                  return DoctorPPScreen();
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
