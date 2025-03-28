import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/CustomImagePicker/CustomImagePicker.dart';
import 'package:taurus/Components/ShowToast/ShowToast.dart';
import 'package:taurus/Model/PatientsModel/PatientDetailedResponseModel.dart';
import 'package:taurus/Model/PatientsModel/PatientsResponseModel.dart';
import 'package:taurus/Model/PatientsModel/RegisterPatientRequestModel.dart';
import 'package:taurus/Provider/HouseholdProvider/houselholdProvider.dart';
import 'package:taurus/Provider/InterestsProvider/InterestsProvider.dart';
import 'package:taurus/Provider/LocationProvider/LocationProvider.dart';
import 'package:taurus/Provider/UserProfileProvider/UserProfileProvider.dart';
import 'package:taurus/Service/PatientServices/PatientServices.dart';
import 'package:taurus/Service/SharePreferencesService/SharePreferenceService.dart';
import 'package:taurus/Utils/Constants/KeysConstants.dart';
import 'package:taurus/Utils/HelperFunction/HelperFunction.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:io' as io;
import '../TextEditingControllerProvider/textEditingControllerProvider.dart';

class PatientsProvider extends ChangeNotifier {
  PatientsResponseModel? _patientsResponseModel;

  PatientsResponseModel? get patientsResponseModel => _patientsResponseModel;
  PatientDetailedResponseModel? _patientDetailedResponseModel;

  PatientDetailedResponseModel? get patientDetailedResponseModel => _patientDetailedResponseModel;
  List<PatientsListData> filteredPatientsList = [];
  TextEditingController searchController = TextEditingController();

  set setPatientsResponseModel(PatientsResponseModel responseModel) {
    _patientsResponseModel = responseModel;
    notifyListeners();
    setFilteredPatientsList();
  }

  set setPatientDetailedResponseModel(PatientDetailedResponseModel responseModel) {
    _patientDetailedResponseModel = responseModel;
    notifyListeners();
    setFilteredPatientsList();
  }

  setFilteredPatientsList() {
    filteredPatientsList.clear();
    var patientsList = patientsResponseModel?.data?.toList() ?? [];
    if (searchController.text.isEmpty) {
      filteredPatientsList.addAll(patientsList);
    } else {
      for (var pat in patientsList) {
        if (pat.fullName!.toLowerCase().contains(searchController.text.toLowerCase())) {
          filteredPatientsList.add(pat);
        }
      }
      notifyListeners();
    }
    notifyListeners();
  }

  /////////////////////////////////////////////////////////////////////////////////////////////////
  /// Register Patient
  bool isSaving = false;

  setSaving(bool value) {
    isSaving = value;
    notifyListeners();
  }

  Future<RegisterPatientRequestModel?> setDataIntoModel(BuildContext context, {bool isInEdit = false}) async {
    var householdProvider = context.read<HouseholdProvider>();
    var userProfileProvider = context.read<UserProfileProvider>();
    var textEditingControllerProvider = context.read<TextEditingControllerProvider>();
    var locationProvider = context.read<LocationProvider>();
    var interestProvider = context.read<InterestsProvider>();
    var encryptedId = await SharedPreferencesService().getString(KeysConstant.encryptedId);
    print(
        "userImage::${userProfileProvider.userImage}, ${userProfileProvider.imageType}, ${userProfileProvider.imageInBase64}");
    var base64ImageString = pickedImage != null
        ? "data:image/${pickedImage?.imageType};base64,${pickedImage?.imageInBase64}"
        // : userProfileProvider.userImage != null
        //     ? "data:image/${userProfileProvider.imageType};base64,${userProfileProvider.imageInBase64}"
        : null;
    var nameList = textEditingControllerProvider.nameController.text.trim().split(' ');
    print('name List:: ${nameList}');
    RegisterPatientRequestModel requestModel = RegisterPatientRequestModel(
        houseNo: householdProvider.household,
        file: base64ImageString,
        fName: nameList.length > 2 ? "${nameList[0]} ${nameList[1]}" : nameList.first,
        lName: nameList.length > 2
            ? nameList[2]
            : nameList.length == 2
                ? nameList.last
                : null,
        password: isInEdit ? null : '12345678',
        confirmPassword: isInEdit ? null : '12345678',
        relation: userProfileProvider.relation,
        email: textEditingControllerProvider.emailController.text.trim(),
        cnic: textEditingControllerProvider.cnicController.text.trim().replaceAll('-', ''),
        phoneNo: textEditingControllerProvider.phoneNumberController.text.trim(),
        age: int.parse(textEditingControllerProvider.ageController.text),
        gender: userProfileProvider.gender,
        height: textEditingControllerProvider.heightController.text,
        weight: textEditingControllerProvider.weightController.text,
        bloodGroup: userProfileProvider.bloodGroup,
        maritalStatus: userProfileProvider.maritalStatus,
        // districtId: locationProvider.districtId,
        // tehsilId: locationProvider.tehsilId,
        // areaId: locationProvider.areaId,
        cityId: locationProvider.cityId,
        state: locationProvider.state,
        country: locationProvider.country,
        interests: interestProvider.selectedInterests,
        credentials: false,
        createdBy: encryptedId);

    return requestModel;
  }

