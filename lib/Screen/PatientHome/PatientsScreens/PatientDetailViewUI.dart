import 'package:chips_choice/chips_choice.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/InformationCard/informationCard.dart';
import 'package:taurus/Components/Text/StaticLocalizeText.dart';
import 'package:taurus/Model/PatientsModel/PatientDetailedResponseModel.dart';
import 'package:taurus/Provider/PatientsProvider/PatientsProvider.dart';
import 'package:taurus/Screen/PatientHome/Appointments/AppointmentsViewUI.dart';
import 'package:taurus/Screen/PatientHome/FamilyMemberScreens/FamilyMembersListView.dart';
import 'package:taurus/Screen/PatientHome/PatientsScreens/MedicalHistory/MedicalHistoryView.dart';
import 'package:taurus/Screen/PatientHome/PatientsScreens/PatientProfileEditView.dart';
import 'package:taurus/Screen/PatientHome/Prescriptions/GeneralPatientPrescriptionScreen.dart';
import 'package:taurus/Utils/Constants/ColorConstants.dart';
import 'package:taurus/Utils/globalvariables.dart';

import '../../../Components/Buttons/CustomFillButton.dart';

class PatientDetailViewUI extends StatefulWidget {
  final Future<dynamic> Function() handleRefresh;
  final bool isFamilyMember;

  const PatientDetailViewUI({super.key, required this.handleRefresh, this.isFamilyMember = false});

  @override
  State<PatientDetailViewUI> createState() => _PatientDetailViewUIState();
}

