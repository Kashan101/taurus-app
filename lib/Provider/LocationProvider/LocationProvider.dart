import 'package:flutter/material.dart';
import 'package:sep3/Model/UserProfileModel/GetAreaResponseModel.dart';
import 'package:sep3/Model/UserProfileModel/GetDistrictsResponseModel.dart';
import 'package:sep3/Model/UserProfileModel/GetTehsilResponseModel.dart';

import '../../Service/UserProfileService/GetAreaDataService.dart';
import '../../Service/UserProfileService/GetTehsilsDataService.dart';

class LocationProvider extends ChangeNotifier {
  GetDistrictsResponseModel? getDistrictsResponse;
  GetTehsilResponseModel? getTehsilResponse;
  GetAreaResponseModel? getAreaResponse;
  int? districtId;
  int? tehsilId;
  int? areaId;
  bool loadingTehsil = false;
  bool loadingArea = false;

  // bool startLoading = false;

  /// Districts
  setGetDistrictsResponse(GetDistrictsResponseModel response) {
    getDistrictsResponse = response;
    notifyListeners();
  }

  List<DistrictData> districts = [];

  getDistrictsList() {
    districts.clear();
    var list = getDistrictsResponse?.data ?? [];
    for (var d in list) {
      districts.add(d);
    }
    return districts.map((e) => e.title).toList();
  }

  /// Tehsils
  setGetTehsilResponse(GetTehsilResponseModel response) {
    getTehsilResponse = response;
    notifyListeners();
  }

  List<TehsilData> tehsils = [];

  getTehsilsList() {
    tehsils.clear();
    var list = getTehsilResponse?.data ?? [];
    for (var t in list) {
      tehsils.add(t);
    }
    return tehsils.map((e) => e.title).toList();
  }

  /// Village Councils (used as Areas Previously)
  setGetAreaResponse(GetAreaResponseModel response) {
    getAreaResponse = response;
    notifyListeners();
  }

  List<VillageCouncilData> villageCouncils = [];

  getVCList() {
    villageCouncils.clear();
    var list = getAreaResponse?.data ?? [];
    for (var vc in list) {
      villageCouncils.add(vc);
    }
    return villageCouncils.map((e) => e.title).toList();
  }

  // set setAreaId(int value){
  //   selectedAreaId = value;
  //   notifyListeners();
  // }

  setDistrictTehsilAndAreaId(BuildContext context, {int? id, String? type}) {
    if (type == "d") {
      districtId = id;
      tehsilId = null;
      areaId = null;
      loadingTehsil = true;
      GetTehsilDataService().callGetTehsilDataService(context, districtId: districtId).then((value) {
        loadingTehsil = false;
      });
    } else if (type == "t") {
      tehsilId = id;
      areaId = null;
      loadingArea = true;
      GetAreaDataService().callGetAreaDataService(context, tehsilId: tehsilId).then((value) {
        loadingArea = false;
      });
    } else if (type == "a") {
      areaId = id;
    }
    notifyListeners();
  }

  resetProvider() {
    districtId = null;
    tehsilId = null;
    areaId = null;
    notifyListeners();
  }
}
