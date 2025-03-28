import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/Buttons/CustomFillButton.dart';
import 'package:taurus/Components/CustomImagePicker/CustomImagePicker.dart';
import 'package:taurus/Components/Text/StaticLocalizeText.dart';
import 'package:taurus/Model/UserProfileModel/GetCitiesResponseModel.dart';
import 'package:taurus/Model/UserProfileModel/GetCountriesResponseModel.dart';
import 'package:taurus/Provider/HouseholdProvider/houselholdProvider.dart';
import 'package:taurus/Provider/LocationProvider/LocationProvider.dart';
import 'package:taurus/Provider/PatientsProvider/PatientsProvider.dart';
import 'package:taurus/Provider/UserProfileProvider/UserProfileProvider.dart';
import 'package:taurus/Screen/PatientHome/CommonWidgets/buildInformationSection.dart';
import 'package:taurus/Screen/PatientHome/CommonWidgets/buildInterestsSection.dart';
import 'package:taurus/Screen/PatientHome/CommonWidgets/buildLocationSection.dart';
import 'package:taurus/Utils/Constants/ColorConstants.dart';

import '../../../Components/ShowToast/ShowToast.dart';
import '../../../Model/PatientsModel/RegisterPatientRequestModel.dart';
import '../../../Service/PatientServices/PatientServices.dart';

class PatientProfileEditViewUI extends StatefulWidget {
  final bool isFamilyMember;

  const PatientProfileEditViewUI({super.key, this.isFamilyMember = false});

  @override
  State<PatientProfileEditViewUI> createState() => _PatientProfileEditViewUIState();
}

