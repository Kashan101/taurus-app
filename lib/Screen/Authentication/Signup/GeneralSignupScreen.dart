import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/AppLoader/AppLoader.dart';
import 'package:taurus/Model/InterestsModel/InterestsResponseModel.dart';
import 'package:taurus/Model/UserProfileModel/GetDistrictsResponseModel.dart';
import 'package:taurus/Screen/Authentication/Signup/SignupScreen.dart';
import 'package:taurus/Screen/ErrorScreen/ErrorScreen.dart';
import 'package:taurus/Service/Api/ApiCallResponse.dart';
import 'package:taurus/Service/InterestServices/InterestServices.dart';
import 'package:taurus/Service/UserProfileService/GetDistrictsDataService.dart';

import '../../../Provider/AuthProvider/AuthProvider.dart';

class GeneralSignupScreen extends StatefulWidget {
  var data;

  GeneralSignupScreen({super.key, this.data});

  @override
  State<GeneralSignupScreen> createState() => _GeneralSignupScreenState();
}

class _GeneralSignupScreenState extends State<GeneralSignupScreen> {
  // Future<List<ApiCallResponse<dynamic>>>? apisList;
  // Future<ApiCallResponse<GetDistrictsResponseModel>>? _getDistrictsResponseModel;
  // Future<ApiCallResponse<InterestsResponseModel>>? _getInterestsList;

  @override
  void initState() {
    super.initState();
    // _getDistrictsResponseModel = GetDistrictsDataService().callGetDistrictsDataService(context);
    // _getInterestsList = InterestServices().getInterestLists(context);
    //
    // apisList = Future.wait([_getDistrictsResponseModel!, _getInterestsList!]);
    Future.delayed(Duration.zero, () {
      context.read<AuthProvider>().resetAll();
    });
  }

  // Future _handleRefresh() async {
  //   setState(() {
  //     _getDistrictsResponseModel = GetDistrictsDataService().callGetDistrictsDataService(context);
  //
  //     apisList = Future.wait([_getDistrictsResponseModel!]);
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvoked: (val) {
        context.read<AuthProvider>().resetAll();
      },
        child: UserSignupScreen()

        // FutureBuilder<List<ApiCallResponse<dynamic>>>(
        //     future: apisList,
        //     builder: (context, AsyncSnapshot<List<ApiCallResponse<dynamic>>> snapshot) {
        //       switch (snapshot.connectionState) {
        //         case ConnectionState.waiting:
        //           return AppLoader(showScaffold: true);
        //           break;
        //         default:
        //           if (snapshot.hasData) {
        //             if (snapshot.data![0].status == Status.LOADING) {
        //               return AppLoader(
        //                 showScaffold: true,
        //               );
        //             } else if (snapshot.data![0].status == Status.COMPLETED) {
        //               return UserSignupScreen();
        //             } else if (snapshot.data![0].status == Status.ERROR) {
        //               return ErrorScreen(
        //                 retry: _handleRefresh,
        //                 errorMessage: snapshot.data![0].message,
        //               );
        //             }
        //           }
        //           return ErrorScreen(
        //             retry: _handleRefresh,
        //           );
        //       }
        //     }),
        );
  }
}
