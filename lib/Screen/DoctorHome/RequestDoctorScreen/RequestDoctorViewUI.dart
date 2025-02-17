import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:sep3/Components/Text/StaticLocalizeText.dart';
import 'package:sep3/Provider/DoctorProvider/DoctorProvider.dart';
import 'package:sep3/Provider/UserProfileProvider/UserProfileProvider.dart';
import 'package:sep3/Screen/DoctorHome/RequestDoctorScreen/FamilyMembersBottomSheetUI.dart';
import 'package:sep3/Utils/globalvariables.dart';

import '../../../Components/Buttons/CustomFillButton.dart';
import '../../../Components/CustomAudioWidget/customAudioWidget.dart';
import '../../../Components/CustomOutlineTextField/SearchDropdownTextField.dart';
import '../../../Components/CustomOutlineTextField/customTextArea.dart';
import '../../../Provider/HouseholdProvider/houselholdProvider.dart';
import '../../../Provider/PatientsProvider/PatientsProvider.dart';
import '../../../Utils/Constants/ColorConstants.dart';

class RequestDoctorViewUI extends StatefulWidget {
  const RequestDoctorViewUI({super.key});

  @override
  State<RequestDoctorViewUI> createState() => _RequestDoctorViewUIState();
}

class _RequestDoctorViewUIState extends State<RequestDoctorViewUI> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Consumer3<HouseholdProvider, PatientsProvider, DoctorProvider>(
          builder: (context, householdProvider, patientsProvider, doctorProvider, child) {
        return Form(
          key: _formKey,
          child: ListView(
            children: [
              userType == 'user'
                  ? SizedBox()
                  : SearchDropDown(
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
              userType == 'user'
                  ? SizedBox()
                  : SearchDropDown(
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
                          .where((element) =>
                              element.houseNo == (householdProvider.household ?? element.houseNo))
                          .map((e) => e.fullName)
                          .toList(),
                    ),
              _buildEmergencySection(doctorProvider),
              SearchDropDown(
                selectedItem: null,
                hintText: 'Doctor Category * ڈاکٹر کیٹیگری',
                onChange: (dynamic value) {
                  var specializationId = doctorProvider.specializationsResponse?.data
                      ?.firstWhere((element) => element.title == value)
                      .id;
                  doctorProvider.setSpecializationId = specializationId!;
                  print("specializationId:: ${specializationId}");
                },
                validator: (value) => value != null ? null : 'Please select category',
                items: doctorProvider.specializationsResponse!.data!.map((e) => e.title).toList(),
              ),
              SizedBox(
                height: 12.sp,
              ),
              SizedBox(
                height: 12.sp,
              ),
              CustomTextArea(
                height: 156.sp,
                borderRadius: 12.r,
                hintText:
                    "Write a short detail why you are requesting\nایک مختصر تفصیل لکھیں کہ آپ کیوں درخواست کر رہے ہیں۔",
                controller: doctorProvider.detailTextController,
                keyboardType: TextInputType.text,
                validator: (value) => value!.isNotEmpty ? null : 'Enter detail',
                // maxLines: 1,
              ),
              SizedBox(
                height: 16.sp,
              ),
              _buildAudioWidget(),
              userType == 'user'
                  ? Padding(
                      padding: EdgeInsets.only(top: 21.sp),
                      child: Theme(
                        data: Theme.of(context).copyWith(
                          listTileTheme: const ListTileThemeData(
                              horizontalTitleGap: 0,
                              contentPadding: EdgeInsets.zero,
                              minLeadingWidth: 0,
                              minVerticalPadding: 0),
                        ),
                        child: CheckboxListTile(
                            enableFeedback: true,
                            dense: true,
                            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            controlAffinity: ListTileControlAffinity.leading,
                            activeColor: ColorConstants.appPrimaryColor,
                            title: StaticLocalizedText(
                              'For family Member',
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                            ),
                            value: doctorProvider.isForFamilyMember,
                            onChanged: (val) {
                              showModalBottomSheet(
                                  backgroundColor: ColorConstants.whiteColor,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.vertical(top: Radius.circular(14.r))),
                                  isDismissible: true,
                                  showDragHandle: true,
                                  context: context,
                                  builder: (_) {
                                    return FamilyMembersBottomSheetUI();
                                  }).then((value) {
                                if (value != null) {
                                  doctorProvider.setForFamilyMember(value);
                                }
                              });
                            }),
                      ),
                    )
                  : SizedBox(),
              SizedBox(
                height: 26.sp,
              ),
              doctorProvider.isLoading
                  ? CupertinoActivityIndicator()
                  : CustomFilledButton(
                      height: 54.sp,
                      title: 'Save',
                      textColor: ColorConstants.whiteColor,
                      // borderColor: ColorConstants.appPrimaryColor,
                      btnColor: ColorConstants.appPrimaryColor,
                      borderRadius: BorderRadius.circular(12.r),
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          if (userType == 'user') {
                            var userData = context.read<UserProfileProvider>().getUserProfile();
                            householdProvider.setHousehold = userData?.houseNo;
                          }
                          doctorProvider.requestADoctor(context,
                              household: householdProvider.household,
                              patientId: doctorProvider.isForFamilyMember
                                  ? patientsProvider.selectedFamilyMemberId
                                  : userType == 'user'
                                      ? userProfileId
                                      : patientsProvider.selectedPatientId);
                        }
                      },
                    ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildEmergencySection(DoctorProvider doctorProvider) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 16.sp),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          StaticLocalizedText(
            'Is it an Emergency? کیا یہ ایمرجنسی ہے؟',
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
          ),
          Row(
            children: [
              Flexible(
                  child: Theme(
                data: Theme.of(context).copyWith(
                  listTileTheme: const ListTileThemeData(
                      horizontalTitleGap: 0,
                      contentPadding: EdgeInsets.zero,
                      minLeadingWidth: 0,
                      minVerticalPadding: 0),
                ),
                child: RadioListTile(
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    dense: true,
                    activeColor: ColorConstants.appPrimaryColor,
                    title: StaticLocalizedText(
                      'Yes',
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                      fontColor: ColorConstants.lightGray,
                    ),
                    value: doctorProvider.isEmergency,
                    groupValue: true,
                    onChanged: (val) {
                      doctorProvider.setEmergency();
                    }),
              )),
              Flexible(
                  child: Theme(
                data: Theme.of(context).copyWith(
                  listTileTheme: const ListTileThemeData(
                      horizontalTitleGap: 0,
                      contentPadding: EdgeInsets.zero,
                      minLeadingWidth: 0,
                      minVerticalPadding: 0),
                ),
                child: RadioListTile(
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    dense: true,
                    activeColor: ColorConstants.appPrimaryColor,
                    title: StaticLocalizedText(
                      'No',
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                      fontColor: ColorConstants.lightGray,
                    ),
                    value: doctorProvider.isEmergency,
                    groupValue: false,
                    onChanged: (val) {
                      doctorProvider.setEmergency();
                    }),
              )),
            ],
          )
        ],
      ),
    );
  }

  bool startRecording = false;

  setRecording() {
    setState(() {
      startRecording = !startRecording;
    });
  }

  Widget _buildAudioWidget() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            InkWell(
              onTap: () {
                setRecording();
              },
              child: Container(
                width: 34.sp,
                height: 34.sp,
                decoration: BoxDecoration(shape: BoxShape.circle, color: ColorConstants.appPrimaryColor),
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 9.sp),
                  child: FittedBox(
                    child: Icon(
                      CupertinoIcons.mic_fill,
                      color: ColorConstants.whiteColor,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(
              width: 9.sp,
            ),
            StaticLocalizedText(
              'Upload Audio',
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              fontColor: ColorConstants.blackColor,
            ),
          ],
        ),
        startRecording
            ? const Padding(
                padding: EdgeInsets.only(top: 8.0),
                child: CustomAudioWidget(
                  isRecordMode: true,
                ),
              )
            : SizedBox()
      ],
    );
  }
}
