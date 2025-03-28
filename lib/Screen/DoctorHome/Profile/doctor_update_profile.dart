import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/AppLoader/ShowLoaderLayer.dart';
import 'package:taurus/Components/AppNetworkImage/AppNetworkImage.dart';
import 'package:taurus/Components/Buttons/CustomCircleButton.dart';
import 'package:taurus/Components/Buttons/CustomFillButton.dart';
import 'package:taurus/Components/CustomOutlineTextField/CustomOutlineTextField.dart';
import 'package:taurus/Components/CustomOutlineTextField/SearchDropdownTextField.dart';
import 'package:taurus/Components/ShowToast/ShowToast.dart';
import 'package:taurus/Components/Text/StaticLocalizeText.dart';
import 'package:taurus/Provider/LoadingProvider/LoadingProvider.dart';
import 'package:taurus/Provider/LocationProvider/LocationProvider.dart';
import 'package:taurus/Provider/UserProfileProvider/UserProfileProvider.dart';
import 'package:taurus/Screen/UserProfile/ImagePickerBottomSheet.dart';
import 'package:taurus/Service/UserProfileService/UpdateUserProfileService.dart';
import 'package:taurus/Utils/Constants/AppIcons.dart';
import 'package:taurus/Utils/Constants/ColorConstants.dart';
import 'package:taurus/Utils/HelperFunction/HelperFunction.dart';

class DoctorUpdateProfile extends StatefulWidget {
  @override
  State<DoctorUpdateProfile> createState() => _DoctorUpdateProfileState();
}

class _DoctorUpdateProfileState extends State<DoctorUpdateProfile> {
  var formKey = new GlobalKey<FormState>();
  DateTime selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Consumer3<UserProfileProvider, LoadingProvider, LocationProvider>(
        builder: (context, userProfileProvider, loadingProvider, locationProvider, _) {
      var userProfileResponse = userProfileProvider.userProfileResponse;
      var getUserQualificationsResponse = userProfileProvider.getUserQualificationsResponse;
      var getDistrictsResponse = locationProvider.getDistrictsResponse;
      var getTehsilResponse = locationProvider.getTehsilResponse;
      var getAreaResponse = locationProvider.getAreaResponse;
      var profileData =
          userProfileResponse != null && userProfileResponse.data != null ? userProfileResponse.data : null;

      return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: StaticLocalizedText(
            "Update Profile",
            fontWeight: FontWeight.bold,
            fontColor: ColorConstants.blackColor,
          ),
          centerTitle: true,
        ),
        body: ShowLoaderLayer(
          startLoading: loadingProvider.isLoading,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              child: Form(
                key: formKey,
                child: Column(
                  children: [
                    SizedBox(
                      height: 80.sp,
                      width: 80.sp,
                      child: Stack(
                        children: [
                          ClipOval(
                            child: SizedBox.fromSize(
                              size: const Size.fromRadius(double.infinity),
                              child: userProfileProvider.userImage == null
                                  ? appNetworkImage(profileData?.file?.path ?? "", double.infinity,
                                      double.infinity, BoxFit.cover,
                                      showDefaultProfileImage: true)
                                  : Image.file(
                                      userProfileProvider.userImage!,
                                      fit: BoxFit.cover,
                                    ),
                            ),
                          ),
                          Align(
                            alignment: Alignment.bottomRight,
                            child: CustomCircleIconButton(
                              height: 24.sp,
                              width: 24.sp,
                              icon: AppIcons.edit,
                              setIconSize: 14.sp,
                              onTap: () => ImagePickerBottomSheet().imagePickerBottomSheet(context),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 8.0,
                    ),
                    CustomOutlineTextFormField(
                      innerPadding: 10.0,
                      hintText: "Full Name",
                      controller: userProfileProvider.fullNameController,
                      keyboardType: TextInputType.name,
                      selectedBorderSideColor: ColorConstants.appDarkPrimaryColor,
                      borderSideColor: ColorConstants.lightGray,
                    ),
                    SizedBox(
                      height: 8.0,
                    ),
                    // CustomOutlineTextFormField(
                    //   innerPadding: 10.0,
                    //   hintText: "CNIC",
                    //   controller: userProfileProvider.cnicController,
                    //   keyboardType: TextInputType.number,
                    //   selectedBorderSideColor: ColorConstants.appDarkPrimaryColor,
                    //   borderSideColor: ColorConstants.lightGray,
                    // ),
                    SizedBox(
                      height: 8.0,
                    ),
                    CustomOutlineTextFormField(
                      innerPadding: 10.0,
                      hintText: "Phone Number",
                      controller: userProfileProvider.phoneNumberController,
                      keyboardType: TextInputType.number,
                      selectedBorderSideColor: ColorConstants.appDarkPrimaryColor,
                      borderSideColor: ColorConstants.lightGray,
                    ),
                    SizedBox(
                      height: 8.0,
                    ),
                    CustomOutlineTextFormField(
                      innerPadding: 10.0,
                      hintText: "Email",
                      controller: userProfileProvider.emailController,
                      keyboardType: TextInputType.emailAddress,
                      selectedBorderSideColor: ColorConstants.appDarkPrimaryColor,
                      borderSideColor: ColorConstants.lightGray,
                    ),
                    SizedBox(
                      height: 8.0,
                    ),
                    IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 4.0),
                              child: CustomOutlineTextFormField(
                                innerPadding: 10.0,
                                hintText: "age",
                                controller: userProfileProvider.ageController,
                                keyboardType: TextInputType.number,
                                selectedBorderSideColor: ColorConstants.appDarkPrimaryColor,
                                borderSideColor: ColorConstants.lightGray,
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 8.0,
                          ),
                          Expanded(
                            child: Padding(
                                padding: const EdgeInsets.only(right: 4.0),
                                child: InkWell(
                                  onTap: () {
                                    userProfileProvider.selectDate(context);
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.all(Radius.circular(8)),
                                        border: Border.all(color: ColorConstants.lightGray)),
                                    child: Align(
                                      alignment: Alignment.centerLeft,
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: StaticLocalizedText(
                                          HelperFunction().changeDateTimeFormat(
                                              'yyyy-MM-dd', "${userProfileProvider.selectedDate}"),
                                          fontColor: ColorConstants.lightGray,
                                          fontWeight: FontWeight.normal,
                                        ),
                                      ),
                                    ),
                                  ),
                                )),
                          ),
                        ],
                      ),
                    ),
                    // ),
                    SizedBox(
                      height: 8.0,
                    ),
                    SearchDropDown(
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
                      onChange: (dynamic value) {
                        int? id = getUserQualificationsResponse.data
                            ?.firstWhere((element) => element.title == value)
                            .id;
                        userProfileProvider.setDistrictTehsilAreaAndQualificationId(context,
                            value: id, type: "q");
                      },
                      validator: (value) => value != null ? null : 'Please select qualification',
                    ),

                    SizedBox(
                      height: 8.0,
                    ),
                    Align(
                      alignment: Alignment.topLeft,
                      child: CustomFilledButton(
                        width: 96.0,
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
                                Future.delayed(Duration(seconds: 2), () {
                                  Navigator.of(context).pop();
                                });
                              }
                            });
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
      );
    });
  }
}
