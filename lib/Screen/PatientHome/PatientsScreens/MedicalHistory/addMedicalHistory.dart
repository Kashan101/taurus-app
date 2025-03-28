import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/Buttons/CounterWidget.dart';
import 'package:taurus/Components/CustomOutlineTextField/CustomOutlineTextField.dart';
import 'package:taurus/Components/CustomOutlineTextField/customTextArea.dart';
import 'package:taurus/Components/ShowToast/ShowToast.dart';
import 'package:taurus/Provider/MedicalHistoryProvider/MedicalHistoryProvider.dart';
import 'package:taurus/Utils/HelperFunction/HelperFunction.dart';

import '../../../../Components/Buttons/CustomFillButton.dart';
import '../../../../Components/CustomAppBarWidget/CustomAppBarWidget.dart';
import '../../../../Components/CustomAudioWidget/customAudioWidget.dart';
import '../../../../Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import '../../../../Components/CustomImagePicker/CustomImagePicker.dart';
import '../../../../Components/Text/StaticLocalizeText.dart';
import '../../../../Utils/Constants/ColorConstants.dart';

class AddMedicalHistory extends StatefulWidget {
  final int? patientId;

  const AddMedicalHistory({super.key, this.patientId});

  @override
  State<AddMedicalHistory> createState() => _AddMedicalHistoryState();
}

