import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taurus/Components/CustomAppBarWidget/CustomAppBarWidget.dart';
import 'package:taurus/Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import 'package:taurus/Model/AppointmentModel.dart';
import 'package:taurus/Screen/PatientHome/Appointments/CancelledAppointmentsTabUI.dart';
import 'package:taurus/Screen/PatientHome/Appointments/CompletedAppointmentsTabUI.dart';
import 'package:taurus/Screen/PatientHome/Appointments/UpcomingAppointmentsTabUI.dart';
import 'package:taurus/Utils/HelperFunction/HelperFunction.dart';
import 'package:taurus/Utils/globalvariables.dart';

import '../../../Components/SideMenu/chw_side_menu.dart';
import '../../../Components/SideMenu/patient_side_menu.dart';
import '../../../Components/Text/StaticLocalizeText.dart';
import '../../../Utils/Constants/ColorConstants.dart';
import '../../../Utils/Constants/RouteConstants.dart';

class PatientAppointmentsScreen extends StatefulWidget {
  final int? patientId;
  var data;

  PatientAppointmentsScreen({super.key, this.data, this.patientId});

  @override
  State<PatientAppointmentsScreen> createState() => _PatientAppointmentsScreennState();
}

class _PatientAppointmentsScreennState extends State<PatientAppointmentsScreen> {
  late final Object title;

  @override
  initState() {
    super.initState();
    title = widget.data?["title"] ?? userType;
  }

  final animationDuration = const Duration(microseconds: 300);

  TabController? tabController;

  @override
  Widget build(BuildContext context) {
    return CustomBackgroundLayer(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        drawer: HelperFunction().getDrawer(context),
        appBar: CustomAppBarWidget(
          title: 'My Appointments',
          showBackButton: userType != 'user' && widget.patientId != null ? true : false,
          showActions: false,
        ),
        body: DefaultTabController(
          length: 3,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TabBar(
                indicatorWeight: 3.sp,
                indicatorSize: TabBarIndicatorSize.tab,
                labelStyle: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
                tabs: const [
                  Tab(
                    // icon: Icon(Icons.directions_car),
                    text: "Upcoming",
                  ),
                  Tab(
                    // icon: Icon(Icons.directions_transit),
                    text: "Completed",
                  ),
                  Tab(
                    // icon: Icon(Icons.directions_bike),
                    text: "Cancelled",
                  ),
                ],
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    UpcomingAppointmentsTabUI(
                      patientId: widget.patientId,
                    ),
                    CompletedAppointmentsTabUI(patientId: widget.patientId),
                    CancelledAppointmentsTabUI(patientId: widget.patientId)
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
