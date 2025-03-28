import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Model/DailyActivityModel/DailyActivityResponseModel.dart';
import 'package:taurus/Model/MedicalHistoryModel/MedicalHistoryResponseModel.dart';
import 'package:taurus/Model/UserProfileModel/FamilyMembersResponseModel.dart';
import 'package:taurus/Model/UserProfileModel/GetUserQualificationsResponseModel.dart';
import 'package:taurus/Model/UserProfileModel/UserProfileResponseModel.dart';
import 'package:taurus/Provider/LocationProvider/LocationProvider.dart';
import 'package:taurus/Service/UserProfileService/GetAreaDataService.dart';
import 'package:taurus/Service/UserProfileService/GetTehsilsDataService.dart';
import 'package:taurus/Utils/HelperFunction/HelperFunction.dart';

class UserProfileProvider extends ChangeNotifier {
  UserProfileResponseModel? userProfileResponse;
  DailyActivityResponseModel? dailyActivityResponse;
  FamilyMembersResponseModel? userFamilyMembersResponse;
  MedicalHistoryResponseModel? medicalHistoryResponse;
  GetUserQualificationsResponseModel? getUserQualificationsResponse;
  TextEditingController fullNameController = TextEditingController();

  // TextEditingController? cnicController;
  TextEditingController? emailController;
  TextEditingController? shortBioController;
  TextEditingController? phoneNumberController;
  TextEditingController? ageController;
  TextEditingController? dobController;
  TextEditingController? familyMemberFullNameController = TextEditingController();
  TextEditingController? familyMemberCnicController = TextEditingController();
  TextEditingController? familyMemberEmailController = TextEditingController();
  TextEditingController? familyMemberShortBioController = TextEditingController();
  TextEditingController? familyMemberPhoneNumberController = TextEditingController();
  int? qualificationId;
  String? qualificationName;

  // int? districtId;
  int? cityId;
  String? city;
  String? state;
  String? country;
  int? familyMemberDistrictId;

  // String? districtName;
  String? familyMemberDistrictName;
  int? familyMemberTehsilId;

  // int? tehsilId;
  // String? tehsilName;
  String? familyMemberTehsilName;

  // int? areaId;
  int? familyMemberAreaId;

  // String? areaName;
  String? familyMemberAreaName;
  File? userImage;
  String? imageType;
  String? imageInBase64;
  String? gender;
  String? relation;
  String? bloodGroup;
  String? maritalStatus;
  dynamic height;
  dynamic age;
  dynamic weight;
  String? familyMemberGender;
  String? familyMemberRelation;
  String? familyMemberBloodGroup;
  String? familyMemberMaritalStatus;
  dynamic familyMemberHeight;
  dynamic familyMemberAge;
  dynamic familyMemberWeight;
  List<int> selectedInterests = [];
  bool startLoading = false;

  setUserFamilyMembersResponse(FamilyMembersResponseModel response) {
    userFamilyMembersResponse = response;
    notifyListeners();
  }

  setUserDailyActivityResponse(DailyActivityResponseModel response) {
    dailyActivityResponse = response;
    notifyListeners();
  }

  setMedicalHistoryResponse(MedicalHistoryResponseModel response) {
    medicalHistoryResponse = response;
    notifyListeners();
  }

  UserProfileData? getUserProfile() {
    var userProfile = userProfileResponse?.data;
    return userProfile;
  }

