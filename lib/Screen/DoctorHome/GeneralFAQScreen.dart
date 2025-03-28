import 'package:flutter/material.dart';
import 'package:taurus/Model/FAQResponseModel/FAQResponseModel.dart';
import 'package:taurus/Screen/PatientHome/Drawer/patient_faqs_screen.dart';
import 'package:taurus/Service/FAQService/FAQService.dart';

import '../../Components/AppLoader/AppLoader.dart';
import '../../Service/Api/ApiCallResponse.dart';
import '../ErrorScreen/ErrorScreen.dart';

class GeneralFAQScreen extends StatefulWidget {
  const GeneralFAQScreen({super.key});

  @override
  State<GeneralFAQScreen> createState() => _GeneralFAQScreenState();
}

class _GeneralFAQScreenState extends State<GeneralFAQScreen> {
  Future<List<ApiCallResponse<dynamic>>>? apisList;
  Future<ApiCallResponse<FAQResponseModel>>? _faqResponseModel;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _faqResponseModel = FAQService().getTermsAndConditions(context);
    apisList = Future.wait([_faqResponseModel!]);
  }

  Future _handleRefresh() async {
    setState(() {
      _faqResponseModel = FAQService().getTermsAndConditions(context);
      apisList = Future.wait([_faqResponseModel!]);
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
                  return PatientFaqsScreen();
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