class _PatientProfileEditViewUIState extends State<PatientProfileEditViewUI> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    // TODO: implement initState
    Future.delayed(Duration.zero, () {
      context.read<PatientsProvider>().initialData(context);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.sp),
      child: Consumer4<PatientsProvider, UserProfileProvider, LocationProvider, HouseholdProvider>(
          builder: (context, patientProvider, userProfileProvider, locationProvider, householdProvider, child) {
        var patientDetailedData = patientProvider.patientDetailedResponseModel?.data;
        return Form(
          key: _formKey,
          child: ListView(
            children: [
              widget.isFamilyMember
                  ? StaticLocalizedText(
                      textAlign: TextAlign.center,
                      'Edit Family Profile',
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w500,
                    )
                  : Container(
                      height: 54.sp,
                      decoration: BoxDecoration(
                          color: ColorConstants.appPrimaryColor, borderRadius: BorderRadius.circular(12.r)),
                      child: Padding(
                        padding: EdgeInsets.only(left: 17.w),
                        child: Row(
                          children: [
                            StaticLocalizedText(
                              'Household',
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w300,
                              fontColor: ColorConstants.whiteColor,
                            ),
                            SizedBox(
                              width: 65.w,
                            ),
                            // StaticLocalizedText(
                            //   'ہاؤس ہولڈ',
                            //   fontSize: 16.sp,
                            //   fontWeight: FontWeight.w300,
                            //   fontColor: ColorConstants.whiteColor,
                            // )
                          ],
                        ),
                      ),
                    ),
              SizedBox(
                height: 22.sp,
              ),
              Column(
                children: [
                  InkWell(
                    onTap: () {
                      // print(userProfileProvider.userImage);
                      // print(patientProvider.pickedImage?.userImage);
                      CustomImagePicker().imagePickerBottomSheet(context, onCameraTap: () {
                        CustomImagePicker().imagePicker(context, ImageSource.camera).then((value) {
                          if (value != null) {
                            patientProvider.setPickedImage = value;
                            Navigator.pop(context);
                          }
                        });
                      }, onGalleryTap: () {
                        CustomImagePicker().imagePicker(context, ImageSource.gallery).then((value) {
                          if (value != null) {
                            patientProvider.setPickedImage = value;
                            Navigator.pop(context);
                          }
                        });
                      });
                    },
                    child: CircleAvatar(
                      radius: 49.r,
                      backgroundColor: const Color(0xffe4e4e4),
                      backgroundImage: patientProvider.pickedImage != null
                          ? Image.file(patientProvider.pickedImage!.userImage!).image
                          : patientDetailedData?.file != null
                              ? Image.network(patientDetailedData!.file!.path!).image
                              : null,
                      child: userProfileProvider.userImage != null || patientProvider.pickedImage != null
                          ? null
                          : Icon(
                              CupertinoIcons.profile_circled,
                              color: Colors.grey,
                              size: 60.sp,
                            ),
                    ),
                  ),
                  SizedBox(
                    height: 12.sp,
                  ),
                  StaticLocalizedText(
                    'Edit',
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ],
              ),
              SizedBox(
                height: 32.sp,
              ),
              BuildInformationSection(
                selectedRelation: patientDetailedData?.relation,
                onRelationChange: (relation) {
                  userProfileProvider.relation = relation;
                },
                selectedGender: patientDetailedData?.gender,
                onGenderChange: (gender) {
                  userProfileProvider.gender = gender;
                },
                selectedBloodGroup: patientDetailedData?.bloodGroup,
                onBloodGroupChange: (blood) {
                  userProfileProvider.bloodGroup = blood;
                },
                selectedMaritalStatus: patientDetailedData?.maritalStatus,
                onMaritalStatusChange: (marital) {
                  userProfileProvider.maritalStatus = marital;
                },
              ),
              SizedBox(
                height: 21.sp,
              ),
              BuildLocationSection(
                selectedCity: locationProvider.cities
                    .firstWhere((element) => element.id == locationProvider.cityId, orElse: () => CityData())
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
              // SizedBox(
              //   height: 21.sp,
              // ),
              // const BuildInterestsSection(),
              SizedBox(
                height: 51.sp,
              ),
              patientProvider.isSaving
                  ? const CupertinoActivityIndicator()
                  : CustomFilledButton(
                      height: 54.sp,
                      title: 'Save',
                      btnColor: ColorConstants.appPrimaryColor,
                      borderRadius: BorderRadius.circular(12.r),
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          updatePatientProfile(context, patientProvider, patientDetailedData!.id!);
                        }
                      },
                    )
            ],
          ),
        );
      }),
    );
  }

  updatePatientProfile(BuildContext context, PatientsProvider patientsProvider, int patientId) async {
    patientsProvider.setSaving(true);
    RegisterPatientRequestModel? requestModel = await patientsProvider.setDataIntoModel(context, isInEdit: true);
    debugPrint("Request Json:: ${requestModel?.toJson()}", wrapWidth: 5000);
    try {
      final value = await PatientServices().updatePatientProfile(context, requestModel?.toJson(), patientId);

      // 2. Simplify the success condition
      if (value.responseData?.success == true) {
        // _formKey.currentState?.reset();
        patientsProvider.resetProviders(context);
        ShowToast().showToast(context, 'Patient updated successfully.');
        patientsProvider.setSaving(false);
        navigate();
      } else {
        if (value.responseData?.error != null) {
          print(value.responseData?.error.runtimeType);
          if (value.responseData!.error.runtimeType == Map<String, dynamic>) {
            Map<String, dynamic> error = value.responseData?.error;
            ShowToast().showToast(context, error.values.first[0].toString(), error: true);
          } else {
            Map<String, dynamic> error = value.responseData?.error;
            ShowToast().showToast(context, error.values.firstOrNull[0].toString(), error: true);
          }
        } else {
          ShowToast().showToast(context, 'Something went wrong', error: true);
        }

        patientsProvider.setSaving(false);
      }
    } catch (e) {
      print('Exception:: ${e}');
      // 3. Handle potential exceptions during API call
      ShowToast().showToast(context, 'An error occurred', error: true);
      patientsProvider.setSaving(false);
    } finally {
      // 4. Ensure setSaving(false) is always called
      patientsProvider.setSaving(false);
    }
  }

  navigate() {
    Future.delayed(Duration(seconds: 1), () {
      Navigator.pop(context, true);
    });
  }
}
