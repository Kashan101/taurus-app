import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:sep3/Components/AppLoader/ShowLoaderLayer.dart';
import 'package:sep3/Components/Buttons/CustomFillButton.dart';
import 'package:sep3/Components/CustomOutlineTextField/CustomOutlineTextField.dart';
import 'package:sep3/Components/ShowToast/ShowToast.dart';
import 'package:sep3/Components/Text/StaticLocalizeText.dart';
import 'package:sep3/Provider/AuthProvider/AuthProvider.dart';
import 'package:sep3/Provider/LoadingProvider/LoadingProvider.dart';
import 'package:sep3/Screen/Authentication/ResetPassword/ResetPasswordBottomSheet.dart';
import 'package:sep3/Service/AuthService/SendOTPService.dart';
import 'package:sep3/Utils/Constants/ColorConstants.dart';
import 'package:sep3/Utils/HelperFunction/CNICInputFormatter.dart';

import 'VerifyOTPBottomSheet.dart';

class SendOTPBottomSheet extends StatefulWidget {
  const SendOTPBottomSheet({super.key});

  @override
  State<SendOTPBottomSheet> createState() => _SendOTPBottomSheetState();
}

class _SendOTPBottomSheetState extends State<SendOTPBottomSheet> {
  var formKey = new GlobalKey<FormState>();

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
                    height: 49.sp,
                  ),
                  Align(
                    alignment: Alignment.topLeft,
                    child: StaticLocalizedText(
                      "Forgot password",
                      fontColor: ColorConstants.blackColor,
                      textAlign: TextAlign.start,
                      fontWeight: FontWeight.w700,
                      fontSize: 24.sp,
                    ),
                  ),
                  SizedBox(
                    height: 15.sp,
                  ),
                  Align(
                    alignment: Alignment.topLeft,
                    child: StaticLocalizedText(
                      "Enter your phone number for the verification process, we will send 4 digits code to your email.",
                      fontColor: ColorConstants.lightGray,
                      textAlign: TextAlign.start,
                      fontWeight: FontWeight.w400,
                      fontSize: 14.sp,
                      textHeight: 1.4,
                      letterSpacing: -0.3,
                    ),
                  ),
                  SizedBox(
                    height: 21.sp,
                  ),
                  CustomOutlineTextFormField(
                    hintText: "Phone no* فون نمبر",
                    controller: loginProvider.phoneNumberController,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly, // Only allow digits
                      LengthLimitingTextInputFormatter(11), // CNIC has 13 digits excluding dashes
                    ],
                    validator: (value) => value!.isEmpty
                        ? "Please enter phone no."
                        : value.length <= 10
                            ? "Please enter valid phone no."
                            : null,
                  ),
                  SizedBox(
                    height: 30.sp,
                  ),
                  Center(
                    child: CustomFilledButton(
                        height: 54.sp,
                        title: "Continue",
                        fontSize: 18.sp,
                        borderRadius: BorderRadius.circular(12.r),
                        btnColor: ColorConstants.appPrimaryColor,
                        fontWeight: FontWeight.w700,
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            loadingProvider.callUnFocus(context);
                            loadingProvider.setLoading(true);
                            SendOTPService().callSendOTPService(context).then((response) {
                              loadingProvider.setLoading(false);
                              if (response.responseData?.success == true &&
                                  response.responseData?.data != null) {
                                ShowToast().showFlushBar(context, message: response.responseData!.data!);
                                showModalBottomSheet(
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
                                      return const VerifyOTPBottomSheet();
                                    });
                              } else {
                                ShowToast().showFlushBar(context,
                                    message: response.responseData!.error!, error: true);
                              }
                            });
                          }
                        }),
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