  setUserProfileResponse(BuildContext context, UserProfileResponseModel response) {
    userProfileResponse = response;
    if (response.success == true && response.data != null) {
      var profileData = response.data;
      var locationProvider = Provider.of<LocationProvider>(context, listen: false);

      fullNameController = TextEditingController(text: profileData?.fullName ?? "");
      // cnicController = TextEditingController(text: HelperFunction().formatID(profileData?.cnic ?? ''));
      shortBioController = TextEditingController(text: profileData?.shortBio ?? "");
      emailController = TextEditingController(text: profileData?.email ?? "");
      phoneNumberController = TextEditingController(text: profileData?.phoneNo ?? "");
      ageController = TextEditingController(text: "${profileData?.age ?? ""}");
      dobController = TextEditingController(text: profileData?.dob ?? "");
      gender = profileData?.gender;
      height = profileData?.height;
      age = profileData?.age;
      weight = profileData?.weight;
      bloodGroup = profileData?.bloodGroup;
      maritalStatus = profileData?.maritalStatus;
      country = profileData?.country;
      city = profileData?.city;
      state = profileData?.state;
      locationProvider.setDistrictTehsilAndAreaId(context, value: profileData?.cityId, type: "c");
      locationProvider.setDistrictTehsilAndAreaId(context, value: profileData?.state, type: "s");
      locationProvider.setDistrictTehsilAndAreaId(context, value: profileData?.country, type: "m");
      // if (profileData?.district != null) {
      //   districtId = profileData?.district?.id!;
      //   districtName = profileData?.district?.title;
      // }
      // if (profileData?.tehsil != null) {
      //   tehsilId = profileData?.tehsil?.id!;
      //   tehsilName = profileData?.tehsil?.title;
      // }
      // if (profileData?.areas != null) {
      //   areaId = profileData?.areas?.id!;
      //   areaName = profileData?.areas?.title;
      // }
      if (profileData?.qualification != null) {
        qualificationId = profileData?.qualification?.id!;
        qualificationName = profileData?.qualification?.title;
      }
    }
    notifyListeners();
  }

  setGetQualificationsResponse(GetUserQualificationsResponseModel response) {
    getUserQualificationsResponse = response;
    notifyListeners();
  }

  setDistrictTehsilAreaAndQualificationId(BuildContext context,
      {dynamic value, String? type, bool isAddFamilyMember = false}) {
    if (type == "c") {
      if (isAddFamilyMember) {
        familyMemberDistrictId = value;
      } else {
        cityId = value;
      }

      // tehsilId = null;
      // tehsilName = null;
      // familyMemberTehsilId = null;
      // familyMemberTehsilName = null;
      // areaId = null;
      // areaName = null;
      // familyMemberAreaId = null;
      // familyMemberAreaName = null;
      // startLoading = true;
      // GetTehsilDataService()
      //     .callGetTehsilDataService(context,
      //         districtId: isAddFamilyMember ? familyMemberDistrictId : districtId)
      //     .then((value) {
      //   startLoading = false;
      // });
    } else if (type == "s") {
      if (isAddFamilyMember) {
        familyMemberTehsilId = value;
      } else {
        state = value;
      }

      // areaId = null;
      // areaName = null;
      // familyMemberAreaId = null;
      // familyMemberAreaName = null;
      // startLoading = true;
      // GetAreaDataService()
      //     .callGetAreaDataService(context, tehsilId: isAddFamilyMember ? familyMemberTehsilId : tehsilId)
      //     .then((value) {
      //   startLoading = false;
      // });
    } else if (type == "m") {
      if (isAddFamilyMember) {
        familyMemberAreaId = value;
      } else {
        country = value;
      }
    } else if (type == "q") {
      qualificationId = value;
    }
    notifyListeners();
  }

  DateTime selectedDate = DateTime.now();

  Future<void> selectDate(BuildContext context, {bool isUser = false}) async {
    final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: selectedDate,
        firstDate: DateTime(1980, 8),
        lastDate: isUser ? DateTime.now() : DateTime(2101));
    if (picked != null && picked != selectedDate) {
      selectedDate = picked;
    }
    notifyListeners();
  }

  Future<void> imagePicker(
    BuildContext context,
    ImageSource source,
  ) async {
    ImagePicker picker = ImagePicker();
    try {
      final pickedFile = await picker.pickImage(
        source: source,
      );
      if (pickedFile != null) {
        var compressedFile = await HelperFunction().compressImage(File(pickedFile.path));
        setUserImage = compressedFile;
      }

      Navigator.pop(context);
    } catch (e) {
      if (kDebugMode) {}
    }
    notifyListeners();
  }

  set setUserImage(pickedFile) {
    if (pickedFile != null) {
      userImage = File(pickedFile?.path);
      imageType = pickedFile.path.split(".").last;
      List<int> imagebytes = userImage!.readAsBytesSync(); //convert to bytes
      imageInBase64 = base64Encode(imagebytes);
    } else {
      userImage = null;
      imageType = null;
      imageInBase64 = null;
    }
    //convert bytes to base64 string
    print(userImage);
    print(imageInBase64);
    print(imageType);
    notifyListeners();
  }

  addSelectedInterests(int index) {
    if (selectedInterests.contains(index)) {
      selectedInterests.remove(index);
    } else {
      selectedInterests.add(index);
    }
    notifyListeners();
  }
}
