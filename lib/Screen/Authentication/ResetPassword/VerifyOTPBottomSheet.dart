import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/AppLoader/ShowLoaderLayer.dart';
import 'package:taurus/Components/Buttons/CustomFillButton.dart';
import 'package:taurus/Components/CustomOutlineTextField/CustomPinPutBox.dart';
import 'package:taurus/Components/ShowToast/ShowToast.dart';
import 'package:taurus/Components/Text/StaticLocalizeText.dart';
import 'package:taurus/Provider/AuthProvider/AuthProvider.dart';
import 'package:taurus/Provider/LoadingProvider/LoadingProvider.dart';
import 'package:taurus/Screen/Authentication/ResetPassword/ResetPasswordBottomSheet.dart';
import 'package:taurus/Service/AuthService/VerifyOTPService.dart';
import 'package:taurus/Utils/Constants/ColorConstants.dart';

class VerifyOTPBottomSheet extends StatefulWidget {
  const VerifyOTPBottomSheet({super.key});

  @override
  State<VerifyOTPBottomSheet> createState() => _VerifyOTPBottomSheetState();
}

class _VerifyOTPBottomSheetState extends State<VerifyOTPBottomSheet> {
  var formKey = new GlobalKey<FormState>();

  @override
  void initState() {
    // TODO: implement initState
    Future.delayed(Duration.zero, () {
      context.read<AuthProvider>().pinController.clear();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<AuthProvider, LoadingProvider>(builder: (context, loginProvider, loadingProvider, _) {
      return ShowLoaderLayer(
        startLoading: loadingProvider.isLoading,
        child: Container(
          decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(30.r))),
          child: SingleChildScrollView(
            padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom) +
                const EdgeInsets.all(16.0),
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  const SizedBox(
                      width: 150.0,
                      child: Divider(
                        thickness: 5.0,
                      )),
                  SizedBox(
                    height: 55.sp,
                  ),
                  Align(
                    alignment: Alignment.topLeft,
                    child: StaticLocalizedText(
                      "Enter 4 Digits Code",
                      fontColor: ColorConstants.blackColor,
                      textAlign: TextAlign.start,
                      fontWeight: FontWeight.w700,
                      fontSize: 24.sp,
                      letterSpacing: -0.3,
                    ),
                  ),
                  SizedBox(
                    height: 11.sp,
                  ),
                  Align(
                    alignment: Alignment.topLeft,
                    child: Padding(
                      padding: EdgeInsets.only(right: 64.w),
                      child: StaticLocalizedText(
                        "Enter the 4 digits code that you received ony our email.",
                        fontColor: ColorConstants.lightGray,
                        textAlign: TextAlign.start,
                        fontWeight: FontWeight.w400,
                        fontSize: 14.sp,
                        textHeight: 1.4,
                        letterSpacing: -0.3,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 27.sp,
                  ),
                  CustomPinPutBox(
                    // node: pinPutNode,
                    controller: loginProvider.pinController,
                    onChange: (pin) {},
                    validator: (value) => value!.isEmpty ? "Please enter otp" : null,
                  ),
                  SizedBox(
                    height: 39.83.sp,
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24.0, 0, 24.0, 0),
                    child: Center(
                      child: CustomFilledButton(
                        title: "Continue",
                        fontSize: 18.sp,
                        borderRadius: BorderRadius.circular(12.r),
                        btnColor: ColorConstants.appPrimaryColor,
                        fontWeight: FontWeight.w700,
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            loadingProvider.callUnFocus(context);
                            loadingProvider.setLoading(true);
                            VerifyOTPService().callVerifyOTPService(context).then((response) {
                              loadingProvider.setLoading(false);
                              if (response.responseData?.success == true &&
                                  response.responseData?.data != null) {
                                Navigator.pop(context);
                                showModalBottomSheet(
                                    isDismissible: false,
                                    elevation: 8.0,
                                    isScrollControlled: true,
                                    shape: RoundedRectangleBorder(
                                        //the outline color
                                        borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(30.sp),
                                      topRight: Radius.circular(30.sp),
                                    )),
                                    context: context,
                                    builder: (context) {
                                      return const ResetPasswordBottomSheet();
                                    });
                                ShowToast().showFlushBar(context, message: response.responseData!.data!);
                              } else {
                                ShowToast().showFlushBar(context,
                                    message: response.responseData!.error!, error: true);
                              }
                            });
                          }
                        },
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 32.0,
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}
