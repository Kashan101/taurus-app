import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:sep3/Components/AppNetworkImage/AppNetworkImage.dart';
import 'package:sep3/Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import 'package:sep3/Components/SideMenu/patient_side_menu.dart';
import 'package:sep3/Provider/AppointmentProvider/AppointmentProvider.dart';
import 'package:sep3/Provider/DoctorProvider/DoctorProvider.dart';
import 'package:sep3/Provider/UserProfileProvider/UserProfileProvider.dart';
import 'package:sep3/Screen/CHWHome/DailyTasksListView/dashboardDailyTasksWidget.dart';
import 'package:sep3/Screen/CHWHome/KnowledgeView/knowledgeDashboardWidget.dart';
import 'package:sep3/Screen/CHWHome/TelehealthView/telehealthDashboardWidget.dart';
import 'package:sep3/Screen/PatientHome/Dashboard/UserMessages/dashboardUserMessagesWidget.dart';
import '../../../Components/Buttons/CustomFillButton.dart';
import '../../../Components/CustomAppBarWidget/DashboardHeaderWidget.dart';
import '../../../Components/Text/StaticLocalizeText.dart';
import '../../../Utils/Constants/AssetsConstants.dart';
import '../../../Utils/Constants/ColorConstants.dart';
import '../../../Utils/Constants/RouteConstants.dart';
import 'package:sep3/Utils/globalvariables.dart' as globals;

import 'PatientUpcomingAppointment.dart';

class DashboardPatientScreen extends StatefulWidget {
  const DashboardPatientScreen({super.key, required this.title});

  final Object title;

  @override
  State<DashboardPatientScreen> createState() => _DashboardPatientScreenState();
}

class _DashboardPatientScreenState extends State<DashboardPatientScreen> {
  final animationDuration = const Duration(microseconds: 300);

  late final Object title;

  @override
  initState() {
    super.initState();
    title = widget.title;
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return CustomBackgroundLayer(
      child: Consumer<UserProfileProvider>(builder: (context, userProfileProvider, _) {
        var userProfileResponse = userProfileProvider.userProfileResponse;
        var profileData =
            userProfileResponse != null && userProfileResponse.data != null ? userProfileResponse.data : null;
        return Scaffold(
          drawer: const PatientSideMenu(),
          backgroundColor: Colors.transparent,
          appBar: DashboardHeaderWidget(context, profileData: profileData),
          // padding: const EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 0),
          body: Padding(
            padding: const EdgeInsets.fromLTRB(12.0, 0.0, 12.0, 0),
            child: ListView(
              // mainAxisAlignment: MainAxisAlignment.center,
              // mainAxisSize: MainAxisSize.min,
              // crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 12.sp),
                PatientUpcomingAppointment(),
                SizedBox(height: 12.sp),
                const DashboardUserMessagesWidget(),
                // SizedBox(height: 37.sp),
                // const KnowledgeDashboardWidget(),
                SizedBox(height: 37.sp),
                const TelehealthDashboardWidget(),
              ],
            ),
          ),
        );
      }),
    );
  }
}
