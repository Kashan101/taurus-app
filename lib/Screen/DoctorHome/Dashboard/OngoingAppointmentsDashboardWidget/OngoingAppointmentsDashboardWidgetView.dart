import 'package:flutter/cupertino.dart';
import 'package:taurus/Model/AppointmentModel/AppointmentResponseModel.dart';
import 'package:taurus/Screen/DoctorHome/Dashboard/OngoingAppointmentsDashboardWidget/ongoingAppointmentsDashboardWidgetViewUI.dart';
import 'package:taurus/Utils/HelperFunction/AppointmentStatus.dart';
import 'package:taurus/Utils/HelperFunction/HelperFunction.dart';
import 'package:taurus/Utils/globalvariables.dart';

import '../../../../Model/AppointmentModel/DoctorOngoingAppointmentsResponseModel.dart';
import '../../../../Service/Api/ApiCallResponse.dart';
import '../../../../Service/AppointmentService/AppointmentService.dart';

class OngoingAppointmentsDashboardWidgetView extends StatefulWidget {
  const OngoingAppointmentsDashboardWidgetView({super.key});

  @override
  State<OngoingAppointmentsDashboardWidgetView> createState() =>
      _OngoingAppointmentsDashboardWidgetViewState();
}

class _OngoingAppointmentsDashboardWidgetViewState extends State<OngoingAppointmentsDashboardWidgetView> {
  Future<ApiCallResponse<AppointmentResponseModel>>? _getOngoingAppointments;

  @override
  void initState() {
    // TODO: implement initState

    var params =
        '?doctor_id=$userProfileId&status=${AppointmentStatus.Booked.name}&Date=${HelperFunction().formatDate(DateTime.now().toString())}';
    _getOngoingAppointments =
        AppointmentService().getAppointments(context, prams: params, isOngoingAppointments: true);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.sizeOf(context);
    return FutureBuilder<ApiCallResponse<AppointmentResponseModel>?>(
        future: _getOngoingAppointments,
        builder: (context, AsyncSnapshot<ApiCallResponse<AppointmentResponseModel>?> snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CupertinoActivityIndicator());
          } else if (snapshot.hasError) {
            return SizedBox();
          } else {
            return OngoingAppointmentsDashboardWidgetViewUI();
          }
        });
  }
}
