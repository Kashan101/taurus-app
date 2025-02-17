import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:sep3/Components/AppLoader/ShowLoaderLayer.dart';
import 'package:sep3/Components/ShowToast/ShowToast.dart';
import 'package:sep3/Provider/AuthProvider/AuthProvider.dart';
import 'package:sep3/Provider/LoadingProvider/LoadingProvider.dart';
import 'package:sep3/Provider/TranslationProvider/TranslationProvider.dart';
import 'package:sep3/Screen/Authentication/ResetPassword/SendOTPBottomSheet.dart';
import 'package:sep3/Service/AuthService/LoginService.dart';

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
                              Column(
                                children: [
                                  // SizedBox(
                                  //     width: 80.sp,
                                  //     height: 80.sp,
                                  //     child: Image.asset(
                                  //         fit: BoxFit.cover, alignment: Alignment.center, AssetConstants().logoImage)),

                                  SizedBox(
                                      width: 150.w,
                                      height: 54.sp,
                                      child: Image.asset(
                                          width: double.infinity,
                                          height: double.infinity,
                                          fit: BoxFit.contain,
                                          alignment: Alignment.center,
                                          AssetConstants.appLogo)),
                                  // SizedBox(
                                  //   height: 10.sp,
                                  // ),
                                  // Center(
                                  //   child: StaticLocalizedText(
                                  //     "TAURUS",
                                  //     fontColor: ColorConstants.appPrimaryColor,
                                  //     textAlign: TextAlign.center,
                                  //     fontWeight: FontWeight.w500,
                                  //     fontSize: 32.0,
                                  //   ),
                                  // ),
                                ],
                              ),
                              SizedBox(
                                height: 17.sp,
                              ),
                              Center(
                                child: StaticLocalizedText(
                                  "Welcome back",
                                  fontColor: ColorConstants.blackColor,
                                  textAlign: TextAlign.center,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 24.0,
                                ),
                              ),
                              SizedBox(
                                height: 8.0,
                              ),
                              Center(
                                child: StaticLocalizedText(
                                  "Hello again, you have been missed!",
                                  fontColor: ColorConstants.lightGray,
                                  fontSize: 14.sp,
                                  textAlign: TextAlign.start,
                                ),
                              ),
                              SizedBox(
                                height: 40.0,
                              ),
                              // SocialButtons(),
                              // SizedBox(
                              //   height: 24.0,
                              // ),
                              CustomOutlineTextFormField(
                                hintText: translatedText?.phoneNumber ?? "",
                                controller: loginProvider.phoneNumberController,
                                keyboardType: TextInputType.number,
                                textInputAction: TextInputAction.next,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly, // Only allow digits
                                  LengthLimitingTextInputFormatter(11), // Phone no has 11 digits
                                  // CNICInputFormatter(),
                                ],
                                validator: (value) => value!.isEmpty
                                    ? "Please enter phone no."
                                    : value.length <= 10
                                        ? "Please enter valid phone no."
                                        : null,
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
                                          if (response.responseData?.data?.profile?.as?.toLowerCase() ==
                                              "user") {
                                            Navigator.of(context).pushNamedAndRemoveUntil(
                                                RouteConstant.patientHomeScreenUI, (route) => false);
                                          } else if (response.responseData?.data?.profile?.as
                                                  ?.toLowerCase() ==
                                              "doctor") {
                                            Navigator.of(context).pushNamedAndRemoveUntil(
                                                RouteConstant.doctorHomeUI, (route) => false);
                                          } else if (response.responseData?.data?.profile?.as
                                                  ?.toLowerCase() ==
                                              "chw") {
                                            Navigator.of(context).pushNamedAndRemoveUntil(
                                                RouteConstant.chwHomeUI, (route) => false);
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
                                          final data =
                                              await Navigator.pushNamed(context, RouteConstant.userSignupUI);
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
