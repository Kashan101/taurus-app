import 'package:email_validator/email_validator.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/AppLoader/AppLoader.dart';
import 'package:taurus/Components/AppLoader/ShowLoaderLayer.dart';
import 'package:taurus/Components/AppNetworkImage/AppNetworkImage.dart';
import 'package:taurus/Components/Buttons/CustomCircleButton.dart';
import 'package:taurus/Components/Buttons/CustomFillButton.dart';
import 'package:taurus/Components/Buttons/customBackButton.dart';
import 'package:taurus/Components/CustomAppBarWidget/CustomAppBarWidget.dart';
import 'package:taurus/Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import 'package:taurus/Components/CustomOutlineTextField/CustomOutlineTextField.dart';
import 'package:taurus/Components/CustomOutlineTextField/SearchDropdownTextField.dart';
import 'package:taurus/Components/ShowToast/ShowToast.dart';
import 'package:taurus/Components/Text/StaticLocalizeText.dart';
import 'package:taurus/Model/UserProfileModel/GetCitiesResponseModel.dart';
import 'package:taurus/Model/UserProfileModel/GetCountriesResponseModel.dart';
import 'package:taurus/Provider/LoadingProvider/LoadingProvider.dart';
import 'package:taurus/Provider/LocationProvider/LocationProvider.dart';
import 'package:taurus/Provider/UserProfileProvider/UserProfileProvider.dart';
import 'package:taurus/Screen/PatientHome/CommonWidgets/buildLocationSection.dart';
import 'package:taurus/Screen/UserProfile/ImagePickerBottomSheet.dart';
import 'package:taurus/Service/UserProfileService/UpdateUserProfileService.dart';
import 'package:taurus/Utils/Constants/AppIcons.dart';
import 'package:taurus/Utils/Constants/ColorConstants.dart';
import 'package:taurus/Utils/HelperFunction/HelperFunction.dart';
import 'package:taurus/Utils/globalvariables.dart';

import '../../Utils/Constants/AssetsConstants.dart';
import '../../Utils/HelperFunction/CNICInputFormatter.dart';

class UserProfileUpdate extends StatefulWidget {
  @override
  State<UserProfileUpdate> createState() => _UserProfileUpdateState();
}

