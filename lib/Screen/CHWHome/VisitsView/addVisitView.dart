import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Model/PatientsModel/PatientsResponseModel.dart';
import 'package:taurus/Model/TasksModel/TasksResponseModel.dart';
import 'package:taurus/Provider/VisitsProvider/visitsProvider.dart';
import 'package:taurus/Service/PatientServices/PatientServices.dart';
import 'package:taurus/Service/TasksServices/tasksServices.dart';

import '../../../Components/Buttons/customBackButton.dart';
import '../../../Components/CustomAppBarWidget/CustomAppBarWidget.dart';
import '../../../Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import '../../../Components/Text/StaticLocalizeText.dart';
import '../../../Model/HouseholdModel/householdResponseModel.dart';
import '../../../Provider/HouseholdProvider/houselholdProvider.dart';
import '../../../Provider/PatientsProvider/PatientsProvider.dart';
import '../../../Service/Api/ApiCallResponse.dart';
import '../../../Service/HouseholdServices/HouseholdServices.dart';
import '../../../Utils/Constants/AssetsConstants.dart';
import '../../../Utils/Constants/ColorConstants.dart';
import 'addVisitViewUI.dart';

class AddVisitPage extends StatefulWidget {
  final bool fromVisits;

  const AddVisitPage({super.key, this.fromVisits = false});

  @override
  State<AddVisitPage> createState() => _AddVisitPageState();
}

class _AddVisitPageState extends State<AddVisitPage> {
  Future<ApiCallResponse<HouseHoldResponseModel>>? _getHouseholds;
  Future<ApiCallResponse<PatientsResponseModel>>? _getPatients;
  Future<ApiCallResponse<TasksResponseModel>>? _getTasks;
  Future<List<ApiCallResponse<dynamic>>>? apisList;

  @override
  void initState() {
    // TODO: implement initState
    _getHouseholds = HouseholdServices().getHouseholdList(context);
    _getPatients = PatientServices().getPatients(context);
    _getTasks = TasksServices().getTasksList(context, isToday: true);
    apisList = Future.wait([_getHouseholds!, _getPatients!, _getTasks!]);
    super.initState();
  }

  Future _handleRefresh() async {
    print("Refreshing");
    setState(() {
      _getHouseholds = HouseholdServices().getHouseholdList(context);
      _getPatients = PatientServices().getPatients(context);
      _getTasks = TasksServices().getTasksList(context, isToday: true);
      apisList = Future.wait([_getHouseholds!, _getPatients!, _getTasks!]);
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvoked: (val) {
        context.read<HouseholdProvider>().setHousehold = null;
        context.read<PatientsProvider>().resetProvider();
        context.read<VisitsProvider>().resetProvider();
      },
      child: CustomBackgroundLayer(
          child: RefreshIndicator(
        onRefresh: _handleRefresh,
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: CustomAppBarWidget(
              title: 'Add Visit',
              showBackButton: true,
              onBack: () {
                context.read<HouseholdProvider>().setHousehold = null;
                context.read<PatientsProvider>().resetProvider();
                Navigator.pop(context);
              }),
          body: FutureBuilder<List<ApiCallResponse<dynamic>>?>(
              future: apisList,
              builder: (context, AsyncSnapshot<List<ApiCallResponse<dynamic>>?> snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CupertinoActivityIndicator());
                } else {
                  return AddVisitViewUI(
                    fromVisits: widget.fromVisits,
                  );
                }
              }),
        ),
      )),
    );
  }
}
