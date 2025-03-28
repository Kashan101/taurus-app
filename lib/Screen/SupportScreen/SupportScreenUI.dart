import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/CustomAppBarWidget/CustomAppBarWidget.dart';
import 'package:taurus/Components/CustomAudioWidget/customAudioWidget.dart';
import 'package:taurus/Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import 'package:taurus/Components/CustomOutlineTextField/customTextArea.dart';
import 'package:taurus/Model/SupportRequestModel/SupportRequestModel.dart';
import 'package:taurus/Provider/MedicalHistoryProvider/MedicalHistoryProvider.dart';
import 'package:taurus/Service/SupportServices/supportService.dart';
import 'package:taurus/Utils/globalvariables.dart';

import '../../Components/Buttons/CustomFillButton.dart';
import '../../Components/CustomOutlineTextField/CustomOutlineTextField.dart';
import '../../Components/ShowToast/ShowToast.dart';
import '../../Components/Text/StaticLocalizeText.dart';
import '../../Utils/Constants/ColorConstants.dart';
import '../../Utils/Constants/RouteConstants.dart';

class SupportScreenUI extends StatefulWidget {
  const SupportScreenUI({super.key});

  @override
  State<SupportScreenUI> createState() => _DoctorDoctorSupportScreenState();
}

class _DoctorDoctorSupportScreenState extends State<SupportScreenUI> {
  PlatformFile? platformFile;
  String fileInBase64 = '';
  String fileType = '';
  TextEditingController msgController = TextEditingController();

  _selectFile(BuildContext context) async {
    FilePickerResult? result = await FilePicker.platform.pickFiles();
    if (result != null) {
      setState(() {
        platformFile = result.files.first;
        File file = File(platformFile!.path!);
        fileType = file.path.split(".").last;
        List<int> fileInBytes = file.readAsBytesSync(); //convert to bytes
        fileInBase64 = base64Encode(fileInBytes);
      });
    } else {
      // User canceled the picker
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return CustomBackgroundLayer(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: CustomAppBarWidget(title: 'Support', showBackButton: true),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomTextArea(
                  controller: msgController,
                  height: 111.sp,
                  innerPadding: 10.0,
                  hintText: "write details",
                  keyboardType: TextInputType.name,
                  maxLines: 7,
                  minLines: 3,
                  selectedBorderSideColor: ColorConstants.appDarkPrimaryColor,
                  borderSideColor: ColorConstants.lightGray,
                ),
                SizedBox(
                  height: 10.sp,
                ),
                SizedBox(
                  height: 38.sp,
                  child: ListView(
                    shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    children: [
                      platformFile != null
                          ? Container(
                              height: 38.sp,
                              margin: EdgeInsets.only(right: 5.w),
                              decoration: BoxDecoration(
                                  color: ColorConstants.appPrimaryColor,
                                  borderRadius: BorderRadius.circular(12.r)),
                              child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 14.w),
                                child: Row(
                                  children: [
                                    StaticLocalizedText(
                                      "${platformFile?.name}",
                                      fontSize: 13.sp,
                                      fontWeight: FontWeight.w400,
                                      fontColor: ColorConstants.whiteColor,
                                      letterSpacing: -0.3,
                                    ),
                                    SizedBox(
                                      width: 20.w,
                                    ),
                                    InkWell(
                                        onTap: () {
                                          setState(() {
                                            platformFile = null;
                                          });
                                        },
                                        child: Icon(
                                          CupertinoIcons.clear_circled_solid,
                                          color: ColorConstants.whiteColor,
                                          size: 13.sp,
                                        )),
                                  ],
                                ),
                              ),
                            )
                          : SizedBox(),
                      InkWell(
                        onTap: () {
                          _selectFile(context);
                        },
                        child: Container(
                          height: 38.sp,
                          decoration: BoxDecoration(
                              border: Border.all(color: ColorConstants.appPrimaryColor.withOpacity(0.16)),
                              borderRadius: BorderRadius.circular(12.r)),
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 19.w),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.add,
                                  color: ColorConstants.lightGray,
                                  size: 13.sp,
                                ),
                                StaticLocalizedText(
                                  'Add file',
                                  fontSize: 13.sp,
                                  fontWeight: FontWeight.w400,
                                  fontColor: ColorConstants.lightGray,
                                  letterSpacing: -0.3,
                                ),
                              ],
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                SizedBox(
                  height: 13.sp,
                ),
                const CustomAudioWidget(
                  isRecordMode: true,
                ),
                SizedBox(
                  height: 13.sp,
                ),
                isLoading
                    ? const CupertinoActivityIndicator(
                        color: CupertinoColors.black,
                      )
                    : CustomFilledButton(
                        width: 100.w,
                        height: 54.sp,
                        title: "Submit",
                        fontSize: 15.sp,
                        borderRadius: BorderRadius.circular(12.r),
                        btnColor: ColorConstants.appPrimaryColor,
                        fontWeight: FontWeight.w400,
                        onPressed: () {
                          if (msgController.text.isNotEmpty ||
                              platformFile != null ||
                              context.read<MedicalHistoryProvider>().pickedAudio != null) {
                            submitRequest();
                          } else {
                            ShowToast().showToast(context, 'Add all details to continue', error: true);
                          }
                        },
                      )
              ],
            ),
          ),
        ),
      ),
    );
  }

  bool isLoading = false;

  set setLoading(value) {
    setState(() {
      isLoading = value;
    });
  }

  submitRequest() async {
    setLoading = true;
    var medicalHistoryProvider = context.read<MedicalHistoryProvider>();
    var file = platformFile != null ? "data:image/$fileType;base64,$fileInBase64" : null;
    var audio = medicalHistoryProvider.pickedAudio != null
        ? "data:audio/${medicalHistoryProvider.pickedAudio?.audioType};base64,${medicalHistoryProvider.pickedAudio?.audioInBase64}"
        : null;
    SupportRequestModel requestModel = SupportRequestModel(
        uid: userProfileId,
        msg: msgController.text.trim(),
        createdBy: userEncryptedId,
        audio: audio,
        image: file);

    debugPrint("RequestModel:: ${requestModel.toJson()}");

    try {
      var response = await SupportService().submitSupportRequest(context, requestModel.toJson());
      if (response.responseData != null && response.responseData!.success!) {
        ShowToast().showToast(context, 'Submitted successfully');
        medicalHistoryProvider.resetProvider();
        Navigator.pop(context);
      }
    } catch (e) {
      ShowToast().showToast(context, 'something went wrong', error: true);
    } finally {
      setLoading = false;
    }
  }
}
