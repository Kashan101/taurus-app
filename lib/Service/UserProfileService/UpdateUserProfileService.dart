import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Model/UserProfileModel/UpdateUserProfileRequestModel.dart';
import 'package:taurus/Model/UserProfileModel/CreateAndUpdateUserProfileResponseModel.dart';
import 'package:taurus/Provider/LocationProvider/LocationProvider.dart';
import 'package:taurus/Provider/UserProfileProvider/UserProfileProvider.dart';
import 'package:taurus/Service/Api/ApiCallExceptions.dart';
import 'package:taurus/Service/Api/ApiCallFunctions.dart';
import 'package:taurus/Service/Api/ApiCallResponse.dart';
import 'package:taurus/Service/SharePreferencesService/SharePreferenceService.dart';
import 'package:taurus/Service/UserProfileService/GetUserProfileService.dart';
import 'package:taurus/Utils/Constants/ApiUrl.dart';
import 'package:taurus/Utils/Constants/KeysConstants.dart';
import 'package:taurus/Utils/HelperFunction/HelperFunction.dart';
import 'package:taurus/Utils/globalvariables.dart';

class UpdateUserProfileService {
  Future<ApiCallResponse<UpdateUserProfileResponseModel>> updateDoctorAndUserProfile(BuildContext context,
      {int? age}) async {
    try {
      String? encryptedId = await SharedPreferencesService().getString(KeysConstant.encryptedId);
      var userProfileProvider = Provider.of<UserProfileProvider>(context, listen: false);
      var locationProvider = Provider.of<LocationProvider>(context, listen: false);
      // print("city: ${locationProvider.cityId}");
      // print("city: ${locationProvider.state}");
      // print("city: ${locationProvider.country}");
      var nameList = userProfileProvider.fullNameController.text.trim().split(' ');
      UpdateUserProfileRequestModel requestModel = UpdateUserProfileRequestModel(
          fName: nameList.length > 2 ? "${nameList[0]} ${nameList[1]}" : nameList.first,
          lName: nameList.length > 2
              ? nameList[2]
              : nameList.length == 2
                  ? nameList.last
                  : null,
          age: age ?? int.parse(userProfileProvider.ageController!.text),
          height: userProfileProvider.height,
          weight: userProfileProvider.weight,
          bloodGroup: userProfileProvider.bloodGroup,
          phoneNo: userProfileProvider.phoneNumberController!.text,
          // cnic: userProfileProvider.cnicController!.text.replaceAll("-", ""),
          email: userProfileProvider.emailController!.text,
          shortBio: userProfileProvider.shortBioController!.text,
          dob: HelperFunction().changeDateTimeFormat('yyyy-MM-dd', "${userProfileProvider.selectedDate}"),
          credentials: false,
          gender: userProfileProvider.gender,
          maritalStatus: userProfileProvider.maritalStatus,
          qualificationId: "${userProfileProvider.qualificationId}",
          // tehsilId: userProfileProvider.tehsilId,
          // districtId: userProfileProvider.districtId,
          // areaId: userProfileProvider.areaId,
          country: locationProvider.country,
          state: locationProvider.state,
          cityId: locationProvider.cityId,
          file: userProfileProvider.userImage != null
              ? "data:image/${userProfileProvider.imageType};base64,${userProfileProvider.imageInBase64}"
              : null,
          createdBy: encryptedId);
      debugPrint("UpdateUserProfileRequestModel: ${requestModel.toJson()}");
      var response = await Api().patchRequest(
          "${ApiUrl.updateUserProfile}/$userProfileId", requestModel.toJson(), context,
          sendToken: true);
      debugPrint("UpdateUserProfileResponse: $response");
      UpdateUserProfileResponseModel responseModel = UpdateUserProfileResponseModel.fromJson(response);
      debugPrint("UpdateUserProfileResponseModel: ${responseModel.toJson()}");
      await GetUserProfileService().callGetUserProfileService(context);
      return ApiCallResponse.completed(responseModel);
    } on BadRequestException {
      return ApiCallResponse.error('Bad Request Exception');
    } on UnauthorisedException {
      return ApiCallResponse.error('The User is Un-authorized');
    } on RequestNotFoundException {
      return ApiCallResponse.error('Request Not Found');
    } on UnAuthorizationException {
      return ApiCallResponse.error('The User is Un-authorized');
    } on InternalServerException {
      return ApiCallResponse.error('Internal Server Error');
    } on ServerNotFoundException {
      return ApiCallResponse.error('Server Not Available');
    } on FetchDataException {
      return ApiCallResponse.error('An Error occurred while Fetching the Data');
    } catch (e) {
      return ApiCallResponse.error(e.toString());
    }
  }
}