class _AddMedicalHistoryState extends State<AddMedicalHistory> {
  bool startRecording = false;
  DateTime selectedDate = DateTime.now();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  setRecording() {
    setState(() {
      startRecording = !startRecording;
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.sizeOf(context);
    return PopScope(
      onPopInvoked: (val) {
        context.read<MedicalHistoryProvider>().resetProvider();
      },
      child: CustomBackgroundLayer(
          child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: CustomAppBarWidget(
            title: 'Add Medical History',
            showBackButton: true,
            onBack: () {
              context.read<MedicalHistoryProvider>().resetProvider();
              Navigator.pop(context);
            }),
        body: Consumer<MedicalHistoryProvider>(builder: (context, medicalHistoryProvider, child) {
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.sp),
            child: Form(
              key: _formKey,
              child: ListView(
                cacheExtent: 2000,
                children: [
                  SizedBox(
                    height: 18.sp,
                  ),
                  CustomOutlineTextFormField(
                    borderRadius: 12.r,
                    innerPadding: 15,
                    hintText: "Disease",
                    controller: medicalHistoryProvider.diseaseController,
                    keyboardType: TextInputType.name,
                    selectedBorderSideColor: ColorConstants.appDarkPrimaryColor,
                    borderSideColor: ColorConstants.lightGray,
                    validator: (value) => value!.toString().trim().isNotEmpty ? null : 'Enter disease name',
                  ),
                  SizedBox(
                    height: 25.sp,
                  ),
                  Row(
                    children: [
                      Flexible(
                        child: CustomOutlineTextFormField(
                          onTap: () {
                            HelperFunction().selectDate(
                                context,
                                medicalHistoryProvider.fromDateController.text.isNotEmpty
                                    ? DateTime.parse(medicalHistoryProvider.fromDateController.text)
                                    : selectedDate, (from) {
                              medicalHistoryProvider.fromDateController.text = from;
                              medicalHistoryProvider.toDateController.clear();
                            });
                          },
                          readOnly: true,
                          borderRadius: 12.r,
                          innerPadding: 15,
                          hintText: "From",
                          controller: medicalHistoryProvider.fromDateController,
                          keyboardType: TextInputType.text,
                          selectedBorderSideColor: ColorConstants.appDarkPrimaryColor,
                          borderSideColor: ColorConstants.lightGray,
                          validator: (value) => value!.isNotEmpty ? null : 'Enter from date',
                        ),
                      ),
                      SizedBox(
                        width: 7.w,
                      ),
                      Flexible(
                        child: CustomOutlineTextFormField(
                          readOnly: true,
                          onTap: () {
                            if (medicalHistoryProvider.fromDateController.text.isNotEmpty) {
                              print(
                                  "Date:: ${DateTime.parse(medicalHistoryProvider.fromDateController.text)}");
                              HelperFunction().selectDate(
                                  context,
                                  DateTime.parse(medicalHistoryProvider.toDateController.text.isNotEmpty
                                      ? medicalHistoryProvider.toDateController.text
                                      : medicalHistoryProvider.fromDateController.text), (to) {
                                medicalHistoryProvider.toDateController.text = to;
                              },
                                  disablePreviousDate:
                                      DateTime.parse(medicalHistoryProvider.fromDateController.text));
                            }
                          },
                          borderRadius: 12.r,
                          innerPadding: 15,
                          hintText: "To",
                          controller: medicalHistoryProvider.toDateController,
                          keyboardType: TextInputType.text,
                          selectedBorderSideColor: ColorConstants.appDarkPrimaryColor,
                          borderSideColor: ColorConstants.lightGray,
                          validator: (value) => value!.isNotEmpty ? null : 'Enter to date',
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 25.sp,
                  ),
                  CustomTextArea(
                    height: 156.sp,
                    borderRadius: 12.r,
                    // innerPadding: 10.0,
                    hintText: "Write detail",
                    controller: medicalHistoryProvider.diseaseDetailController,
                    keyboardType: TextInputType.text,
                    selectedBorderSideColor: ColorConstants.appDarkPrimaryColor,
                    borderSideColor: ColorConstants.lightGray,
                    validator: (value) => value!.isNotEmpty ? null : 'Enter disease detail',
                    // maxLines: 1,
                  ),
                  SizedBox(
                    height: 25.sp,
                  ),
                  InkWell(
                    onTap: () {
                      CustomImagePicker().imagePickerBottomSheet(context, onCameraTap: () {
                        CustomImagePicker().imagePicker(context, ImageSource.camera).then((value) {
                          if (value != null) {
                            medicalHistoryProvider.setPickedImage = value;
                            Navigator.pop(context);
                          }
                        });
                      }, onGalleryTap: () {
                        CustomImagePicker().imagePicker(context, ImageSource.gallery).then((value) {
                          if (value != null) {
                            medicalHistoryProvider.setPickedImage = value;
                            Navigator.pop(context);
                          }
                        });
                      });
                    },
                    child: Container(
                      height: 54.sp,
                      decoration: BoxDecoration(
                          color: Colors.transparent,
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(color: ColorConstants.lightGray)),
                      child: Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              CupertinoIcons.share,
                              color: ColorConstants.lightGray,
                            ),
                            SizedBox(
                              width: 12.w,
                            ),
                            StaticLocalizedText(
                              'Upload Report',
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w400,
                              fontColor: ColorConstants.lightGray,
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                  medicalHistoryProvider.pickedImage?.userImage != null
                      ? Padding(
                          padding: EdgeInsets.only(top: 10.sp),
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Container(
                              height: 90.sp,
                              width: 90.sp,
                              child: Center(
                                child: Stack(
                                  children: [
                                    Align(
                                      alignment: Alignment.bottomLeft,
                                      child: Container(
                                        height: 80.sp,
                                        width: 80.sp,
                                        clipBehavior: Clip.antiAlias,
                                        decoration: BoxDecoration(
                                            color: ColorConstants.appPrimaryColor,
                                            borderRadius: BorderRadius.circular(12.r)),
                                        child: Image.file(medicalHistoryProvider.pickedImage!.userImage!,
                                            fit: BoxFit.cover),
                                      ),
                                    ),
                                    Positioned(
                                      right: 0,
                                      child: InkWell(
                                        onTap: () {
                                          medicalHistoryProvider.setPickedImage = null;
                                        },
                                        child: const Icon(
                                          CupertinoIcons.clear_circled_solid,
                                          color: ColorConstants.darkText,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        )
                      : SizedBox(),
                  SizedBox(
                    height: 23.sp,
                  ),
                  _buildMedicationSection(medicalHistoryProvider),
                  SizedBox(
                    height: 17.sp,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      InkWell(
                        onTap: () {
                          setRecording();
                        },
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            StaticLocalizedText(
                              'Add Audio',
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                              fontColor: ColorConstants.blackColor,
                            ),
                            SizedBox(
                              width: 22.sp,
                            ),
                            Container(
                              width: 34.sp,
                              height: 34.sp,
                              decoration: const BoxDecoration(
                                  shape: BoxShape.circle, color: ColorConstants.appPrimaryColor),
                              child: Padding(
                                padding: EdgeInsets.symmetric(vertical: 9.sp),
                                child: const FittedBox(
                                  child: Icon(
                                    CupertinoIcons.mic_fill,
                                    color: ColorConstants.whiteColor,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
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
                  ),
                  SizedBox(
                    height: 17.sp,
                  ),
                  StaticLocalizedText(
                    'Important Note',
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    fontColor: ColorConstants.lightGray,
                  ),
                  SizedBox(
                    height: 23.sp,
                  ),
                  CustomTextArea(
                    height: 156.sp,
                    borderRadius: 12.r,
                    // innerPadding: 10.0,
                    hintText: "Write here",
                    controller: medicalHistoryProvider.importantNoteController,
                    keyboardType: TextInputType.text,
                    selectedBorderSideColor: ColorConstants.appDarkPrimaryColor,
                    borderSideColor: ColorConstants.lightGray,
                    validator: (value) => value!.isNotEmpty ? null : 'Enter note',
                    // maxLines: 1,
                  ),
                  SizedBox(
                    height: 23.sp,
                  ),
                  medicalHistoryProvider.isLoading
                      ? const CupertinoActivityIndicator(
                          color: Colors.black,
                        )
                      : CustomFilledButton(
                          height: 54.sp,
                          title: 'Add a Disease',
                          textColor: ColorConstants.appPrimaryColor,
                          borderColor: ColorConstants.appPrimaryColor,
                          btnColor: ColorConstants.whiteColor,
                          borderRadius: BorderRadius.circular(12.r),
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              if (medicalHistoryProvider.selectedTime.isEmpty) {
                                ShowToast().showToast(context, 'Medication Time is required.', error: true);
                              } else if (medicalHistoryProvider.selectedInstruction.isEmpty) {
                                ShowToast()
                                    .showToast(context, 'to be taken instruction is required.', error: true);
                              } else {
                                medicalHistoryProvider.addMedicalHistory(context, widget.patientId);
                              }
                            }
                          },
                        ),
                  SizedBox(
                    height: 11.sp,
                  ),
                  // CustomFilledButton(
                  //   height: 54.sp,
                  //   title: 'Save',
                  //   btnColor: ColorConstants.appPrimaryColor,
                  //   borderRadius: BorderRadius.circular(12.r),
                  //   onPressed: () {
                  //     Navigator.pop(context);
                  //   },
                  // )
                ],
              ),
            ),
          );
        }),
      )),
    );
  }

  Widget _buildMedicationSection(MedicalHistoryProvider medicalHistoryProvider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        StaticLocalizedText(
          'Medication',
          fontSize: 14.sp,
          fontWeight: FontWeight.w400,
        ),
        SizedBox(
          height: 15.sp,
        ),
        CustomOutlineTextFormField(
          borderRadius: 12.r,
          innerPadding: 15,
          hintText: "Medication Name",
          controller: medicalHistoryProvider.medicationNameController,
          keyboardType: TextInputType.text,
          selectedBorderSideColor: ColorConstants.appDarkPrimaryColor,
          borderSideColor: ColorConstants.lightGray,
          validator: (value) => value!.isNotEmpty ? null : 'Enter medicine name',
        ),
        SizedBox(
          height: 19.sp,
        ),
        CustomOutlineTextFormField(
          readOnly: true,
          onTap: () {
            HelperFunction().selectDate(
                context,
                medicalHistoryProvider.currentDateController.text.isNotEmpty
                    ? DateTime.parse(medicalHistoryProvider.currentDateController.text)
                    : selectedDate, (current) {
              medicalHistoryProvider.currentDateController.text = current;
            });
          },
          borderRadius: 12.r,
          innerPadding: 15,
          hintText: "Date",
          controller: medicalHistoryProvider.currentDateController,
          keyboardType: TextInputType.text,
          selectedBorderSideColor: ColorConstants.appDarkPrimaryColor,
          borderSideColor: ColorConstants.lightGray,
          validator: (value) => value!.isNotEmpty ? null : 'Enter current date',
        ),
        SizedBox(
          height: 20.sp,
        ),
        Row(
          children: [
            CounterWidget(
                initialValue: 1,
                onChanged: (val) {
                  medicalHistoryProvider.setDays(val);
                }),
            SizedBox(
              width: 52.w,
            ),
            Flexible(
              child: ListTileTheme(
                dense: true,
                horizontalTitleGap: 0.0,
                minVerticalPadding: 0.0,
                minLeadingWidth: 0,
                contentPadding: EdgeInsets.zero,
                child: CheckboxListTile(
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    controlAffinity: ListTileControlAffinity.leading,
                    title: StaticLocalizedText(
                      'Still using it',
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w400,
                      fontColor: ColorConstants.lightGray,
                    ),
                    activeColor: ColorConstants.appPrimaryColor,
                    value: medicalHistoryProvider.stillUsingIt,
                    onChanged: (val) {
                      medicalHistoryProvider.setStillUsingIt(val!);
                    }),
              ),
            )
          ],
        ),
        SizedBox(
          height: 20.sp,
        ),
        StaticLocalizedText(
          'Medication Time',
          fontSize: 14.sp,
          fontWeight: FontWeight.w400,
          fontColor: ColorConstants.lightGray,
        ),
        SizedBox(
          height: 23.sp,
        ),
        SizedBox(
          height: 38.sp,
          child: ListView.builder(
              shrinkWrap: true,
              itemCount: medicalHistoryProvider.medicationTime.length,
              scrollDirection: Axis.horizontal,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    medicalHistoryProvider.addMedicationTime(medicalHistoryProvider.medicationTime[index]);
                  },
                  child: Container(
                    width: 80.w,
                    height: 38.sp,
                    margin: EdgeInsets.only(right: 4.w),
                    decoration: BoxDecoration(
                      color: medicalHistoryProvider.selectedTime
                              .contains(medicalHistoryProvider.medicationTime[index])
                          ? ColorConstants.appPrimaryColor
                          : ColorConstants.lightPurple,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(color: ColorConstants.appPrimaryColor),
                    ),
                    child: Center(
                      child: StaticLocalizedText(
                        medicalHistoryProvider.medicationTime[index],
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        fontColor: medicalHistoryProvider.selectedTime
                                .contains(medicalHistoryProvider.medicationTime[index])
                            ? ColorConstants.whiteColor
                            : ColorConstants.appPrimaryColor,
                      ),
                    ),
                  ),
                );
              }),
        ),
        SizedBox(
          height: 20.sp,
        ),
        StaticLocalizedText(
          'To be taken',
          fontSize: 14.sp,
          fontWeight: FontWeight.w400,
          fontColor: ColorConstants.lightGray,
        ),
        SizedBox(
          height: 23.sp,
        ),
        SizedBox(
          height: 38.sp,
          child: ListView.builder(
              shrinkWrap: true,
              itemCount: medicalHistoryProvider.toBeTaken.length,
              scrollDirection: Axis.horizontal,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    medicalHistoryProvider.setSelectedInstruction = medicalHistoryProvider.toBeTaken[index];
                  },
                  child: Container(
                    width: 95.w,
                    height: 38.sp,
                    margin: EdgeInsets.only(right: 4.w),
                    decoration: BoxDecoration(
                      color: medicalHistoryProvider.selectedInstruction ==
                              medicalHistoryProvider.toBeTaken[index]
                          ? ColorConstants.appPrimaryColor
                          : ColorConstants.lightPurple,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(color: ColorConstants.appPrimaryColor),
                    ),
                    child: Center(
                      child: StaticLocalizedText(
                        medicalHistoryProvider.toBeTaken[index],
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        fontColor: medicalHistoryProvider.selectedInstruction ==
                                medicalHistoryProvider.toBeTaken[index]
                            ? ColorConstants.whiteColor
                            : ColorConstants.appPrimaryColor,
                      ),
                    ),
                  ),
                );
              }),
        )
      ],
    );
  }
}
