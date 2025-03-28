import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/AppLoader/ShowLoaderLayer.dart';
import 'package:taurus/Components/AppNetworkImage/AppNetworkImage.dart';
import 'package:taurus/Components/Buttons/CustomFillButton.dart';
import 'package:taurus/Components/CustomAppBarWidget/CustomAppBarWidget.dart';
import 'package:taurus/Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import 'package:taurus/Components/ShowToast/ShowToast.dart';
import 'package:taurus/Components/Text/StaticLocalizeText.dart';
import 'package:taurus/Model/UserProfileModel/GetCitiesResponseModel.dart';
import 'package:taurus/Model/UserProfileModel/GetCountriesResponseModel.dart';
import 'package:taurus/Provider/LoadingProvider/LoadingProvider.dart';
import 'package:taurus/Provider/LocationProvider/LocationProvider.dart';
import 'package:taurus/Provider/TextEditingControllerProvider/textEditingControllerProvider.dart';
import 'package:taurus/Provider/TranslationProvider/TranslationProvider.dart';
import 'package:taurus/Provider/UserProfileProvider/UserProfileProvider.dart';
import 'package:taurus/Screen/PatientHome/CommonWidgets/buildInformationSection.dart';
import 'package:taurus/Screen/PatientHome/CommonWidgets/buildLocationSection.dart';
import 'package:taurus/Screen/UserProfile/ImagePickerBottomSheet.dart';
import 'package:taurus/Service/FamilyMemberServices/AddFamilyMemberService.dart';
import 'package:taurus/Service/UserProfileService/GetDistrictsDataService.dart';
import 'package:taurus/Service/UserProfileService/GetUserQualificationsService.dart';
import 'package:taurus/Utils/Constants/ColorConstants.dart';

import '../../../Model/UserProfileModel/UpdateUserProfileRequestModel.dart';
import '../../../Utils/HelperFunction/HelperFunction.dart';
import '../../../Utils/globalvariables.dart';

class EditOrUpdateUserFamilyMember extends StatefulWidget {
  var data;

  EditOrUpdateUserFamilyMember({this.data});

  @override
  State<EditOrUpdateUserFamilyMember> createState() => _EditOrUpdateUserFamilyMemberState();
}

