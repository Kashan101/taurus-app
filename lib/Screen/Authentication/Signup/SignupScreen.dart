import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:sep3/Components/AppLoader/AppLoader.dart';
import 'package:sep3/Components/AppLoader/ShowLoaderLayer.dart';
import 'package:sep3/Components/Buttons/SocialButtons.dart';
import 'package:sep3/Components/CustomOutlineTextField/SearchDropdownTextField.dart';
import 'package:sep3/Components/ShowToast/ShowToast.dart';
import 'package:sep3/Model/TranslationResponseModel/TranslationResponseModel.dart';
import 'package:sep3/Provider/AuthProvider/AuthProvider.dart';
import 'package:sep3/Provider/InterestsProvider/InterestsProvider.dart';
import 'package:sep3/Provider/LoadingProvider/LoadingProvider.dart';
import 'package:sep3/Provider/LocationProvider/LocationProvider.dart';
import 'package:sep3/Provider/TranslationProvider/TranslationProvider.dart';
import 'package:sep3/Service/AuthService/SignupService.dart';
import 'package:sep3/Utils/HelperFunction/CNICInputFormatter.dart';
import '../../../Components/Buttons/CustomFillButton.dart';
import '../../../Components/CustomOutlineTextField/CustomOutlineTextField.dart';
import '../../../Components/Text/StaticLocalizeText.dart';
import '../../../Model/InterestsModel/InterestsResponseModel.dart';
import '../../../Utils/Constants/AssetsConstants.dart';
import '../../../Utils/Constants/ColorConstants.dart';
import '../../../Utils/globalvariables.dart';

class UserSignupScreen extends StatefulWidget {
  const UserSignupScreen({super.key});

  @override
  State<UserSignupScreen> createState() => _UserSignupScreenState();
}

