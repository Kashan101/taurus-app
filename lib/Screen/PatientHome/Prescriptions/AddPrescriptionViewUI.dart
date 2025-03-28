import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/Buttons/CounterWidget.dart';
import 'package:taurus/Components/Buttons/CustomFillButton.dart';
import 'package:taurus/Components/CustomAppBarWidget/CustomAppBarWidget.dart';
import 'package:taurus/Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import 'package:taurus/Components/CustomExpandableTile/customExpandableTile.dart';
import 'package:taurus/Components/CustomOutlineTextField/CustomOutlineTextField.dart';
import 'package:taurus/Components/CustomOutlineTextField/customTextArea.dart';
import 'package:taurus/Components/ShowToast/ShowToast.dart';
import 'package:taurus/Components/Text/StaticLocalizeText.dart';
import 'package:taurus/Provider/PrescriptionProvider/PrescriptionProvider.dart';
import 'package:taurus/Utils/Constants/ColorConstants.dart';

class AddPrescriptionViewUI extends StatefulWidget {
  final int? patientId;
  final int? appointmentId;

  const AddPrescriptionViewUI({super.key, this.patientId, this.appointmentId});

  @override
  State<AddPrescriptionViewUI> createState() => _AddPrescriptionViewUIState();
}

class _AddPrescriptionViewUIState extends State<AddPrescriptionViewUI> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final GlobalKey<FormState> followUpFormKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return CustomBackgroundLayer(
        child: Consumer<PrescriptionProvider>(builder: (context, prescriptionProvider, child) {
      return Scaffold(
        backgroundColor: Colors.transparent,
        appBar: CustomAppBarWidget(
            title: 'Create Prescription',
            showBackButton: true,
            onBack: () {
              prescriptionProvider.resetAll();
              Navigator.pop(context);
            }),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: ListView(
            children: [
              _buildDiagnosticsSection(prescriptionProvider),
              SizedBox(
                height: 15.sp,
              ),
              _buildTestsSection(prescriptionProvider),
              SizedBox(
                height: 15.sp,
              ),
              _buildMedicationSection(prescriptionProvider),
              SizedBox(
                height: 15.sp,
              ),
              _buildFollowUpSection(prescriptionProvider),
              SizedBox(
                height: 30.sp,
              ),
              prescriptionProvider.isLoading
                  ? CupertinoActivityIndicator(
                      color: ColorConstants.blackColor,
                    )
                  : CustomFilledButton(
                      height: 39.sp,
                      title: 'Add prescription',
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      borderRadius: BorderRadius.circular(12.r),
                      onPressed: () {
                        if (prescriptionProvider.prescriptionStep.length == 4) {
                          prescriptionProvider.addPrescription(context,
                              patientId: widget.patientId, appointmentId: widget.appointmentId);
                        } else {
                          ShowToast().showToast(context, 'Save all steps to continue', error: true);
                        }
                      },
                    ),
              SizedBox(
                height: 30.sp,
              ),
            ],
          ),
        ),
      );
    }));
  }

  _buildDiagnosticsSection(PrescriptionProvider prescriptionProvider) {
    return CustomExpandableTile(
        isSaved: prescriptionProvider.prescriptionStep.contains(1) ? true : false,
        title: 'Diagnostics',
        initialExpand: true,
        secondChild: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.sp),
          child: Column(
            children: [
              CustomOutlineTextFormField(
                controller: prescriptionProvider.diagnosticsController,
                fontSize: 12.sp,
                borderRadius: 7.r,
                hintText: 'Enter here',
                suffixIcon: InkWell(
                  onTap: () {
                    if (prescriptionProvider.diagnosticsController.text.isNotEmpty) {
                      prescriptionProvider
                          .addDiagnostic(prescriptionProvider.diagnosticsController.text.trim());
                      prescriptionProvider.diagnosticsController.clear();
                    }
                  },
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        CupertinoIcons.add_circled_solid,
                        color: ColorConstants.appPrimaryColor,
                        size: 9.sp,
                      ),
                      StaticLocalizedText(
                        'Add',
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        fontColor: ColorConstants.appPrimaryColor,
                      )
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: 15.sp,
              ),
              prescriptionProvider.diagnostics.isNotEmpty
                  ? GridView.builder(
                      shrinkWrap: true,
                      padding: EdgeInsets.only(bottom: 15.sp),
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2, mainAxisExtent: 15.sp, mainAxisSpacing: 14.w),
                      itemCount: prescriptionProvider.diagnostics.length,
                      itemBuilder: (context, index) {
                        return Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CircleAvatar(
                              radius: 3.r,
                              backgroundColor: ColorConstants.appPrimaryColor,
                            ),
                            SizedBox(
                              width: 9.w,
                            ),
                            Expanded(
                              child: StaticLocalizedText(
                                prescriptionProvider.diagnostics[index],
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                fontColor: ColorConstants.lightGray,
                                overflow: TextOverflow.ellipsis,
                              ),
                            )
                          ],
                        );
                      })
                  : SizedBox(),
              CustomFilledButton(
                height: 27.sp,
                title: 'Save',
                fontSize: 12.sp,
                fontWeight: FontWeight.w700,
                borderRadius: BorderRadius.circular(7.r),
                onPressed: () {
                  if (prescriptionProvider.diagnostics.isNotEmpty) {
                    prescriptionProvider.addPrescriptionStep(1);
                    ShowToast().showToast(context, 'Diagnostics Saved');
                  } else {
                    ShowToast().showToast(context, 'Add Diagnostics', error: true);
                  }
                },
              ),
              SizedBox(
                height: 5.sp,
              ),
            ],
          ),
        ));
  }

  _buildTestsSection(PrescriptionProvider prescriptionProvider) {
    return CustomExpandableTile(
        isSaved: prescriptionProvider.prescriptionStep.contains(2) ? true : false,
        title: 'Test',
        initialExpand: false,
        secondChild: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.sp),
          child: Column(
            children: [
              CustomOutlineTextFormField(
                controller: prescriptionProvider.testController,
                fontSize: 12.sp,
                borderRadius: 7.r,
                hintText: 'Enter here',
                suffixIcon: InkWell(
                  onTap: () {
                    if (prescriptionProvider.testController.text.isNotEmpty) {
                      prescriptionProvider.addTests(prescriptionProvider.testController.text.trim());
                      prescriptionProvider.testController.clear();
                    }
                  },
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        CupertinoIcons.add_circled_solid,
                        color: ColorConstants.appPrimaryColor,
                        size: 9.sp,
                      ),
                      StaticLocalizedText(
                        'Add',
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        fontColor: ColorConstants.appPrimaryColor,
                      )
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: 15.sp,
              ),
              prescriptionProvider.tests.isNotEmpty
                  ? GridView.builder(
                      shrinkWrap: true,
                      padding: EdgeInsets.only(bottom: 15.sp),
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2, mainAxisExtent: 15.sp, mainAxisSpacing: 14.w),
                      itemCount: prescriptionProvider.tests.length,
                      itemBuilder: (context, index) {
                        return Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CircleAvatar(
                              radius: 3.r,
                              backgroundColor: ColorConstants.appPrimaryColor,
                            ),
                            SizedBox(
                              width: 9.w,
                            ),
                            Expanded(
                              child: StaticLocalizedText(
                                prescriptionProvider.tests[index],
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                fontColor: ColorConstants.lightGray,
                                overflow: TextOverflow.ellipsis,
                              ),
                            )
                          ],
                        );
                      })
                  : SizedBox(),
              CustomFilledButton(
                height: 27.sp,
                title: 'Save',
                fontSize: 12.sp,
                fontWeight: FontWeight.w700,
                borderRadius: BorderRadius.circular(7.r),
                onPressed: () {
                  if (prescriptionProvider.tests.isNotEmpty) {
                    prescriptionProvider.addPrescriptionStep(2);
                    ShowToast().showToast(context, 'Tests Saved');
                  } else {
                    ShowToast().showToast(context, 'Add Tests', error: true);
                  }
                },
              ),
              SizedBox(
                height: 5.sp,
              ),
            ],
          ),
        ));
  }

  _buildMedicationSection(PrescriptionProvider prescriptionProvider) {
    var medicationTimeList = ['Morning', 'Evening', 'Night'];
    var toBeTakenList = ['After Food', 'Before Food'];

    return CustomExpandableTile(
        isSaved: prescriptionProvider.prescriptionStep.contains(3) ? true : false,
        title: 'Medication',
        initialExpand: false,
        secondChild: Form(
          key: formKey,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.sp),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomOutlineTextFormField(
                  controller: prescriptionProvider.medicationController,
                  fontSize: 12.sp,
                  borderRadius: 7.r,
                  hintText: 'Medicine name*',
                  validator: (value) => value!.isNotEmpty ? null : 'Enter medicine name',
                ),
                SizedBox(
                  height: 13.sp,
                ),
                CounterWidget(
                    initialValue: prescriptionProvider.medicationDays,
                    onChanged: (val) {
                      prescriptionProvider.setMedicationDays = val;
                    }),
                SizedBox(
                  height: 20.sp,
                ),
                Row(
                  children: [
                    StaticLocalizedText(
                      'Medication Time',
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                      fontColor: ColorConstants.darkText,
                    ),
                    const Spacer(),
                    SizedBox(
                      height: 25.sp,
                      child: ListView.builder(
                          shrinkWrap: true,
                          scrollDirection: Axis.horizontal,
                          itemCount: medicationTimeList.length,
                          itemBuilder: (context, index) {
                            return InkWell(
                              onTap: () {
                                prescriptionProvider.addMedicationTime(medicationTimeList[index]);
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(horizontal: 10.w),
                                margin: EdgeInsets.only(right: 5.w),
                                decoration: BoxDecoration(
                                    color: prescriptionProvider.medicationTimeList
                                            .contains(medicationTimeList[index])
                                        ? ColorConstants.appPrimaryColor
                                        : ColorConstants.whiteColor,
                                    borderRadius: BorderRadius.circular(8.r),
                                    border: Border.all(color: ColorConstants.appPrimaryColor)),
                                child: Center(
                                  child: StaticLocalizedText(
                                    medicationTimeList[index],
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w400,
                                    fontColor: prescriptionProvider.medicationTimeList
                                            .contains(medicationTimeList[index])
                                        ? ColorConstants.whiteColor
                                        : ColorConstants.appPrimaryColor,
                                  ),
                                ),
                              ),
                            );
                          }),
                    )
                  ],
                ),
                SizedBox(
                  height: 20.sp,
                ),
                Row(
                  children: [
                    StaticLocalizedText(
                      'To be taken',
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                      fontColor: ColorConstants.darkText,
                    ),
                    Spacer(),
                    SizedBox(
                      height: 25.sp,
                      child: ListView.builder(
                          shrinkWrap: true,
                          scrollDirection: Axis.horizontal,
                          itemCount: toBeTakenList.length,
                          itemBuilder: (context, index) {
                            return InkWell(
                              onTap: () {
                                prescriptionProvider.setToBeTakenString = toBeTakenList[index];
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(horizontal: 10.w),
                                margin: EdgeInsets.only(right: 5.w),
                                decoration: BoxDecoration(
                                    color: prescriptionProvider.toBeTaken == toBeTakenList[index]
                                        ? ColorConstants.appPrimaryColor
                                        : ColorConstants.whiteColor,
                                    borderRadius: BorderRadius.circular(8.r),
                                    border: Border.all(color: ColorConstants.appPrimaryColor)),
                                child: Center(
                                  child: StaticLocalizedText(
                                    toBeTakenList[index],
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w400,
                                    fontColor: prescriptionProvider.toBeTaken == toBeTakenList[index]
                                        ? ColorConstants.whiteColor
                                        : ColorConstants.appPrimaryColor,
                                  ),
                                ),
                              ),
                            );
                          }),
                    )
                  ],
                ),
                SizedBox(
                  height: 20.sp,
                ),
                InkWell(
                  onTap: () {
                    if (formKey.currentState!.validate()) {
                      if (prescriptionProvider.medicationTimeList.isEmpty) {
                        ShowToast().showToast(context, 'Medication Time is required.', error: true);
                      } else if (prescriptionProvider.toBeTaken!.isEmpty) {
                        ShowToast().showToast(context, 'to be taken instruction is required.', error: true);
                      } else {
                        prescriptionProvider.saveMedication();
                      }
                    }
                  },
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        CupertinoIcons.add_circled_solid,
                        color: ColorConstants.appPrimaryColor,
                        size: 13.sp,
                      ),
                      SizedBox(
                        width: 12.w,
                      ),
                      StaticLocalizedText(
                        'Add Medicine',
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w400,
                        fontColor: ColorConstants.appPrimaryColor,
                      )
                    ],
                  ),
                ),
                prescriptionProvider.prescriptionItems!.isNotEmpty
                    ? GridView.builder(
                        shrinkWrap: true,
                        padding: EdgeInsets.only(top: 15.sp),
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2, mainAxisExtent: 15.sp, mainAxisSpacing: 14.w),
                        itemCount: prescriptionProvider.prescriptionItems!.length,
                        itemBuilder: (context, index) {
                          var prescriptionItem = prescriptionProvider.prescriptionItems?[index];
                          return Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              CircleAvatar(
                                radius: 3.r,
                                backgroundColor: ColorConstants.appPrimaryColor,
                              ),
                              SizedBox(
                                width: 9.w,
                              ),
                              Expanded(
                                child: StaticLocalizedText(
                                  prescriptionItem?.mName ?? '',
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w400,
                                  fontColor: ColorConstants.lightGray,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              )
                            ],
                          );
                        })
                    : SizedBox(),
                SizedBox(
                  height: 12.sp,
                ),
                CustomFilledButton(
                  height: 27.sp,
                  title: 'Save',
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w700,
                  borderRadius: BorderRadius.circular(7.r),
                  onPressed: () {
                    if (prescriptionProvider.prescriptionItems!.isNotEmpty) {
                      prescriptionProvider.addPrescriptionStep(3);
                      ShowToast().showToast(context, 'Medication Saved');
                    } else {
                      ShowToast().showToast(context, 'Add Medication', error: true);
                    }
                  },
                ),
                SizedBox(
                  height: 5.sp,
                ),
              ],
            ),
          ),
        ));
  }

  _buildFollowUpSection(PrescriptionProvider prescriptionProvider) {
    return CustomExpandableTile(
        isSaved: prescriptionProvider.prescriptionStep.contains(4) ? true : false,
        title: 'Follow Up',
        initialExpand: false,
        secondChild: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.sp),
          child: Form(
            key: followUpFormKey,
            child: Column(
              children: [
                CustomOutlineTextFormField(
                  readOnly: true,
                  onTap: () {
                    prescriptionProvider.selectDate(context,
                        initialDate: prescriptionProvider.followUpDateController.text.isNotEmpty
                            ? DateTime.parse(prescriptionProvider.followUpDateController.text)
                            : null);
                  },
                  controller: prescriptionProvider.followUpDateController,
                  fontSize: 12.sp,
                  borderRadius: 7.r,
                  hintText: 'Select Date',
                  suffixIcon: Icon(
                    CupertinoIcons.calendar,
                    color: ColorConstants.appPrimaryColor,
                    size: 14.sp,
                  ),
                  validator: (value) => value!.isNotEmpty ? null : 'Add date',
                ),
                SizedBox(
                  height: 10.sp,
                ),
                CustomTextArea(
                  borderRadius: 7.r,
                  height: 77.sp,
                  controller: prescriptionProvider.followUpNoteController,
                  hintText: 'Write a note here',
                  fontSize: 12.sp,
                  validator: (value) => value!.isNotEmpty ? null : 'Enter followup note',
                ),
                SizedBox(
                  height: 12.sp,
                ),
                CustomFilledButton(
                  height: 27.sp,
                  title: 'Save',
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w700,
                  borderRadius: BorderRadius.circular(7.r),
                  onPressed: () {
                    if (followUpFormKey.currentState!.validate()) {
                      prescriptionProvider.addPrescriptionStep(4);
                      ShowToast().showToast(context, 'FollowUp Saved');
                    }
                  },
                ),
                SizedBox(
                  height: 5.sp,
                ),
              ],
            ),
          ),
        ));
  }
}
