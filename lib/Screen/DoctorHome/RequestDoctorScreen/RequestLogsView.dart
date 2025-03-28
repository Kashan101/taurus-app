import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:taurus/Components/CustomAppBarWidget/CustomAppBarWidget.dart';
import 'package:taurus/Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import 'package:taurus/Model/RequestModel/RequestLogResponseModel.dart';
import 'package:taurus/Service/RequestLogServices/RequestLogServices.dart';

import '../../../Model/DoctorModel/SpecializationsResponseModel.dart';
import '../../../Service/Api/ApiCallResponse.dart';
import '../../../Service/DoctorService/SpecializationsService.dart';
import 'RequestLogsViewUI.dart';

class RequestLogsView extends StatefulWidget {
  const RequestLogsView({super.key});

  @override
  State<RequestLogsView> createState() => _RequestLogsViewState();
}

class _RequestLogsViewState extends State<RequestLogsView> {
  Future<ApiCallResponse<RequestLogsResponseModel>>? _getRequestLogs;
  Future<ApiCallResponse<SpecializationsResponseModel>>? _getSpecializations;
  Future<List<ApiCallResponse<dynamic>>>? apisList;

  @override
  void initState() {
    // TODO: implement initState
    _getRequestLogs = RequestLogServices().getRequestLogs(context);
    _getSpecializations = SpecializationsService().getSpecializations(context);
    apisList = Future.wait([_getRequestLogs!, _getSpecializations!]);
    super.initState();
  }

  Future<void> _handleRefresh() async {
    setState(() {
      _getRequestLogs = RequestLogServices().getRequestLogs(context);
      _getSpecializations = SpecializationsService().getSpecializations(context);
      apisList = Future.wait([_getRequestLogs!, _getSpecializations!]);
    });
  }

  @override
  Widget build(BuildContext context) {
    return CustomBackgroundLayer(
        child: Scaffold(
      backgroundColor: Colors.transparent,
      appBar: CustomAppBarWidget(title: 'Request Log', showBackButton: true),
      body: FutureBuilder<List<ApiCallResponse<dynamic>>?>(
          future: apisList,
          builder: (context, AsyncSnapshot<List<ApiCallResponse<dynamic>>?> snapshot) {
            if (!snapshot.hasData) {
              return const Center(child: CupertinoActivityIndicator());
            } else if (snapshot.hasError) {
              return SizedBox();
            } else {
              return RequestLogsViewUI();
            }
          }),
    ));
  }
}