class _PatientDetailViewUIState extends State<PatientDetailViewUI> {
  @override
  Widget build(BuildContext context) {
    return Consumer<PatientsProvider>(builder: (context, patientsProvider, child) {
      var patientDetailedResponseModel = patientsProvider.patientDetailedResponseModel;
      var patientDetailedData =
          patientDetailedResponseModel != null ? patientsProvider.patientDetailedResponseModel?.data : null;
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: ListView(
          children: [
            _buildPatientProfileHeader(patientDetailedData),
            SizedBox(
              height: 18.sp,
            ),
            _buildButtonLayout(patientDetailedData),
            SizedBox(
              height: 15.sp,
            ),
            _buildPersonalInformation(patientDetailedData),
            // SizedBox(
            //   height: 18.sp,
            // ),
            // _buildInterests(patientDetailedData),
            SizedBox(
              height: 18.sp,
            ),
            _buildLocation(patientDetailedData),
            SizedBox(
              height: 50.sp,
            ),
          ],
        ),
      );
    });
  }

  Widget _buildPatientProfileHeader(PatientDetailedData? patientDetailData) {
    return Container(
      height: 170.sp,
      decoration:
          BoxDecoration(color: ColorConstants.appPrimaryColor, borderRadius: BorderRadius.circular(12.r)),
      child: Stack(
        children: [
          Positioned(
              bottom: 23.87.sp,
              right: -35.13.w,
              child: CircleAvatar(
                radius: 34.42.r,
                backgroundColor: ColorConstants.whiteColor.withOpacity(0.08),
              )),
          Positioned(
              bottom: -20.94.sp,
              right: -12.94.w,
              child: CircleAvatar(
                radius: 41.1.r,
                backgroundColor: ColorConstants.whiteColor.withOpacity(0.08),
              )),
          Positioned(
              bottom: -29.39.sp,
              right: 18.61.w,
              child: CircleAvatar(
                radius: 35.03.r,
                backgroundColor: ColorConstants.whiteColor.withOpacity(0.08),
              )),
          Padding(
            padding: EdgeInsets.only(left: 11.w, right: 15.w, top: 13.sp),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    widget.isFamilyMember || patientDetailData?.houseNo == null
                        ? const SizedBox()
                        : StaticLocalizedText(
                            'Household: ${patientDetailData?.houseNo}',
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                            fontColor: ColorConstants.whiteColor,
                          ),
                    userType == 'doctor'
                        ? SizedBox(
                            height: 20.sp,
                          )
                        : widget.isFamilyMember
                            ? Container(
                                height: 20.sp,
                                padding: EdgeInsets.symmetric(horizontal: 19.w),
                                decoration: BoxDecoration(
                                    color: Color(0xffff0000), borderRadius: BorderRadius.circular(50.r)),
                                child: Center(
                                  child: StaticLocalizedText(
                                    patientDetailData?.relation,
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w400,
                                    fontColor: ColorConstants.whiteColor,
                                    letterSpacing: -0.3,
                                  ),
                                ),
                              )
                            : CustomFilledButton(
                                width: 52.w,
                                height: 20.sp,
                                title: "Edit",
                                btnColor: ColorConstants.whiteColor,
                                borderRadius: BorderRadius.circular(50.r),
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                textColor: ColorConstants.appPrimaryColor,
                                onPressed: () {
                                  Navigator.of(context).push(CupertinoPageRoute(builder: (context) {
                                    return PatientProfileEditView(
                                        // patientId: patientData.id,
                                        );
                                  })).then((value) {
                                    if (value != null && value) {
                                      widget.handleRefresh();
                                    }
                                  });
                                },
                              )
                  ],
                ),
                SizedBox(
                  height: 2,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 50.r,
                      backgroundColor: ColorConstants.whiteColor,
                      child: CircleAvatar(
                        radius: 47.r,
                        backgroundColor: ColorConstants.appPrimaryColor,
                        backgroundImage: patientDetailData?.file != null &&
                                !patientDetailData!.file!.type!.contains('null')
                            ? Image.network(
                                patientDetailData!.file!.path!,
                                loadingBuilder:
                                    (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
                                  if (loadingProgress == null) {
                                    return child;
                                  } else {
                                    return const Center(
                                        child: CupertinoActivityIndicator(
                                      color: ColorConstants.whiteColor,
                                    ));
                                  }
                                },
                              ).image
                            : null,
                        child:
                            patientDetailData?.file == null || patientDetailData!.file!.type!.contains('null')
                                ? Icon(
                                    CupertinoIcons.profile_circled,
                                    color: ColorConstants.lightGray,
                                    size: 90,
                                  )
                                : null,
                      ),
                    ),
                    SizedBox(width: 16.w),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          StaticLocalizedText(
                            patientDetailData!.fullName ?? 'N/A',
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w500,
                            fontColor: ColorConstants.whiteColor,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(
                            height: 6.sp,
                          ),
                          StaticLocalizedText(
                            'Phone: ${patientDetailData.phoneNo}',
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w300,
                            fontColor: ColorConstants.whiteColor,
                          ),
                          SizedBox(
                            height: 9.sp,
                          ),
                          StaticLocalizedText(
                            'Email: ${patientDetailData.email}',
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w300,
                            fontColor: ColorConstants.whiteColor,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(
                            height: 9.sp,
                          ),
                          // StaticLocalizedText(
                          //   'CNIC: ${patientDetailData.cnic}',
                          //   fontSize: 12.sp,
                          //   fontWeight: FontWeight.w300,
                          //   fontColor: ColorConstants.whiteColor,
                          // ),
                        ],
                      ),
                    )
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildButtonLayout(PatientDetailedData? patientDetailData) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomFilledButton(
          width: 103.w,
          height: 29.sp,
          title: "Medical History",
          btnColor: ColorConstants.skyBlue.withOpacity(0.22),
          borderRadius: BorderRadius.circular(6.r),
          fontSize: 12.sp,
          fontWeight: FontWeight.w400,
          textColor: ColorConstants.appPrimaryColor,
          disableButton: true,
          onPressed: () {
            Navigator.of(context).push(CupertinoPageRoute(builder: (context) {
              return MedicalHistoryView(
                patientId: patientDetailData?.id,
              );
            }));
          },
        ),
        CustomFilledButton(
          width: 103.w,
          height: 29.sp,
          title: widget.isFamilyMember
              ? 'Edit Profile'
              : userType == 'user'
                  ? 'Family Member'
                  : "Appointments",
          btnColor: ColorConstants.skyBlue.withOpacity(0.22),
          borderRadius: BorderRadius.circular(6.r),
          fontSize: 12.sp,
          fontWeight: FontWeight.w400,
          textColor: ColorConstants.appPrimaryColor,
          onPressed: () {
            if (widget.isFamilyMember) {
              Navigator.of(context).push(CupertinoPageRoute(builder: (context) {
                return PatientProfileEditView(
                  isFamilyMember: widget.isFamilyMember,
                );
              })).then((value) {
                if (value != null && value) {
                  widget.handleRefresh();
                }
              });
            } else if (userType == "user") {
              Navigator.of(context).push(
                CupertinoPageRoute(builder: (context) {
                  return FamilyMembersListView();
                }),
              ).then((value) {
                widget.handleRefresh();
              });
            } else {
              Navigator.of(context).push(
                CupertinoPageRoute(builder: (context) {
                  return PatientAppointmentsScreen(
                    patientId: patientDetailData?.id,
                  );
                }),
              );
            }
          },
        ),
        CustomFilledButton(
          width: 103.w,
          height: 29.sp,
          title: "Prescription",
          btnColor: ColorConstants.skyBlue.withOpacity(0.22),
          borderRadius: BorderRadius.circular(6.r),
          fontSize: 12.sp,
          fontWeight: FontWeight.w400,
          textColor: ColorConstants.appPrimaryColor,
          onPressed: patientDetailData!.patientPrescriptions!.isNotEmpty || userType == 'doctor'
              ? () {
                  Navigator.of(context).push(CupertinoPageRoute(builder: (context) {
                    return GeneralPatientPrescriptionScreen(
                      patientId: patientDetailData.id,
                    );
                  }));
                }
              : null,
        ),
      ],
    );
  }

  Widget _buildPersonalInformation(PatientDetailedData? patientDetailData) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        StaticLocalizedText(
          'Personal Information',
          fontSize: 12.sp,
          fontWeight: FontWeight.w500,
        ),
        Row(
          children: [
            InformationCard(text: '${patientDetailData?.age ?? '-'} years'),
            Spacer(),
            InformationCard(text: patientDetailData?.gender ?? 'gender'),
          ],
        ),
        Row(
          children: [
            InformationCard(
                text: patientDetailData!.height != null
                    ? '${patientDetailData.height!.toStringAsFixed(2)} FT'
                    : '- FT'),
            Spacer(),
            InformationCard(text: '${patientDetailData.weight ?? '-'} KG'),
          ],
        ),
        Row(
          children: [
            InformationCard(text: '${patientDetailData.maritalStatus ?? 'marital status'}'),
            Spacer(),
            InformationCard(text: patientDetailData.bloodGroup ?? 'blood group'),
          ],
        ),
      ],
    );
  }

  Widget _buildInterests(PatientDetailedData? patientDetailedData) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        StaticLocalizedText(
          'Interest',
          fontSize: 12.sp,
          fontWeight: FontWeight.w500,
        ),
        InformationCard(
            width: MediaQuery.sizeOf(context).width,
            text: patientDetailedData!.interests!.isEmpty ? 'N/A' : null,
            child: patientDetailedData!.interests!.isNotEmpty
                ? ChipsChoice.single(
                    padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 12.sp),
                    wrapped: true,
                    spacing: 7.w,
                    runSpacing: 12.sp,
                    choiceItems: C2Choice.listFrom<String, Interests>(
                      source: patientDetailedData.interests!,
                      value: (i, v) => v.id.toString(),
                      label: (i, v) => v.title!,
                    ),
                    value: true,
                    onChanged: (val) {},
                    choiceBuilder: (context, index) {
                      var interests = patientDetailedData.interests?[index];
                      return Container(
                        height: 22.sp,
                        decoration: BoxDecoration(
                            color: ColorConstants.lightPurple, borderRadius: BorderRadius.circular(50.r)),
                        child: Align(
                          widthFactor: 1,
                          alignment: Alignment.center,
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 13.w),
                            child: StaticLocalizedText(
                              interests?.title ?? '',
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w300,
                              fontColor: ColorConstants.appPrimaryColor,
                            ),
                          ),
                        ),
                      );
                    },
                  )
                : null)
      ],
    );
  }

  Widget _buildLocation(PatientDetailedData? patientDetailedData) {
    Size size = MediaQuery.sizeOf(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        StaticLocalizedText(
          'Location',
          fontSize: 12.sp,
          fontWeight: FontWeight.w500,
        ),
        InformationCard(
          width: size.width,
          text: patientDetailedData?.city,
        ),
        InformationCard(
          width: size.width,
          text: patientDetailedData?.state,
        ),
        InformationCard(
          width: size.width,
          text: patientDetailedData?.country,
        )
      ],
    );
  }
}
