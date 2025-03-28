import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Model/UserProfileModel/UpdateUserProfileRequestModel.dart';
import 'package:taurus/Model/UserProfileModel/CreateAndUpdateUserProfileResponseModel.dart';
import 'package:taurus/Provider/AuthProvider/AuthProvider.dart';
import 'package:taurus/Provider/InterestsProvider/InterestsProvider.dart';
import 'package:taurus/Service/Api/ApiCallExceptions.dart';
import 'package:taurus/Service/Api/ApiCallFunctions.dart';
import 'package:taurus/Service/Api/ApiCallResponse.dart';
import 'package:taurus/Utils/Constants/ApiUrl.dart';

class RegisterUserProfileService {
  Future<ApiCallResponse<UpdateUserProfileResponseModel>> callRegisterUserProfileService(
    BuildContext context,
  ) async {
    try {
      var authProvider = Provider.of<AuthProvider>(context, listen: false);
      var interestsProvider = Provider.of<InterestsProvider>(context, listen: false);
      UpdateUserProfileRequestModel requestModel = UpdateUserProfileRequestModel(
          fName: authProvider.fullNameController.text.split(" ").first,
          lName: authProvider.fullNameController.text.trim().contains(" ")
              ? authProvider.fullNameController.text.split(" ").last
              : "",
          cnic: authProvider.cnicController.text.replaceAll("-", ""),
          phoneNo: authProvider.phoneNumberController.text,
          password: authProvider.passwordController.text,
          confirmPassword: authProvider.confirmPasswordController.text,
          email: authProvider.emailController.text,
          districtId: authProvider.districtId,
          tehsilId: authProvider.tehsilId,
          areaId: authProvider.areaId,
          gender: authProvider.genderController.text,
          credentials: false,
          interests: interestsProvider.selectedInterests);
      debugPrint("SignupRequestModel: ${requestModel.toJson()}");
      var response =
          await Api().postRequest(ApiUrl.userRegister, requestModel.toJson(), context, sendToken: true);
      debugPrint("UpdateUserProfileResponse: $response");
      UpdateUserProfileResponseModel responseModel = UpdateUserProfileResponseModel.fromJson(response);
      debugPrint("UpdateUserProfileResponseModel: ${responseModel.toJson()}");
      // await GetUserProfileService().callGetUserProfileService(context);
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
