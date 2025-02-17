import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:sep3/Components/AppLoader/ShowLoaderLayer.dart';
import 'package:sep3/Components/Buttons/CustomFillButton.dart';
import 'package:sep3/Components/CustomOutlineTextField/CustomOutlineTextField.dart';
import 'package:sep3/Components/ShowToast/ShowToast.dart';
import 'package:sep3/Components/Text/StaticLocalizeText.dart';
import 'package:sep3/Provider/AuthProvider/AuthProvider.dart';
import 'package:sep3/Provider/LoadingProvider/LoadingProvider.dart';
import 'package:sep3/Service/AuthService/ResetPasswordService.dart';
import 'package:sep3/Utils/Constants/ColorConstants.dart';

class ResetPasswordBottomSheet extends StatefulWidget {
  const ResetPasswordBottomSheet({super.key});

  @override
  State<ResetPasswordBottomSheet> createState() => _ResetPasswordBottomSheetState();
}

class _ResetPasswordBottomSheetState extends State<ResetPasswordBottomSheet> {
  var formKey = new GlobalKey<FormState>();

  @override
  void initState() {
    // TODO: implement initState
    Future.delayed(Duration.zero, () {
      context.read<AuthProvider>().passwordController.clear();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<AuthProvider, LoadingProvider>(builder: (context, authProvider, loadingProvider, _) {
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
                      "Reset password",
                      fontColor: ColorConstants.blackColor,
                      textAlign: TextAlign.start,
                      fontWeight: FontWeight.w700,
                      fontSize: 24.sp,
                    ),
                  ),
                  SizedBox(
                    height: 12.sp,
                  ),
                  Align(
                    alignment: Alignment.topLeft,
                    child: StaticLocalizedText(
                      "Set the new password for your account so you can login and access all the features.",
                      fontColor: ColorConstants.lightGray,
                      textAlign: TextAlign.start,
                      fontWeight: FontWeight.w400,
                      fontSize: 14.sp,
                      textHeight: 1.4,
                      letterSpacing: -0.3,
                    ),
                  ),
                  SizedBox(
                    height: 27.sp,
                  ),
                  CustomOutlineTextFormField(
                    controller: authProvider.passwordController,
                    suffixIcon: InkWell(
                      onTap: () => authProvider.setPasswordVisible(),
                      child: Icon(
                        authProvider.passwordVisible ? Icons.visibility : Icons.visibility_off,
                        color: ColorConstants.lightGray,
                      ),
                    ),
                    borderSideColor: ColorConstants.lightGray,
                    hintText: "New password نیا پاس ورڈ",
                    showCursor: true,
                    obscureText: authProvider.passwordVisible,
                    enableSuggestions: false,
                    autocorrect: false,
                    validator: (value) => value!.isEmpty ? "Please enter password" : null,
                  ),
                  SizedBox(
                    height: 18.sp,
                  ),
                  CustomOutlineTextFormField(
                    controller: authProvider.confirmPasswordController,
                    suffixIcon: InkWell(
                      onTap: () => authProvider.setConfirmPasswordVisible(),
                      child: Icon(
                        authProvider.confirmPasswordVisible ? Icons.visibility : Icons.visibility_off,
                        color: ColorConstants.lightGray,
                      ),
                    ),
                    borderSideColor: ColorConstants.lightGray,
                    hintText: "Re-enter password پاس ورڈ دوبارہ درج",
                    showCursor: true,
                    obscureText: authProvider.confirmPasswordVisible,
                    enableSuggestions: false,
                    autocorrect: false,
                    validator: (value) => value!.isEmpty ? "Please enter re-enter password" : null,
                  ),
                  SizedBox(
                    height: 38.sp,
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24.0, 0, 24.0, 0),
                    child: Center(
                      child: CustomFilledButton(
                        title: "Update Password",
                        fontSize: 18.sp,
                        borderRadius: BorderRadius.circular(12.r),
                        btnColor: ColorConstants.appPrimaryColor,
                        fontWeight: FontWeight.w700,
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            loadingProvider.callUnFocus(context);
                            loadingProvider.setLoading(true);
                            ResetPasswordService().resetPassword(context).then((response) {
                              loadingProvider.setLoading(false);
                              if (response.responseData?.success == true &&
                                  response.responseData?.data != null) {
                                authProvider.resetAll();
                                Navigator.of(context)
                                  ..pop()
                                  ..pop();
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
