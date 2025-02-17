import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:sep3/Components/Buttons/CustomFillButton.dart';
import 'package:sep3/Components/CustomAppBarWidget/CustomAppBarWidget.dart';
import 'package:sep3/Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import 'package:sep3/Components/ShowToast/ShowToast.dart';
import 'package:sep3/Provider/AuthProvider/AuthProvider.dart';
import 'package:sep3/Service/AuthService/ResetPasswordService.dart';

import '../../../Components/CustomOutlineTextField/CustomOutlineTextField.dart';
import '../../../Utils/Constants/ColorConstants.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  var formKey = GlobalKey<FormState>();
  bool isLoading = false;

  set setLoading(value) {
    setState(() {
      isLoading = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return CustomBackgroundLayer(child: Consumer<AuthProvider>(builder: (context, authProvider, child) {
      return Scaffold(
          backgroundColor: Colors.transparent,
          appBar: CustomAppBarWidget(
              title: 'Change Password',
              showBackButton: true,
              onBack: () {
                authProvider.resetAll();
                Navigator.pop(context);
              }),
          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Form(
              key: formKey,
              child: ListView(
                children: [
                  CustomOutlineTextFormField(
                    controller: authProvider.passwordController,
                    hintText: "Old Password",
                    showCursor: true,
                    obscureText: authProvider.passwordVisible,
                    enableSuggestions: false,
                    autocorrect: false,
                    validator: (value) => value!.isEmpty
                        ? "Please enter password"
                        : value.length < 8
                            ? "Password length is less than 8 digits"
                            : null,
                    suffixIcon: InkWell(
                        onTap: () {
                          authProvider.setPasswordVisible();
                        },
                        child: Icon(
                          authProvider.passwordVisible ? Icons.remove_red_eye : Icons.visibility_off_rounded,
                          color: ColorConstants.lightGray,
                        )),
                  ),
                  SizedBox(
                    height: 10.sp,
                  ),
                  CustomOutlineTextFormField(
                    controller: authProvider.confirmPasswordController,
                    hintText: "New Password",
                    showCursor: true,
                    obscureText: authProvider.confirmPasswordVisible,
                    enableSuggestions: false,
                    autocorrect: false,
                    validator: (value) => value!.isEmpty
                        ? "Please enter password"
                        : value.length < 8
                            ? "Password length is less than 8 digits"
                            : null,
                    suffixIcon: InkWell(
                        onTap: () {
                          authProvider.setConfirmPasswordVisible();
                        },
                        child: Icon(
                          authProvider.confirmPasswordVisible
                              ? Icons.remove_red_eye
                              : Icons.visibility_off_rounded,
                          color: ColorConstants.lightGray,
                        )),
                  ),
                  SizedBox(
                    height: 19.sp,
                  ),
                  isLoading
                      ? CupertinoActivityIndicator()
                      : CustomFilledButton(
                          title: 'Save',
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w700,
                          onPressed: () async {
                            if (formKey.currentState!.validate()) {
                              setLoading = true;
                              try {
                                var response = await ResetPasswordService().updatePassword(context);
                                if (response.responseData != null && response.responseData!.success!) {
                                  authProvider.resetAll();
                                  ShowToast().showToast(context, 'Password updated successfully');
                                  Navigator.pop(context);
                                } else {
                                  ShowToast().showToast(context, response.responseData?.error.toString(),
                                      error: true);
                                }
                              } catch (e) {
                                ShowToast().showToast(context, 'Something went wrong', error: true);
                              } finally {
                                setLoading = false;
                              }
                            }
                          },
                        )
                ],
              ),
            ),
          ));
    }));
  }
}