class _EditOrUpdateUserFamilyMemberState extends State<EditOrUpdateUserFamilyMember> {
  var formKey = GlobalKey<FormState>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    if (widget.data["comeFromDrawer"] == true) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        context.read<UserProfileProvider>().userImage = null;
        context.read<TextEditingControllerProvider>().clearAllControllers();
        context.read<LocationProvider>().resetProvider();
        GetDistrictsDataService().callGetDistrictsDataService(context);
        GetUserQualificationsService().callGetUserQualificationsService(context);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return CustomBackgroundLayer(
      child: Consumer4<UserProfileProvider, LoadingProvider, LocationProvider, TranslationProvider>(
          builder: (context, userProfileProvider, loadingProvider, locationProvider, translationProvider, _) {
        var getDistrictsResponse = locationProvider.getDistrictsResponse;
        var getTehsilResponse = locationProvider.getTehsilResponse;
        var getAreaResponse = locationProvider.getAreaResponse;
        var translatedText = translationProvider.translationResponseModel?.data;
        return Scaffold(
            backgroundColor: Colors.transparent,
            appBar: CustomAppBarWidget(title: 'Add Family Member', showBackButton: true),
            body: ShowLoaderLayer(
              startLoading: loadingProvider.isLoading,
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Form(
                    key: formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        InkWell(
                          onTap: () => ImagePickerBottomSheet().imagePickerBottomSheet(context),
                          child: Column(
                            children: [
                              CircleAvatar(
                                radius: 49.r,
                                backgroundColor: const Color(0xffe4e4e4),
                                backgroundImage: userProfileProvider.userImage != null
                                    ? Image.file(userProfileProvider.userImage!).image
                                    : null,
                                child: userProfileProvider.userImage != null
                                    ? null
                                    : FittedBox(
                                        child: Icon(
                                          CupertinoIcons.profile_circled,
                                          color: Colors.grey,
                                          size: 98.sp,
                                        ),
                                      ),
                              ),
                              SizedBox(
                                height: 5.0,
                              ),
                              Center(
                                child: StaticLocalizedText(
                                  "Edit",
                                  fontColor: ColorConstants.blackColor,
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(
                          height: 12.0,
                        ),
                        BuildInformationSection(
                          onRelationChange: (relation) {
                            userProfileProvider.relation = relation;
                          },
                          onGenderChange: (gender) {
                            userProfileProvider.gender = gender;
                          },
                          onBloodGroupChange: (blood) {
                            userProfileProvider.bloodGroup = blood;
                          },
                          onMaritalStatusChange: (marital) {
                            userProfileProvider.maritalStatus = marital;
                          },
                        ),
                        SizedBox(
                          height: 21.sp,
                        ),
                        BuildLocationSection(
                          selectedCity: locationProvider.cities
                              .firstWhere((element) => element.id == locationProvider.cityId,
                                  orElse: () => CityData())
                              .title,
                          onCityChange: (city) {
                            int? id =
                                locationProvider.cities.firstWhere((element) => element.title == city).id;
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
                        // Align(
                        //   alignment: Alignment.topLeft,
                        //   child: StaticLocalizedText(
                        //     "Information معلومات",
                        //     fontColor: ColorConstants.blackColor,
                        //     fontWeight: FontWeight.w500,
                        //   ),
                        // ),
                        // SizedBox(
                        //   height: 13.sp,
                        // ),
                        // SearchDropDown(
                        //   selectedItem: null,
                        //   items: const ['Father', 'Mother', 'Wife', 'Son', 'Daughter', 'Brother', 'Sister'],
                        //   hintText: userProfileProvider.familyMemberRelation ?? 'Relation',
                        //   onChange: (dynamic value) {
                        //     userProfileProvider.familyMemberRelation = value;
                        //   },
                        //   validator: (value) => value != null ? null : 'Please select relation',
                        // ),
                        // SizedBox(
                        //   height: 18.sp,
                        // ),
                        // CustomOutlineTextFormField(
                        //   innerPadding: 10.sp,
                        //   hintText: "Full Name",
                        //   controller: userProfileProvider.familyMemberFullNameController,
                        //   keyboardType: TextInputType.name,
                        //   selectedBorderSideColor: ColorConstants.appDarkPrimaryColor,
                        //   borderSideColor: ColorConstants.lightGray,
                        //   validator: (value) => value!.isEmpty ? "Please enter full name" : null,
                        // ),
                        // SizedBox(
                        //   height: 18.sp,
                        // ),
                        // CustomOutlineTextFormField(
                        //   innerPadding: 10.sp,
                        //   hintText: "CNIC",
                        //   controller: userProfileProvider.familyMemberCnicController,
                        //   keyboardType: TextInputType.number,
                        //   inputFormatters: [
                        //     FilteringTextInputFormatter.digitsOnly, // Only allow digits
                        //     LengthLimitingTextInputFormatter(13), // CNIC has 13 digits excluding dashes
                        //     CNICInputFormatter(),
                        //   ],
                        //   selectedBorderSideColor: ColorConstants.appDarkPrimaryColor,
                        //   borderSideColor: ColorConstants.lightGray,
                        //   validator: (value) => value!.isEmpty ? "Please enter cnic" : null,
                        // ),
                        // SizedBox(
                        //   height: 18.sp,
                        // ),
                        // CustomOutlineTextFormField(
                        //   innerPadding: 10.sp,
                        //   hintText: "Phone Number",
                        //   controller: userProfileProvider.familyMemberPhoneNumberController,
                        //   keyboardType: TextInputType.number,
                        //   selectedBorderSideColor: ColorConstants.appDarkPrimaryColor,
                        //   borderSideColor: ColorConstants.lightGray,
                        //   validator: (value) => value!.isEmpty ? "Please enter phone number" : null,
                        // ),
                        // SizedBox(
                        //   height: 18.sp,
                        // ),
                        // CustomOutlineTextFormField(
                        //   innerPadding: 10.sp,
                        //   hintText: "Email",
                        //   controller: userProfileProvider.familyMemberEmailController,
                        //   keyboardType: TextInputType.emailAddress,
                        //   selectedBorderSideColor: ColorConstants.appDarkPrimaryColor,
                        //   borderSideColor: ColorConstants.lightGray,
                        //   validator: (value) => value!.isEmpty ? "Please enter email" : null,
                        // ),
                        // SizedBox(
                        //   height: 18.sp,
                        // ),
                        // SearchDropDown(
                        //   selectedItem: userProfileProvider.familyMemberDistrictName,
                        //   items: getDistrictsResponse != null && getDistrictsResponse!.success! && getDistrictsResponse.data != null
                        //       ? getDistrictsResponse.data!
                        //           .map(
                        //             (e) => e.title,
                        //           )
                        //           .toList()
                        //       : [],
                        //   hintText: userProfileProvider.familyMemberDistrictName ?? 'District',
                        //   onChange: (dynamic value) {
                        //     int? id = getDistrictsResponse?.data?.firstWhere((element) => element.title == value).id;
                        //     userProfileProvider.setDistrictTehsilAreaAndQualificationId(context,
                        //         id: id, type: "d", isAddFamilyMember: true);
                        //   },
                        //   validator: (value) => value != null ? null : 'Please select district',
                        // ),
                        // SizedBox(
                        //   height: 18.sp,
                        // ),
                        // userProfileProvider.districtId != null ||
                        //         getTehsilResponse != null && getTehsilResponse.success! && getTehsilResponse.data != null
                        //     ? SearchDropDown(
                        //       selectedItem: userProfileProvider.familyMemberTehsilName,
                        //       items: getTehsilResponse != null && getTehsilResponse.success! && getTehsilResponse.data != null
                        //           ? getTehsilResponse.data!
                        //               .map(
                        //                 (e) => e.title,
                        //               )
                        //               .toList()
                        //           : [],
                        //       hintText: userProfileProvider.familyMemberTehsilName ?? 'Tehsil',
                        //       onChange: (dynamic value) {
                        //         int? id = getTehsilResponse?.data?.firstWhere((element) => element.title == value).id;
                        //         userProfileProvider.setDistrictTehsilAreaAndQualificationId(context,
                        //             id: id, type: "t", isAddFamilyMember: true);
                        //       },
                        //       validator: (value) => value != null ? null : 'Please select tehsil',
                        //     )
                        //     : SizedBox(),
                        // SizedBox(
                        //   height: 18.sp,
                        // ),
                        // userProfileProvider.tehsilId != null ||
                        //         getAreaResponse != null && getAreaResponse.success! && getAreaResponse.data != null
                        //     ? SearchDropDown(
                        //       selectedItem: userProfileProvider.familyMemberAreaName,
                        //       items: getAreaResponse != null && getAreaResponse.success! && getAreaResponse.data != null
                        //           ? getAreaResponse.data!
                        //               .map(
                        //                 (e) => e.title,
                        //               )
                        //               .toList()
                        //           : [],
                        //       hintText: userProfileProvider.familyMemberAreaName ?? 'Area',
                        //       onChange: (dynamic value) async {
                        //         int? id = getAreaResponse!.data?.firstWhere((element) => element.title == value).id;
                        //         userProfileProvider.setDistrictTehsilAreaAndQualificationId(context,
                        //             id: id, type: "a", isAddFamilyMember: true);
                        //       },
                        //       validator: (value) => value != null ? null : 'Please select area',
                        //     )
                        //     : SizedBox(),
                        // userProfileProvider.startLoading
                        //     ? AppLoader(
                        //         loaderColor: ColorConstants.appPrimaryColor,
                        //       )
                        //     : SizedBox(),
                        // SizedBox(
                        //   height: 8.0,
                        // ),
                        // Row(
                        //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        //   children: [
                        //     Expanded(
                        //       child: StaticLocalizedText(
                        //         translatedText?.age ?? "",
                        //         fontColor: ColorConstants.appPrimaryColor,
                        //       ),
                        //     ),
                        //     SizedBox(
                        //       width: 15.sp,
                        //     ),
                        //     Expanded(
                        //       child: StaticLocalizedText(
                        //         translatedText?.gender ?? "",
                        //         fontColor: ColorConstants.appPrimaryColor,
                        //       ),
                        //     ),
                        //   ],
                        // ),
                        // SizedBox(
                        //   height: 8,
                        // ),
                        // IntrinsicHeight(
                        //   child: Row(
                        //     crossAxisAlignment: CrossAxisAlignment.stretch,
                        //     children: [
                        //       Expanded(
                        //         child: SearchDropDown(
                        //           selectedItem:
                        //               userProfileProvider.familyMemberAge != null ? "${userProfileProvider.familyMemberAge}" : null,
                        //           items: List.generate(85, (index) => "${index + 15}"),
                        //           hintText: 'Age',
                        //           onChange: (dynamic value) {
                        //             userProfileProvider.familyMemberAge = value;
                        //           },
                        //           validator: (value) => value != null ? null : 'Please select age',
                        //         ),
                        //       ),
                        //       SizedBox(
                        //         width: 8.0,
                        //       ),
                        //       Expanded(
                        //         child: SearchDropDown(
                        //           selectedItem: userProfileProvider.familyMemberGender != null
                        //               ? "${userProfileProvider.familyMemberGender}"
                        //               : null,
                        //           items: const ["Male", "Female"],
                        //           hintText: 'gender',
                        //           onChange: (dynamic value) {
                        //             userProfileProvider.familyMemberGender = value;
                        //           },
                        //           validator: (value) => value != null ? null : 'Please select gender',
                        //         ),
                        //       ),
                        //     ],
                        //   ),
                        // ),
                        // SizedBox(
                        //   height: 8.0,
                        // ),
                        // Row(
                        //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        //   children: [
                        //     Expanded(
                        //       child: StaticLocalizedText(
                        //         translatedText?.height ?? "",
                        //         fontColor: ColorConstants.appPrimaryColor,
                        //       ),
                        //     ),
                        //     SizedBox(
                        //       width: 15.sp,
                        //     ),
                        //     Expanded(
                        //       child: StaticLocalizedText(
                        //         translatedText?.weight ?? "",
                        //         fontColor: ColorConstants.appPrimaryColor,
                        //       ),
                        //     ),
                        //   ],
                        // ),
                        // SizedBox(
                        //   height: 8,
                        // ),
                        // IntrinsicHeight(
                        //   child: Row(
                        //     crossAxisAlignment: CrossAxisAlignment.stretch,
                        //     children: [
                        //       Expanded(
                        //         child: SearchDropDown(
                        //           items: heightData,
                        //           selectedItem: userProfileProvider.familyMemberHeight != null
                        //               ? "${userProfileProvider.familyMemberHeight}"
                        //               : null,
                        //           hintText: 'Height',
                        //           onChange: (dynamic value) {
                        //             userProfileProvider.familyMemberHeight = value;
                        //           },
                        //           validator: (value) => value != null ? null : 'Please select Height',
                        //         ),
                        //       ),
                        //       SizedBox(
                        //         width: 8.0,
                        //       ),
                        //       Expanded(
                        //         child: SearchDropDown(
                        //           selectedItem: userProfileProvider.familyMemberWeight != null
                        //               ? "${userProfileProvider.familyMemberWeight}"
                        //               : null,
                        //           items: List.generate(121, (index) => "${index + 30}"),
                        //           hintText: 'Weight',
                        //           onChange: (dynamic value) {
                        //             userProfileProvider.familyMemberWeight = value;
                        //           },
                        //           validator: (value) => value != null ? null : 'Please select Weight',
                        //         ),
                        //       ),
                        //     ],
                        //   ),
                        // ),
                        // SizedBox(
                        //   height: 8.0,
                        // ),
                        // Row(
                        //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        //   children: [
                        //     Expanded(
                        //       child: StaticLocalizedText(
                        //         translatedText?.bloodGroup ?? "",
                        //         fontColor: ColorConstants.appPrimaryColor,
                        //       ),
                        //     ),
                        //     SizedBox(
                        //       width: 15.sp,
                        //     ),
                        //     Expanded(
                        //       child: StaticLocalizedText(
                        //         translatedText?.martialStatus ?? "",
                        //         fontColor: ColorConstants.appPrimaryColor,
                        //       ),
                        //     ),
                        //     SizedBox(height: 8),
                        //   ],
                        // ),
                        // IntrinsicHeight(
                        //   child: Row(
                        //     crossAxisAlignment: CrossAxisAlignment.stretch,
                        //     children: [
                        //       Expanded(
                        //         child: SearchDropDown(
                        //           items: const ["o+", "o-", "A+", "A-", "B+", "B-", "AB+", "AB-"],
                        //           hintText: 'Blood group',
                        //           selectedItem: userProfileProvider.familyMemberBloodGroup,
                        //           onChange: (dynamic value) {
                        //             userProfileProvider.familyMemberBloodGroup = value;
                        //           },
                        //           validator: (value) => value != null ? null : 'Please select Blood group',
                        //         ),
                        //       ),
                        //       SizedBox(
                        //         width: 8.0,
                        //       ),
                        //       SizedBox(
                        //         height: 8.sp,
                        //       ),
                        //       Expanded(
                        //         child: SearchDropDown(
                        //           items: const ['Married', 'Unmarried', 'Divorced', 'Separated'],
                        //           hintText: 'Marital Status',
                        //           selectedItem: userProfileProvider.familyMemberMaritalStatus,
                        //           onChange: (dynamic value) {
                        //             userProfileProvider.familyMemberMaritalStatus = value;
                        //           },
                        //           validator: (value) => value != null ? null : 'Please select Marital Status',
                        //         ),
                        //       ),
                        //     ],
                        //   ),
                        // ),
                        // StaticLocalizedText(
                        //   translatedText?.bloodGroup ?? "",
                        //   fontColor: ColorConstants.appPrimaryColor,
                        // ),
                        // SizedBox(
                        //   height: 8.sp,
                        // ),
                        // CustomOutlineTextFormField(
                        //   innerPadding: 10.sp,
                        //   hintText: "Write disease detail",
                        //   controller: userProfileProvider.familyMemberShortBioController,
                        //   keyboardType: TextInputType.name,
                        //   maxLines: 5,
                        //   minLines: 3,
                        // ),
                        SizedBox(
                          height: 10.sp,
                        ),
                        CustomFilledButton(
                          title: "Save",
                          btnColor: ColorConstants.appPrimaryColor,
                          fontWeight: FontWeight.w700,
                          onPressed: () {
                            if (formKey.currentState!.validate()) {
                              addFamilyMember(loadingProvider);
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ));
      }),
    );
  }

  addFamilyMember(LoadingProvider loadingProvider) async {
    loadingProvider.setLoading(true);
    var textControllerProvider = context.read<TextEditingControllerProvider>();
    var locationProvider = context.read<LocationProvider>();
    // String? encryptedId = await SharedPreferencesService().getString(KeysConstant.encryptedId);
    var userProfileProvider = Provider.of<UserProfileProvider>(context, listen: false);
    UpdateUserProfileRequestModel requestModel = UpdateUserProfileRequestModel(
        parentId: userProfileId,
        fName: textControllerProvider.nameController.text.split(" ").first,
        lName: textControllerProvider.nameController.text.trim().contains(" ")
            ? textControllerProvider.nameController.text.split(" ").last
            : "",
        relation: userProfileProvider.relation,
        phoneNo: textControllerProvider.phoneNumberController.text,
        cnic: textControllerProvider.cnicController.text.replaceAll("-", ""),
        email: textControllerProvider.emailController.text,
        age: int.parse(textControllerProvider.ageController.text),
        height: textControllerProvider.heightController.text,
        weight: textControllerProvider.weightController.text,
        bloodGroup: userProfileProvider.bloodGroup,
        shortBio: '',
        dob: HelperFunction().changeDateTimeFormat('yyyy-MM-dd', "${DateTime.now()}"),
        credentials: false,
        gender: userProfileProvider.gender,
        maritalStatus: userProfileProvider.maritalStatus,
        // tehsilId: locationProvider.tehsilId,
        // districtId: locationProvider.districtId,
        // areaId: locationProvider.areaId,

        state: locationProvider.state,
        cityId: locationProvider.cityId,
        country: locationProvider.country,
        file: userProfileProvider.userImage != null
            ? "data:image/${userProfileProvider.imageType};base64,${userProfileProvider.imageInBase64}"
            : null,
        createdBy: userEncryptedId,
        password: '12345678',
        confirmPassword: '12345678');
    debugPrint("FamilyMember RequestModel: ${requestModel.toJson()}");

    try {
      var response = await AddFamilyMemberService().addFamilyMember(context, requestModel.toJson());
      if (response.responseData?.success == true && response.responseData?.data != null) {
        ShowToast().showToast(context, "Family Member added successfully");
        Navigator.of(context).pop(true);
      }
    } catch (e) {
      print('Exception:: $e');
      ShowToast().showToast(context, "Something went wrong", error: true);
    } finally {
      loadingProvider.setLoading(false);
    }
  }
}
