import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/ShowToast/ShowToast.dart';
import 'package:taurus/Model/AuthModel/LoginResponseModel.dart';
import 'package:taurus/Provider/BottomNavigationProvider/BottomNavigationProvider.dart';
import 'package:taurus/Service/AuthService/LogoutServices.dart';
import 'package:taurus/Service/UserProfileService/GetAreaDataService.dart';
import 'package:taurus/Service/UserProfileService/GetTehsilsDataService.dart';

import '../../Service/SharePreferencesService/SharePreferenceService.dart';
import '../../Utils/Constants/KeysConstants.dart';
import '../../Utils/Constants/RouteConstants.dart';

class AuthProvider extends ChangeNotifier {
  LoginResponseModel? loginResponseModel;
  bool passwordVisible = true;
  bool confirmPasswordVisible = true;
  bool agreeTermsAndCondition = false;
  TextEditingController cnicController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  TextEditingController pinController = TextEditingController();
  TextEditingController fullNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController genderController = TextEditingController();
  int? districtId;
  int? tehsilId;
  int? areaId;

  bool startLoading = false;

  setLoginResponse(LoginResponseModel response) {
    loginResponseModel = response;
    notifyListeners();
  }

  setPasswordVisible() {
    passwordVisible = !passwordVisible;
    notifyListeners();
  }

  setConfirmPasswordVisible() {
    confirmPasswordVisible = !confirmPasswordVisible;
    notifyListeners();
  }

  setAgreeTermsAndCondition() {
    agreeTermsAndCondition = !agreeTermsAndCondition;
    notifyListeners();
  }

  setDistrictTehsilAndAreaId(BuildContext context, {int? id, String? type}) {
    if (type == "d") {
      districtId = id;
      tehsilId = null;
      areaId = null;
      startLoading = true;
      GetTehsilDataService().callGetTehsilDataService(context, districtId: districtId).then((value) {
        startLoading = false;
      });
    } else if (type == "t") {
      tehsilId = id;
      areaId = null;
      startLoading = true;
      GetAreaDataService().callGetAreaDataService(context, tehsilId: tehsilId).then((value) {
        startLoading = false;
      });
    } else if (type == "a") {
      areaId = id;
    }
    notifyListeners();
  }

  resetAll() {
    fullNameController.clear();
    emailController.clear();
    cnicController.clear();
    phoneNumberController.clear();
    passwordController.clear();
    pinController.clear();
    passwordController.clear();
    confirmPasswordController.clear();
    agreeTermsAndCondition = false;
    notifyListeners();
  }

  logout(BuildContext context, {bool alreadyLoggedOut = false}) async {
    if (alreadyLoggedOut) {
      removeCredentialsAndNavigate(context);
    } else {
      try {
        var response = await LogoutServices().logoutUser(context);
        if (response.responseData != null && response.responseData!.success!) {
          removeCredentialsAndNavigate(context);
        }
      } catch (e) {
        ShowToast().showToast(context, 'something went wrong');
      }
    }
  }

  removeCredentialsAndNavigate(BuildContext context) {
    Future.wait([
      SharedPreferencesService().remove(KeysConstant.accessToken),
      SharedPreferencesService().remove(KeysConstant.encryptedId),
      SharedPreferencesService().remove(KeysConstant.userId),
      SharedPreferencesService().remove(KeysConstant.userProfileId),
    ]);
    context.read<BottomNavigationProvider>().setSelectedIndex(0);
    Navigator.of(context).pushNamedAndRemoveUntil(RouteConstant.welcomeUI, (route) => false);
  }
}
