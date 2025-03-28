import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/Buttons/CustomFillButton.dart';
import 'package:taurus/Components/Text/StaticLocalizeText.dart';
import 'package:taurus/Model/UserProfileModel/GetAreaResponseModel.dart';
import 'package:taurus/Model/UserProfileModel/GetCitiesResponseModel.dart';
import 'package:taurus/Model/UserProfileModel/GetCountriesResponseModel.dart';
import 'package:taurus/Model/UserProfileModel/GetDistrictsResponseModel.dart';
import 'package:taurus/Model/UserProfileModel/GetTehsilResponseModel.dart';
import 'package:taurus/Provider/HouseholdProvider/houselholdProvider.dart';
import 'package:taurus/Provider/LocationProvider/LocationProvider.dart';
import 'package:taurus/Provider/PatientsProvider/PatientsProvider.dart';
import 'package:taurus/Provider/UserProfileProvider/UserProfileProvider.dart';
import 'package:taurus/Screen/PatientHome/CommonWidgets/buildInformationSection.dart';
import 'package:taurus/Screen/PatientHome/CommonWidgets/buildInterestsSection.dart';
import 'package:taurus/Screen/PatientHome/CommonWidgets/buildLocationSection.dart';
import 'package:taurus/Screen/PatientHome/RegisterPatientScreens/addHouseHoldView.dart';
import 'package:taurus/Utils/Constants/ColorConstants.dart';
import '../../../Components/CustomOutlineTextField/SearchDropdownTextField.dart';
import '../../../Components/ShowToast/ShowToast.dart';
import '../../../Model/PatientsModel/RegisterPatientRequestModel.dart';
import '../../../Service/PatientServices/PatientServices.dart';
import '../../UserProfile/ImagePickerBottomSheet.dart';

class RegisterPatientViewUI extends StatefulWidget {
  const RegisterPatientViewUI({super.key});

  @override
  State<RegisterPatientViewUI> createState() => _RegisterPatientViewUIState();
}

class _RegisterPatientViewUIState extends State<RegisterPatientViewUI> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    // TODO: implement initState

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.sp),
      child: Consumer4<PatientsProvider, UserProfileProvider, LocationProvider, HouseholdProvider>(builder:
          (context, patientProvider, userProfileProvider, locationProvider, householdProvider, child) {
        return Form(
          key: _formKey,
          child: ListView(
            children: [
              Row(
                children: [
                  Flexible(
                    child: SearchDropDown(
                        selectedItem: householdProvider.household,
                        hintText: 'House Hold*',
                        onChange: (dynamic value) {
                          householdProvider.setHousehold = value;
                          print("HouseHold:: ${householdProvider.household}");
                        },
                        validator: (value) => value != null ? null : 'Please select HouseHold',
                        items: context.read<HouseholdProvider>().setHouseHoldList()),
                  ),
                  SizedBox(
                    width: 20.w,
                  ),
                  InkWell(
                      onTap: () {
                        Navigator.of(context).push(CupertinoPageRoute(builder: (context) {
                          return const AddHouseholdView();
                        }));
                      },
                      child: Icon(
                        Icons.add_home,
                        size: 22.sp,
                        color: Colors.blue,
                      )),
                ],
              ),
              SizedBox(
                height: 22.sp,
              ),
              Column(
                children: [
                  InkWell(
                    onTap: () {
                      ImagePickerBottomSheet().imagePickerBottomSheet(context);
                    },
                    child: CircleAvatar(
                      radius: 30.r,
                      backgroundColor: const Color(0xffe4e4e4),
                      backgroundImage: userProfileProvider.userImage != null
                          ? Image.file(userProfileProvider.userImage!).image
                          : null,
                      child: userProfileProvider.userImage != null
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
              SizedBox(
                height: 21.sp,
              ),
              const BuildInterestsSection(),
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
                          registerNewPatient(context, patientProvider);
                        }
                      },
                    )
            ],
          ),
        );
      }),
    );
  }

  registerNewPatient(BuildContext context, PatientsProvider patientsProvider) async {
    patientsProvider.setSaving(true);
    RegisterPatientRequestModel? requestModel = await patientsProvider.setDataIntoModel(context);
    debugPrint("Request Json:: ${requestModel?.toJson()}", wrapWidth: 5000);
    try {
      final value = await PatientServices().registerNewPatient(context, requestModel?.toJson());

      // 2. Simplify the success condition
      if (value.responseData?.success == true) {
        _formKey.currentState?.reset();
        patientsProvider.resetProviders(context);
        ShowToast().showToast(context, 'New patient registered successfully.');
        patientsProvider.setSaving(false);
        navigate();
      } else {
        ShowToast().showToast(context, value.responseData?.error ?? 'Something went wrong', error: true);
        patientsProvider.setSaving(false);
      }
    } catch (e) {
      // 3. Handle potential exceptions during API call
      ShowToast().showToast(context, 'An error occurred', error: true);
      patientsProvider.setSaving(false);
    } finally {
      // 4. Ensure setSaving(false) is always called
      patientsProvider.setSaving(false);
    }
  }

  navigate() {
    Future.delayed(const Duration(seconds: 1), () {
      Navigator.pop(context, true);
    });
  }
}