class _UserProfileUpdateState extends State<UserProfileUpdate> {
  var formKey = new GlobalKey<FormState>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.delayed(Duration(milliseconds: 500), () {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.sizeOf(context);
    return Consumer3<UserProfileProvider, LoadingProvider, LocationProvider>(
        builder: (context, userProfileProvider, loadingProvider, locationProvider, _) {
      var userProfileResponse = userProfileProvider.userProfileResponse;
      var getUserQualificationsResponse = userProfileProvider.getUserQualificationsResponse;
      var getDistrictsResponse = locationProvider.getDistrictsResponse;
      var getTehsilResponse = locationProvider.getTehsilResponse;
      var getAreaResponse = locationProvider.getAreaResponse;
      var profileData =
          userProfileResponse != null && userProfileResponse.data != null ? userProfileResponse.data : null;
      return CustomBackgroundLayer(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: CustomAppBarWidget(
            showBackButton: true,
            title: 'Edit Profile',
          ),
          body: ShowLoaderLayer(
            startLoading: loadingProvider.isLoading,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    children: [
                      InkWell(
                          onTap: () => ImagePickerBottomSheet().imagePickerBottomSheet(context),
                          child: CircleAvatar(
                            maxRadius: 49.r,
                            backgroundImage:
                                userProfileProvider.userImage == null && profileData?.file != null
                                    ? Image.network(profileData!.file!.path!).image
                                    : Image.file(
                                        userProfileProvider.userImage!,
                                        fit: BoxFit.cover,
                                      ).image,
                            child: userProfileProvider.userImage == null && profileData!.file == null
                                ? Icon(
                                    Icons.camera_alt_outlined,
                                    color: Color.fromRGBO(139, 139, 139, 1),
                                    size: 40.sp,
                                  )
                                : null,
                          )),
                      SizedBox(
                        height: 9.sp,
                      ),
                      StaticLocalizedText(
                        'Upload photo',
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w400,
                        fontColor: ColorConstants.lightGray,
                      ),
                      SizedBox(
                        height: 29.sp,
                      ),
                      CustomOutlineTextFormField(
                        // innerPadding: 10.sp,
                        hintText: "Full Name",
                        labelText: "Full Name",
                        controller: userProfileProvider.fullNameController,
                        keyboardType: TextInputType.name,
                        validator: (value) => value!.isEmpty
                            ? "Please enter name"
                            : nameRegExp.hasMatch(value)
                                ? null
                                : 'Enter a valid name',
                      ),
                      // SizedBox(
                      //   height: 13.sp,
                      // ),
                      // CustomOutlineTextFormField(
                      //   hintText: "CNIC",
                      //   controller: userProfileProvider.cnicController,
                      //   keyboardType: TextInputType.number,
                      //   inputFormatters: [
                      //     FilteringTextInputFormatter.digitsOnly,
                      //     // Only allow digits
                      //     LengthLimitingTextInputFormatter(13),
                      //     // CNIC has 13 digits excluding dashes
                      //     CNICInputFormatter(),
                      //   ],
                      //   validator: (value) => value!.isEmpty
                      //       ? "Please enter cnic"
                      //       : value.length < 15
                      //           ? "Please enter valid cnic"
                      //           : null,
                      // ),
                      SizedBox(
                        height: 13.sp,
                      ),
                      CustomOutlineTextFormField(
                        hintText: "Phone Number",
                        labelText: "Phone Number",
                        controller: userProfileProvider.phoneNumberController,
                        keyboardType: TextInputType.number,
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
                        height: 13.sp,
                      ),
                      CustomOutlineTextFormField(
                        hintText: "Email",
                        labelText: "Email",
                        controller: userProfileProvider.emailController,
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) =>
                            EmailValidator.validate(value!) ? null : "Please enter a valid email",
                      ),
                      SizedBox(
                        height: 13.sp,
                      ),
                      IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Flexible(
                              child: CustomOutlineTextFormField(
                                hintText: "age",
                                labelText: "age",
                                controller: userProfileProvider.ageController,
                                keyboardType: TextInputType.number,
                                validator: (value) => value!.isEmpty ? "Please enter age" : null,
                              ),
                            ),
                            SizedBox(
                              width: 9.w,
                            ),
                            Expanded(
                              child: CustomOutlineTextFormField(
                                // innerPadding: 10.sp,
                                hintText: "DOB",
                                labelText: "DOB",
                                readOnly: true,
                                onTap: () {
                                  userProfileProvider.selectDate(context, isUser: true);
                                },
                                controller: TextEditingController(
                                  text: userProfileProvider.selectedDate != null
                                      ? HelperFunction().changeDateTimeFormat(
                                          'yyyy-MM-dd', "${userProfileProvider.selectedDate}")
                                      : "",
                                ),
                                keyboardType: TextInputType.name,
                                // validator: (value) => value!.isEmpty
                                //     ? "Please enter date of birth"
                                //     : nameRegExp.hasMatch(value)
                                //         ? null
                                //         : 'Enter a valid date of birth',
                              ),
                              // InkWell(
                              //   onTap: () {
                              //     userProfileProvider.selectDate(context, isUser: true);
                              //   },
                              //   child: Container(
                              //     decoration: BoxDecoration(
                              //         borderRadius: BorderRadius.all(Radius.circular(12.r)),
                              //         border: Border.all(color: ColorConstants.textFieldBorderColor)),
                              //     child: Align(
                              //       alignment: Alignment.centerLeft,
                              //       child: Padding(
                              //         padding: EdgeInsets.all(12.sp),
                              //         child: StaticLocalizedText(
                              //           HelperFunction().changeDateTimeFormat(
                              //               'yyyy-MM-dd', "${userProfileProvider.selectedDate}"),
                              //           fontColor: ColorConstants.lightGray,
                              //           fontWeight: FontWeight.w400,
                              //           fontSize: 15.sp,
                              //         ),
                              //       ),
                              //     ),
                              //   ),
                              // ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 13.sp,
                      ),
                      IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Flexible(
                              child: SearchDropDown(
                                selectedItem: userProfileProvider.qualificationName,
                                items: getUserQualificationsResponse!.success! &&
                                        getUserQualificationsResponse.data != null
                                    ? getUserQualificationsResponse.data!
                                        .map(
                                          (e) => e.title,
                                        )
                                        .toList()
                                    : [],
                                hintText: userProfileProvider.qualificationName ?? 'Qualification',
                                labelText: 'Qualification',
                                onChange: (dynamic value) {
                                  int? id = getUserQualificationsResponse.data
                                      ?.firstWhere((element) => element.title == value)
                                      .id;
                                  userProfileProvider.setDistrictTehsilAreaAndQualificationId(context,
                                      value: id, type: "q");
                                },
                                validator: (value) => value != null ? null : 'Please select qualification',
                              ),
                            ),
                            SizedBox(
                              width: 9.w,
                            ),
                            Flexible(
                              child: SearchDropDown(
                                selectedItem: userProfileProvider.gender,
                                items: gender,
                                hintText: userProfileProvider.gender ?? 'gender',
                                labelText: 'gender',
                                onChange: (dynamic value) {
                                  userProfileProvider.gender = value;
                                },
                                validator: (value) => value != null ? null : 'Please select gender',
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(
                        height: 13.sp,
                      ),
                      BuildLocationSection(
                        selectedCity: locationProvider.cities
                            .firstWhere((element) => element.id == locationProvider.cityId,
                                orElse: () => CityData())
                            .title,
                        onCityChange: (city) {
                          int? id = locationProvider.cities.firstWhere((element) => element.title == city).id;
                          locationProvider.setDistrictTehsilAndAreaId(context, value: id, type: "c");
                        },
                        selectedState: locationProvider.state,
                        onStateChange: (state) {
                          // int? id = locationProvider.tehsils.firstWhere((element) => element.title == tehsil).id;
                          locationProvider.setDistrictTehsilAndAreaId(context, value: state, type: "s");
                        },
                        selectedCountry: locationProvider.countries
                            .firstWhere((element) => element.country == locationProvider.country,
                                orElse: () => CountryData())
                            .country,
                        onVCChange: (vc) {
                          //  int? id = locationProvider.villageCouncils.firstWhere((element) => element.title == vc).id;
                          locationProvider.setDistrictTehsilAndAreaId(context, value: vc, type: "m");
                        },
                      ),

                      // SearchDropDown(
                      //   selectedItem: userProfileProvider.city,
                      //   items: getDistrictsResponse!.success! && getDistrictsResponse.data != null
                      //       ? getDistrictsResponse.data!
                      //           .map(
                      //             (e) => e.title,
                      //           )
                      //           .toList()
                      //       : [],
                      //   hintText: userProfileProvider.city ?? 'City',
                      //   onChange: (dynamic value) {
                      //     int? id =
                      //         getDistrictsResponse.data?.firstWhere((element) => element.title == value).id;
                      //     userProfileProvider.setDistrictTehsilAreaAndQualificationId(context,
                      //         id: id, type: "d");
                      //   },
                      //   validator: (value) => value != null ? null : 'Please select district',
                      // ),
                      // SizedBox(
                      //   height: 13.sp,
                      // ),
                      // userProfileProvider.districtId != null ||
                      //         getTehsilResponse != null &&
                      //             getTehsilResponse.success! &&
                      //             getTehsilResponse.data != null
                      //     ? SearchDropDown(
                      //         dropDownButton: const Icon(
                      //           Icons.keyboard_arrow_down,
                      //           color: ColorConstants.lightGray,
                      //           size: 25,
                      //         ),
                      //         selectedItem: userProfileProvider.tehsilName,
                      //         items: getTehsilResponse != null &&
                      //                 getTehsilResponse.success! &&
                      //                 getTehsilResponse.data != null
                      //             ? getTehsilResponse.data!
                      //                 .map(
                      //                   (e) => e.title,
                      //                 )
                      //                 .toList()
                      //             : [],
                      //         hintText: userProfileProvider.tehsilName ?? 'Tehsil',
                      //         onChange: (dynamic value) {
                      //           int? id = getTehsilResponse?.data
                      //               ?.firstWhere((element) => element.title == value)
                      //               .id;
                      //           userProfileProvider.setDistrictTehsilAreaAndQualificationId(context,
                      //               id: id, type: "t");
                      //         },
                      //         validator: (value) => value != null ? null : 'Please select tehsil',
                      //       )
                      //     : SizedBox(),
                      // SizedBox(
                      //   height: 13.sp,
                      // ),
                      // userProfileProvider.tehsilId != null ||
                      //         getAreaResponse != null &&
                      //             getAreaResponse.success! &&
                      //             getAreaResponse.data != null
                      //     ? SearchDropDown(
                      //         selectedItem: userProfileProvider.areaName,
                      //         items: getAreaResponse != null &&
                      //                 getAreaResponse.success! &&
                      //                 getAreaResponse.data != null
                      //             ? getAreaResponse.data!
                      //                 .map(
                      //                   (e) => e.title,
                      //                 )
                      //                 .toList()
                      //             : [],
                      //         hintText: userProfileProvider.areaName ?? 'Village Council',
                      //         onChange: (dynamic value) async {
                      //           int? id =
                      //               getAreaResponse!.data?.firstWhere((element) => element.title == value).id;
                      //           userProfileProvider.setDistrictTehsilAreaAndQualificationId(context,
                      //               id: id, type: "a");
                      //         },
                      //         validator: (value) => value != null ? null : 'Please select vc',
                      //       )
                      //     : SizedBox(),
                      // userProfileProvider.startLoading
                      //     ? AppLoader(
                      //         loaderColor: ColorConstants.appPrimaryColor,
                      //       )
                      //     : const SizedBox(),
                      SizedBox(
                        height: 13.sp,
                      ),
                      Align(
                        alignment: Alignment.topLeft,
                        child: CustomFilledButton(
                          width: size.width,
                          title: "Save",
                          btnColor: ColorConstants.appPrimaryColor,
                          fontWeight: FontWeight.w700,
                          onPressed: () {
                            if (formKey.currentState!.validate()) {
                              loadingProvider.callUnFocus(context);
                              loadingProvider.setLoading(true);
                              UpdateUserProfileService().updateDoctorAndUserProfile(context).then((response) {
                                loadingProvider.setLoading(false);
                                if (response.responseData?.success == true &&
                                    response.responseData?.data != null) {
                                  ShowToast().showToast(context, "Profile updated successfully");
                                  Future.delayed(const Duration(seconds: 2), () {
                                    Navigator.of(context).pop();
                                  });
                                } else {
                                  ShowToast().showToast(context, response.responseData?.error, error: true);
                                }
                              });
                            }
                          },
                        ),
                      ),
                      SizedBox(
                        height: 20.sp,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    });
  }
}
