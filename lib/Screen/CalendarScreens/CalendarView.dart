import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:taurus/Components/CustomAppBarWidget/CustomAppBarWidget.dart';
import 'package:taurus/Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import 'package:taurus/Model/AppointmentModel/AppointmentResponseModel.dart';
import 'package:taurus/Screen/CalendarScreens/CalendarViewUI.dart';
import 'package:taurus/Service/AppointmentService/AppointmentService.dart';
import 'package:taurus/Utils/globalvariables.dart';

import '../../Service/Api/ApiCallResponse.dart';

class CalendarView extends StatefulWidget {
  const CalendarView({super.key});

  @override
  State<CalendarView> createState() => _CalendarViewState();
}

class _CalendarViewState extends State<CalendarView> {
  Future<ApiCallResponse<AppointmentResponseModel>>? _getAppointments;

  //
  @override
  void initState() {
    // TODO: implement initState
    _getAppointments = AppointmentService().getAppointments(context, prams: '?chw_id=$userProfileId');
    super.initState();
  }

  Future _handleRefresh() async {
    print("Refreshing");
    setState(() {
      _getAppointments = AppointmentService().getAppointments(context, prams: '?chw_id=$userProfileId');
    });
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: _handleRefresh,
      child: CustomBackgroundLayer(
          child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: CustomAppBarWidget(
          title: 'Calendar',
          showBackButton: true,
        ),
        body: FutureBuilder<ApiCallResponse<AppointmentResponseModel>?>(
            future: _getAppointments,
            builder: (context, AsyncSnapshot<ApiCallResponse<AppointmentResponseModel>?> snapshot) {
              if (!snapshot.hasData) {
                return Center(child: CupertinoActivityIndicator());
              } else {
                return CalendarViewUI();
              }
            }),
      )),
    );
  }
}
