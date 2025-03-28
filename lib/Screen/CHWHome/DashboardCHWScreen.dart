import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/AppNetworkImage/AppNetworkImage.dart';
import 'package:taurus/Provider/UserProfileProvider/UserProfileProvider.dart';
import 'package:taurus/Screen/CHWHome/DailyTasksListView/dashboardDailyTasksWidget.dart';
import 'package:taurus/Screen/CHWHome/KnowledgeView/knowledgeDashboardWidget.dart';
import 'package:taurus/Screen/CHWHome/TelehealthView/telehealthDashboardWidget.dart';
import 'package:taurus/Screen/CHWHome/VisitsView/VisitDashboardWidget.dart';

import '../../Components/CustomAppBarWidget/DashboardHeaderWidget.dart';
import '../../Components/SideMenu/chw_side_menu.dart';
import '../../Components/SideMenu/patient_side_menu.dart';
import '../../Components/Text/StaticLocalizeText.dart';
import '../../Utils/Constants/ColorConstants.dart';
import '../../Utils/Constants/RouteConstants.dart';

class DashboardCHWScreen extends StatefulWidget {
  final String? title;

  const DashboardCHWScreen({super.key, required this.title});

  @override
  State<DashboardCHWScreen> createState() => _DashboardCHWScreenState();
}

class _DashboardCHWScreenState extends State<DashboardCHWScreen> {
  final animationDuration = const Duration(microseconds: 300);

  // late final String title;

  @override
  initState() {
    print('At Dashboard');
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Consumer<UserProfileProvider>(builder: (context, userProfileProvider, _) {
      var userProfileResponse = userProfileProvider.userProfileResponse;
      var profileData =
          userProfileResponse != null && userProfileResponse.data != null ? userProfileResponse.data : null;
      return Scaffold(
        drawer: CHWSideMenu(),
        appBar: DashboardHeaderWidget(context, profileData: profileData),
        // padding: const EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 0),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          child: SizedBox(
            height: size.height,
            child: ListView(
              // mainAxisAlignment: MainAxisAlignment.center,
              // mainAxisSize: MainAxisSize.min,
              // crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 17.sp,
                ),
                const DashboardDailyTasksWidget(),
                SizedBox(
                  height: 21.sp,
                ),
                const VisitDashboardWidget(),
                SizedBox(
                  height: 21.sp,
                ),
                const KnowledgeDashboardWidget(),
                SizedBox(
                  height: 21.sp,
                ),
                const TelehealthDashboardWidget(),
                // Row(
                //   children: [
                //     Expanded(
                //       child: Padding(
                //         padding: const EdgeInsets.only(top: 12.0),
                //         child: StaticLocalizedText(
                //           "Available Doctors",
                //           fontSize: 16.0,
                //           fontWeight: FontWeight.bold,
                //           fontColor: ColorConstants.blackColor,
                //         ),
                //       ),
                //     ),
                //     InkWell(
                //       onTap: () {
                //         Navigator.of(context).pushNamedAndRemoveUntil(RouteConstant.availableDoctorListScreenUI, (route) => true,
                //             arguments: widget.title);
                //       },
                //       child: Padding(
                //         padding: const EdgeInsets.only(top: 12.0),
                //         child: StaticLocalizedText(
                //           "view all >",
                //           fontColor: ColorConstants.appLightPrimaryColor,
                //         ),
                //       ),
                //     ),
                //   ],
                // ),
                const SizedBox(
                  height: 12.0,
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