class _UserSignupScreenState extends State<UserSignupScreen> {
  var formKey = new GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
          Consumer5<LocationProvider, AuthProvider, LoadingProvider, TranslationProvider, InterestsProvider>(
              builder: (context, locationProvider, authProvider, loadingProvider, translationProvider,
                  interestsProvider, _) {
        var translatedText = translationProvider.translationResponseModel?.data;

        var getDistrictsResponse = locationProvider.getDistrictsResponse;
        var getTehsilResponse = locationProvider.getTehsilResponse;
        var getAreaResponse = locationProvider.getAreaResponse;
        return ShowLoaderLayer(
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
            child: Center(
              child: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(
                        height: 48.0,
                      ),
                      Align(
                        alignment: Alignment.center,
                        child: Column(
                          children: [
                            SizedBox(
                                width: 80.sp,
                                height: 80.sp,
                                child: Image.asset(
                                    fit: BoxFit.cover,
                                    alignment: Alignment.center,
                                    AssetConstants().logoImage)),
                            SizedBox(
                              height: 10.sp,
                            ),
                            SizedBox(
                                width: 113.w,
                                height: 54.sp,
                                child: Image.asset(
                                    width: double.infinity,
                                    height: double.infinity,
                                    fit: BoxFit.contain,
                                    alignment: Alignment.center,
                                    AssetConstants.textLogoImage)),
                          ],
                        ),
                      ),
                      Center(
                        child: StaticLocalizedText(
                          "Join us to start searching",
                          fontColor: ColorConstants.blackColor,
                          textAlign: TextAlign.start,
                          fontWeight: FontWeight.w500,
                          fontSize: 24.sp,
                        ),
                      ),
                      SizedBox(
                        height: 5.sp,
                      ),
                      Center(
                        child: StaticLocalizedText(
                          "Get connected with the best Doctors today!",
                          fontColor: ColorConstants.lightGray,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                          textAlign: TextAlign.start,
                        ),
                      ),
                      SizedBox(
                        height: 13.sp,
                      ),
                      StaticLocalizedText(
                        "Information - معلومات",
                        fontColor: ColorConstants.blackColor,
                        textAlign: TextAlign.start,
                        fontWeight: FontWeight.w500,
                        fontSize: 16.sp,
                      ),
                      SizedBox(
                        height: 13.sp,
                      ),
                      // SocialButtons(),
                      /// Name Textfield
                      CustomOutlineTextFormField(
                        hintText: translatedText?.name ?? "",
                        controller: authProvider.fullNameController,
                        validator: (value) => value!.isEmpty
                            ? "Please enter name"
                            : nameRegExp.hasMatch(value)
                                ? null
                                : 'Enter a valid name',
                        textInputAction: TextInputAction.next,
                      ),
                      SizedBox(
                        height: 18.sp,
                      ),
                      CustomOutlineTextFormField(
                        hintText: translatedText?.email ?? "",
                        keyboardType: TextInputType.emailAddress,
                        controller: authProvider.emailController,
                        textInputAction: TextInputAction.next,
                        validator: (value) =>
                            EmailValidator.validate(value!) ? null : "Please enter a valid email",
                      ),
                      SizedBox(
                        height: 18.sp,
                      ),
                      CustomOutlineTextFormField(
                        hintText: translatedText?.cnic,
                        controller: authProvider.cnicController,
                        keyboardType: TextInputType.number,
                        textInputAction: TextInputAction.next,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          // Only allow digits
                          LengthLimitingTextInputFormatter(13),
                          // CNIC has 13 digits excluding dashes
                          CNICInputFormatter(),
                        ],
                        validator: (value) => value!.isEmpty
                            ? "Please enter cnic"
                            : value.length < 15
                                ? "Please enter valid cnic"
                                : null,
                      ),
                      SizedBox(
                        height: 18.sp,
                      ),
                      CustomOutlineTextFormField(
                        hintText: translatedText?.phoneNumber ?? "",
                        keyboardType: TextInputType.number,
                        controller: authProvider.phoneNumberController,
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
                      SearchDropDown(
                        // selectedItem: widget.selectedGender,
                        items: gender,
                        hintText: translatedText?.gender ?? '',
                        onChange: (val) {
                          authProvider.genderController.text = val;
                        },
                        validator: (value) => value != null ? null : 'Please select Gender',
                      ),
                      SizedBox(
                        height: 18.sp,
                      ),
                      SearchDropDown(
                        dropDownButton: const Icon(
                          Icons.keyboard_arrow_down,
                          color: ColorConstants.lightGray,
                          size: 25,
                        ),
                        selectedItem: null,
                        items: getDistrictsResponse != null &&
                                getDistrictsResponse.success! &&
                                getDistrictsResponse.data != null
                            ? getDistrictsResponse.data!
                                .map(
                                  (e) => e.title,
                                )
                                .toList()
                            : [],
                        hintText: translatedText?.district ?? "",
                        onChange: (dynamic value) {
                          int? id =
                              getDistrictsResponse?.data?.firstWhere((element) => element.title == value).id;
                          authProvider.setDistrictTehsilAndAreaId(context, id: id, type: "d");
                        },
                        validator: (value) => value != null ? null : 'Please select district',
                      ),
                      SizedBox(
                        height: 18.sp,
                      ),
                      SearchDropDown(
                        dropDownButton: const Icon(
                          Icons.keyboard_arrow_down,
                          color: ColorConstants.lightGray,
                          size: 25,
                        ),
                        selectedItem: null,
                        items: getTehsilResponse != null &&
                                getTehsilResponse.success! &&
                                getTehsilResponse.data != null
                            ? getTehsilResponse.data!
                                .map(
                                  (e) => e.title,
                                )
                                .toList()
                            : [],
                        hintText: translatedText?.tahsil ?? '',
                        onChange: (dynamic value) {
                          int? id =
                              getTehsilResponse?.data?.firstWhere((element) => element.title == value).id;
                          authProvider.setDistrictTehsilAndAreaId(context, id: id, type: "t");
                        },
                        validator: (value) => value != null ? null : 'Please select tehsil',
                      ),
                      SizedBox(
                        height: 18.sp,
                      ),
                      SearchDropDown(
                        dropDownButton: const Icon(
                          Icons.keyboard_arrow_down,
                          color: ColorConstants.lightGray,
                          size: 25,
                        ),
                        selectedItem: null,
                        items: getAreaResponse != null &&
                                getAreaResponse.success! &&
                                getAreaResponse.data != null
                            ? getAreaResponse.data!
                                .map(
                                  (e) => e.title,
                                )
                                .toList()
                            : [],
                        hintText: 'VC گاؤں کی کونسل',
                        onChange: (dynamic value) async {
                          int? id = getAreaResponse?.data?.firstWhere((element) => element.title == value).id;
                          authProvider.setDistrictTehsilAndAreaId(context, id: id, type: "a");
                        },
                        validator: (value) => value != null ? null : 'Please select village council',
                      ),
                      SizedBox(
                        height: 18.sp,
                      ),
                      authProvider.startLoading
                          ? AppLoader(
                              loaderColor: ColorConstants.appPrimaryColor,
                            )
                          : const SizedBox(),

                      CustomOutlineTextFormField(
                        controller: authProvider.passwordController,
                        hintText: translatedText?.password ?? "",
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
                              authProvider.passwordVisible
                                  ? Icons.remove_red_eye
                                  : Icons.visibility_off_rounded,
                              color: ColorConstants.lightGray,
                            )),
                      ),
                      SizedBox(
                        height: 18.sp,
                      ),
                      CustomOutlineTextFormField(
                        controller: authProvider.confirmPasswordController,
                        hintText: 'Confirm Password پاس ورڈ کی تصدیق',
                        showCursor: true,
                        obscureText: authProvider.confirmPasswordVisible,
                        enableSuggestions: false,
                        autocorrect: false,
                        validator: (value) => value!.isEmpty
                            ? "Please enter password"
                            : value != authProvider.passwordController.text
                                ? "Password should be same as above"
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
                        height: 31.sp,
                      ),
                      _buildInterestSection(translatedText, interestsProvider),
                      SizedBox(
                        height: 35.sp,
                      ),
                      Row(
                        children: [
                          SizedBox(
                            width: 24.0,
                            height: 24.0,
                            child: Radio(
                              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              autofocus: false,
                              activeColor: ColorConstants.appPrimaryColor,
                              // checkColor: Colors.white,
                              value: authProvider.agreeTermsAndCondition,
                              onChanged: (bool? value) {
                                authProvider.setAgreeTermsAndCondition();
                              },
                              groupValue: true,
                            ),
                          ),
                          Expanded(
                            child: InkWell(
                              onTap: () {
                                authProvider.setAgreeTermsAndCondition();
                              },
                              child: Padding(
                                padding: const EdgeInsets.only(left: 8.0),
                                child: StaticLocalizedText(
                                  fontSize: 12,
                                  "I agree with the Terms of Service & Privacy Policy",
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 30.sp,
                      ),
                      Center(
                        child: CustomFilledButton(
                          title: "Sign up",
                          fontSize: 18.sp,
                          btnColor: ColorConstants.appPrimaryColor,
                          fontWeight: FontWeight.w700,
                          onPressed: () {
                            if (formKey.currentState!.validate()) {
                              if (authProvider.passwordController.text ==
                                  authProvider.confirmPasswordController.text) {
                                if (authProvider.agreeTermsAndCondition) {
                                  loadingProvider.callUnFocus(context);
                                  loadingProvider.setLoading(true);
                                  RegisterUserProfileService()
                                      .callRegisterUserProfileService(context)
                                      .then((response) {
                                    loadingProvider.setLoading(false);
                                    if (response.responseData?.success == true &&
                                        response.responseData?.data != null) {
                                      authProvider.resetAll();
                                      interestsProvider.resetProvider();
                                      Navigator.pop(context, "create");
                                    } else {
                                      // final Map<String, dynamic>? errorMap = response.responseData?.error;
                                      // String errorMessages = "";
                                      //
                                      // errorMap?.forEach((key, value) {
                                      //   errorMessages = errorMessages + value.join(', ');
                                      // });

                                      ShowToast()
                                          .showToast(context, response.responseData?.error, error: true);
                                    }
                                  });
                                } else {
                                  ShowToast().showToast(context, "Please agree the Terms and condition",
                                      error: true);
                                }
                              } else {
                                ShowToast().showToast(context, "Your password is not same", error: true);
                              }
                            }
                            // Navigator.of(context)
                            //     .pushNamedAndRemoveUntil(
                            //     RouteConstant.homeUI,
                            //         (route) => false);
                          },
                        ),
                      ),
                      SizedBox(
                        height: 13.sp,
                      ),
                      CustomFilledButton(
                        fontSize: 18.sp,
                        title: "Log in",
                        borderColor: ColorConstants.textFieldBorderColor,
                        btnColor: ColorConstants.whiteColor,
                        textColor: ColorConstants.appPrimaryColor,
                        fontWeight: FontWeight.w700,
                        onPressed: () async {
                          authProvider.resetAll();
                          Navigator.of(context).pop();
                        },
                      ),
                      SizedBox(
                        height: 50.sp,
                      ),
                      // InkWell(
                      //   onTap: () {
                      //     Navigator.of(context).pop();
                      //   },
                      //   child: Center(
                      //     child: StaticLocalizedText(
                      //       "Already have an account? Login",
                      //       fontColor: ColorConstants.appPrimaryColor,
                      //       textAlign: TextAlign.start,
                      //       fontSize: 16.0,
                      //       fontWeight: FontWeight.w700,
                      //     ),
                      //   ),
                      // ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildInterestSection(TranslatedTextData? translatedText, InterestsProvider interestsProvider) {
    List<InterestsData>? interestsList = interestsProvider.interestsResponseModel?.data?.toList() ?? [];
    return interestsList.isNotEmpty
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              StaticLocalizedText(
                'Interest دلچسپی',
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
              ),
              SizedBox(
                height: 22.sp,
              ),
              ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.zero,
                  itemCount: interestsList.length,
                  itemBuilder: (context, index) {
                    return ListTileTheme(
                      dense: true,
                      horizontalTitleGap: 0.0,
                      minVerticalPadding: 0.0,
                      minLeadingWidth: 0,
                      contentPadding: EdgeInsets.zero,
                      child: CheckboxListTile(
                          activeColor: ColorConstants.appPrimaryColor,
                          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          title: StaticLocalizedText(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w300,
                            interestsList[index].title ?? '',
                          ),
                          value: interestsProvider.selectedInterests.contains(interestsList[index].id)
                              ? true
                              : false,
                          onChanged: (val) {
                            interestsProvider.addSelectedInterests(interestsList[index].id!);
                          }),
                    );
                  })
            ],
          )
        : const SizedBox();
  }
}