  resetProviders(BuildContext context) {
    var householdProvider = context.read<HouseholdProvider>();
    var userProfileProvider = context.read<UserProfileProvider>();
    var textEditingControllerProvider = context.read<TextEditingControllerProvider>();
    var locationProvider = context.read<LocationProvider>();
    var interestProvider = context.read<InterestsProvider>();
    householdProvider.setHousehold = null;
    userProfileProvider.setUserImage = null;
    userProfileProvider.imageInBase64 = null;
    setPickedImage = null;
    textEditingControllerProvider.clearAllControllers();
    locationProvider.resetProvider();
    interestProvider.resetProvider();
    notifyListeners();
  }

  /// Edit Patient
  // io.File? newImageFile;
  // String? newImageInBase64;
  // String? newImageType;
  PickedImage? pickedImage;

  set setPickedImage(val) {
    pickedImage = val;
    debugPrint("ImageTYpe:: ${pickedImage?.imageType}");
    notifyListeners();
  }

  initialData(BuildContext context) {
    var patientDetailData = patientDetailedResponseModel?.data;
    var householdProvider = context.read<HouseholdProvider>();
    var userProfileProvider = context.read<UserProfileProvider>();
    var textEditingControllerProvider = context.read<TextEditingControllerProvider>();
    var locationProvider = context.read<LocationProvider>();
    var interestProvider = context.read<InterestsProvider>();
    interestProvider.resetProvider();
    householdProvider.setHousehold = patientDetailData?.houseNo;
    userProfileProvider.userImage = io.File(patientDetailData!.file!.path!);
    textEditingControllerProvider.nameController.text = patientDetailData.fullName ?? '';
    userProfileProvider.relation = patientDetailData.relation;
    // textEditingControllerProvider.relationController.text = patientDetailData.relation ?? '';
    textEditingControllerProvider.emailController.text = patientDetailData.email ?? '';
    // textEditingControllerProvider.cnicController.text =
    //     HelperFunction().formatID(patientDetailData.cnic ?? '');
    textEditingControllerProvider.phoneNumberController.text = patientDetailData.phoneNo ?? '';
    textEditingControllerProvider.ageController.text =
        patientDetailData.age == null ? "" : patientDetailData.age.toString();
    userProfileProvider.gender = patientDetailData.gender;
    textEditingControllerProvider.heightController.text =
        patientDetailData.height == null ? "" : patientDetailData.height.toString();
    textEditingControllerProvider.weightController.text =
        patientDetailData.weight == null ? "" : patientDetailData.weight.toString();
    userProfileProvider.bloodGroup = patientDetailData.bloodGroup;
    userProfileProvider.maritalStatus = patientDetailData.maritalStatus;
    //
    // locationProvider.districtId = int.tryParse(patientDetailData.districtId!);
    // locationProvider.tehsilId = int.tryParse(patientDetailData.tehsilId!);
    // locationProvider.areaId = int.tryParse(patientDetailData.areaId!);

    locationProvider.cityId = int.tryParse("${patientDetailData.cityId!}");
    locationProvider.state = patientDetailData.state;
    locationProvider.country = patientDetailData.country;

    patientDetailData.interests?.forEach((element) {
      interestProvider.selectedInterests.add(element.id!);
    });
  }

  /// Booking Available Doctor, Visits

  int? selectedPatientId;
  int? selectedFamilyMemberId = -1;
  String? selectedPatientName;

  set setPatientId(int val) {
    selectedPatientId = val;
    selectedPatientName = filteredPatientsList.firstWhereOrNull((element) => element.id == val)?.fullName;
    notifyListeners();
  }

  set setFamilyMemberId(int val) {
    selectedFamilyMemberId = val;
    notifyListeners();
  }

  resetProvider() {
    selectedPatientId = null;
    selectedPatientName = null;
    notifyListeners();
  }
}
