import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/AppLoader/ShowLoaderLayer.dart';
import 'package:taurus/Components/ShowToast/ShowToast.dart';
import 'package:taurus/Provider/AuthProvider/AuthProvider.dart';
import 'package:taurus/Provider/LoadingProvider/LoadingProvider.dart';
import 'package:taurus/Provider/TranslationProvider/TranslationProvider.dart';
import 'package:taurus/Screen/Authentication/ResetPassword/SendOTPBottomSheet.dart';
import 'package:taurus/Service/AuthService/LoginService.dart';

import '../../../Components/Buttons/CustomFillButton.dart';
import '../../../Components/CustomOutlineTextField/CustomOutlineTextField.dart';
import '../../../Components/Text/StaticLocalizeText.dart';
import '../../../Utils/Constants/AssetsConstants.dart';
import '../../../Utils/Constants/ColorConstants.dart';
import '../../../Utils/Constants/RouteConstants.dart';

class LoginScreen extends StatefulWidget {
  var data;

  LoginScreen({this.data});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  var formKey = new GlobalKey<FormState>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer3<AuthProvider, LoadingProvider, TranslationProvider>(
        builder: (context, loginProvider, loadingProvider, translationProvider, _) {
      var translatedText = translationProvider.translationResponseModel?.data;
      return PopScope(
        onPopInvoked: (val) {
          loginProvider.resetAll();
        },
        child: Scaffold(
          body: ShowLoaderLayer(
            startLoading: loadingProvider.isLoading,
            child: Container(
              height: double.infinity,
              width: double.infinity,
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(AssetConstants().bgImage),
                  fit: BoxFit.cover,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Center(
                      child: SingleChildScrollView(
                        child: Form(
                          key: formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SizedBox(
                                  width: 170.w,
                                  height: 54.sp,
                                  child: Image.asset(
                                      width: double.infinity,
                                      height: double.infinity,
                                      fit: BoxFit.cover,
                                      alignment: Alignment.center,
                                      AssetConstants.appLogo)),
                              SizedBox(
                                height: 17.sp,
                              ),
                              StaticLocalizedText(
                                "Welcome back",
                                fontColor: ColorConstants.blackColor,
                                textAlign: TextAlign.center,
                                fontWeight: FontWeight.w500,
                                fontSize: 24.0,
                              ),
                              SizedBox(
                                height: 8.0,
                              ),
                              StaticLocalizedText(
                                "Hello again, you have been missed!",
                                fontColor: ColorConstants.lightGray,
                                fontSize: 14.sp,
                                textAlign: TextAlign.start,
                              ),
                              SizedBox(
                                height: 40.0,
                              ),
                              // SocialButtons(),
                              // SizedBox(
                              //   height: 24.0,
                              // ),
                              CustomOutlineTextFormField(
                                hintText: translatedText?.phoneNumber ?? "Enter Email or Phone",
                                controller: loginProvider.phoneNumberController,
                                keyboardType: TextInputType.emailAddress,
                                textInputAction: TextInputAction.next,
                                inputFormatters: [
                                  FilteringTextInputFormatter.allow(RegExp(r'[0-9a-zA-Z@._-]')),
                                  LengthLimitingTextInputFormatter(50),
                                ],
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "Please enter email or phone no.";
                                  }
                                  bool isEmail =
                                      RegExp(r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$").hasMatch(value);
                                  bool isPhoneNumber = RegExp(r"^[0-9]{11}$").hasMatch(value);
                                  if (!isEmail && !isPhoneNumber) {
                                    return "Enter a valid email or 11-digit phone number";
                                  }
                                  return null;
                                },
                              ),

                              SizedBox(
                                height: 18.sp,
                              ),
                              CustomOutlineTextFormField(
                                controller: loginProvider.passwordController,
                                suffixIcon: InkWell(
                                  onTap: () => loginProvider.setPasswordVisible(),
                                  child: Icon(
                                    loginProvider.passwordVisible ? Icons.visibility : Icons.visibility_off,
                                    color: ColorConstants.lightGray,
                                  ),
                                ),
                                hintText: translatedText?.password ?? "",
                                showCursor: true,
                                obscureText: loginProvider.passwordVisible,
                                enableSuggestions: false,
                                autocorrect: false,
                                validator: (value) => value!.isEmpty ? "Please enter password" : null,
                              ),
                              SizedBox(
                                height: 5.sp,
                              ),
                              InkWell(
                                onTap: () {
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
                                        return const SendOTPBottomSheet();
                                      });
                                },
                                child: Align(
                                  alignment: Alignment.centerRight,
                                  child: StaticLocalizedText(
                                    "Forgot password?",
                                    fontColor: ColorConstants.appPrimaryColor,
                                    textAlign: TextAlign.start,
                                    fontSize: 14.0,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: 32.0,
                              ),
                              Center(
                                child: CustomFilledButton(
                                  title: "Log in",
                                  btnColor: ColorConstants.appPrimaryColor,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 18.sp,
                                  onPressed: () {
                                    if (formKey.currentState!.validate()) {
                                      loadingProvider.callUnFocus(context);
                                      loadingProvider.setLoading(true);
                                      LoginService().callLoginService(context).then((response) {
                                        loadingProvider.setLoading(false);
                                        if (response.responseData?.success == true &&
                                            response.responseData?.data != null) {
                                          loginProvider.resetAll();
                                          if (response.responseData?.data?.profile?.as?.toLowerCase() == "user") {
                                            Navigator.of(context).pushNamedAndRemoveUntil(
                                                RouteConstant.patientHomeScreenUI, (route) => false);
                                          } else if (response.responseData?.data?.profile?.as?.toLowerCase() ==
                                              "doctor") {
                                            Navigator.of(context)
                                                .pushNamedAndRemoveUntil(RouteConstant.doctorHomeUI, (route) => false);
                                          } else if (response.responseData?.data?.profile?.as?.toLowerCase() == "chw") {
                                            Navigator.of(context)
                                                .pushNamedAndRemoveUntil(RouteConstant.chwHomeUI, (route) => false);
                                          }
                                        } else {
                                          Map<String, dynamic> errors = response.responseData?.error;
                                          ShowToast().showToast(
                                              context, errors.values.first ?? 'Error while logging in.',
                                              error: true);
                                        }
                                      });
                                    }
                                  },
                                ),
                              ),
                              SizedBox(
                                height: 10.sp,
                              ),
                              widget.data['user'] == "chw" || widget.data['user'] == "doctor"
                                  ? SizedBox()
                                  : Center(
                                      child: CustomFilledButton(
                                        title: "Sign up",
                                        borderColor: ColorConstants.appPrimaryColor,
                                        btnColor: ColorConstants.whiteColor,
                                        textColor: ColorConstants.appPrimaryColor,
                                        fontWeight: FontWeight.w500,
                                        borderRadius: BorderRadius.circular(12.r),
                                        fontSize: 18.sp,
                                        onPressed: () async {
                                          final data = await Navigator.pushNamed(context, RouteConstant.userSignupUI);
                                          if (data == "create") {
                                            ShowToast().showToast(context, "User created successfully");
                                          }
                                        },
                                      ),
                                    ),
                            ],
                          ),
                        ),
                      ),
                    ),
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
