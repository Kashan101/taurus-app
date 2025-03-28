import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/Buttons/CustomFillButton.dart';
import 'package:taurus/Provider/AppointmentProvider/AppointmentProvider.dart';
import 'package:taurus/Provider/HouseholdProvider/houselholdProvider.dart';
import 'package:taurus/Provider/PatientsProvider/PatientsProvider.dart';
import 'package:taurus/Provider/TasksProvider/tasksProvider.dart';
import 'package:taurus/Provider/VisitsProvider/visitsProvider.dart';
import 'package:taurus/Screen/CHWHome/DailyTasksListView/TasksSurveyFormView/taskSurveyFormView.dart';
import 'package:taurus/Service/GeolocatorService/geolocatorService.dart';

import '../../../Components/CustomOutlineTextField/CustomOutlineTextField.dart';
import '../../../Components/CustomOutlineTextField/SearchDropdownTextField.dart';
import '../../../Components/CustomOutlineTextField/customTextArea.dart';
import '../../../Model/TasksModel/TasksResponseModel.dart';
import '../../../Utils/Constants/ColorConstants.dart';
import '../../../Utils/globalvariables.dart';
import '../../PatientHome/Dashboard/availableDoctorsListView.dart';

class AddVisitViewUI extends StatefulWidget {
  final bool fromVisits;

  const AddVisitViewUI({super.key, this.fromVisits = false});

  @override
  State<AddVisitViewUI> createState() => _AddVisitViewUIState();
}

class _AddVisitViewUIState extends State<AddVisitViewUI> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    // TODO: implement initState
    if (!kDebugMode) {
      getPosition();
    }
    super.initState();
  }

  getPosition() async {
    position = await GeoLocatorService().determinePosition();
    print("Position:: ${position?.latitude}, ${position?.longitude}");
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Consumer4<HouseholdProvider, PatientsProvider, TasksProvider, VisitsProvider>(
          builder: (context, householdProvider, patientsProvider, tasksProvider, visitsProvider, child) {
        return Form(
          key: _formKey,
          child: ListView(
            children: [
              SearchDropDown(
                  selectedItem: householdProvider.household,
                  hintText: 'House Hold*',
                  onChange: (dynamic value) {
                    householdProvider.setHousehold = value;
                    print("HouseHold:: ${householdProvider.household}");
                    patientsProvider.setPatientId = -1;
                  },
                  validator: (value) => value != null ? null : 'Please select HouseHold',
                  items: householdProvider.setHouseHoldList()),
              SizedBox(
                height: 12.sp,
              ),
              SearchDropDown(
                enabled: householdProvider.household != null ? true : false,
                helperText: householdProvider.household == null ? 'Select Household to enable' : null,
                selectedItem: patientsProvider.selectedPatientName,
                hintText: 'Patient name*',
                onChange: (dynamic value) {
                  var patientId = patientsProvider.filteredPatientsList
                      .firstWhere((element) => element.fullName == value)
                      .id;
                  patientsProvider.setPatientId = patientId!;
                  // print("HouseHold:: ${householdProvider.household}");
                },
                validator: (value) => value != null ? null : 'Please select patient',
                items: patientsProvider.filteredPatientsList
                    .where((element) => element.houseNo == (householdProvider.household ?? element.houseNo))
                    .map((e) => e.fullName)
                    .toList(),
              ),
              SizedBox(
                height: 12.sp,
              ),
              SearchDropDown(
                enabled: widget.fromVisits ? true : false,
                selectedItem: tasksProvider.selectedTaskId != null
                    ? tasksProvider.newTasksResponseModel?.data
                        ?.firstWhere((element) => element.task?.id == tasksProvider.selectedTaskId,
                            orElse: () {
                          return TasksData();
                        })
                        .task
                        ?.title
                    : null,
                hintText: 'Task',
                onChange: (dynamic value) {
                  var taskId = tasksProvider.newTasksResponseModel?.data
                      ?.firstWhere((element) => element.task?.title == value)
                      .task
                      ?.id;
                  tasksProvider.setTaskId = taskId!;
                  print("Task:: $taskId");
                },
                validator: (value) => value != null ? null : 'Please select Task',
                items: tasksProvider.newTasksResponseModel?.data
                        ?.where((element) => element.task != null)
                        .map((e) => e.task?.title)
                        .toList() ??
                    [],
              ),
              SizedBox(
                height: 12.sp,
              ),
              CustomOutlineTextFormField(
                readOnly: true,
                hintText: "",
                controller: visitsProvider.currentDateController,
                keyboardType: TextInputType.text,
                validator: (value) => value!.isNotEmpty ? null : 'Enter from date',
              ),
              SizedBox(
                height: 12.sp,
              ),
              CustomTextArea(
                height: 156.sp,
                // innerPadding: 10.0,
                hintText: "Write detail",
                controller: visitsProvider.detailTextController,
                keyboardType: TextInputType.text,
                validator: (value) => value!.isNotEmpty ? null : 'Enter detail',
                // maxLines: 1,
              ),
              SizedBox(
                height: 26.sp,
              ),
              visitsProvider.isLoading
                  ? const CupertinoActivityIndicator()
                  : CustomFilledButton(
                      height: 54.sp,
                      title: widget.fromVisits ? 'Save' : 'Continue',
                      textColor: ColorConstants.whiteColor,
                      // borderColor: ColorConstants.appPrimaryColor,
                      btnColor: ColorConstants.appPrimaryColor,
                      borderRadius: BorderRadius.circular(12.r),
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          var task = tasksProvider.tasksResponseModel?.data
                              ?.firstWhere((element) => element.task?.id == tasksProvider.selectedTaskId)
                              .task;
                          if (widget.fromVisits || task?.type?.toLowerCase() == 'campaign') {
                            visitsProvider.addVisitDirectly(context,
                                household: householdProvider.household,
                                taskId: tasksProvider.selectedTaskId.toString(),
                                patientId: patientsProvider.selectedPatientId);
                          } else {
                            visitsProvider.setVisitResponse(
                                household: householdProvider.household,
                                taskId: tasksProvider.selectedTaskId.toString(),
                                patientId: patientsProvider.selectedPatientId);

                            if (task?.type?.toLowerCase() == 'booking') {
                              context.read<AppointmentProvider>().setIsFromVisit = true;
                              Navigator.of(context).push(
                                CupertinoPageRoute(builder: (context) {
                                  return const AvailableDoctorListScreen();
                                }),
                              );
                            } else if (task?.type?.toLowerCase() == 'survey') {
                              Navigator.of(context).push(
                                CupertinoPageRoute(builder: (context) {
                                  return TaskSurveyFormView(
                                    surveyId: task?.surveyId,
                                    surveyName: task?.title,
                                  );
                                }),
                              );
                            }
                          }
                        }
                      },
                    ),
            ],
          ),
        );
      }),
    );
  }
}
