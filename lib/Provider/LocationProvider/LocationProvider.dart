import 'package:flutter/material.dart';
import 'package:taurus/Model/UserProfileModel/GetAreaResponseModel.dart';
import 'package:taurus/Model/UserProfileModel/GetCitiesResponseModel.dart';
import 'package:taurus/Model/UserProfileModel/GetCountriesResponseModel.dart';
import 'package:taurus/Model/UserProfileModel/GetDistrictsResponseModel.dart';
import 'package:taurus/Model/UserProfileModel/GetTehsilResponseModel.dart';

import '../../Service/UserProfileService/GetAreaDataService.dart';
import '../../Service/UserProfileService/GetTehsilsDataService.dart';

class LocationProvider extends ChangeNotifier {
  GetDistrictsResponseModel? getDistrictsResponse;
  GetCountriesResponseModel? getCountriesResponse;
  GetCitiesResponseModel? getCitiesResponse;
  GetTehsilResponseModel? getTehsilResponse;
  GetAreaResponseModel? getAreaResponse;
  int? cityId;
  String? country;
  String? state;
  bool loadingTehsil = false;
  bool loadingArea = false;

  // bool startLoading = false;

  setGetCountriesResponse(GetCountriesResponseModel response) {
    getCountriesResponse = response;
    notifyListeners();
  }

  setGetCitiesResponse(GetCitiesResponseModel response) {
    getCitiesResponse = response;
    notifyListeners();
  }

  /// Districts
  setGetDistrictsResponse(GetDistrictsResponseModel response) {
    getDistrictsResponse = response;
    notifyListeners();
  }

  List<DistrictData> districts = [];
  List<CityData> cities = [];
  List<CountryData> countries = [];

  getDistrictsList() {
    districts.clear();
    var list = getDistrictsResponse?.data ?? [];
    for (var d in list) {
      districts.add(d);
    }
    return districts.map((e) => e.title).toList();
  }

  getCityList() {
    cities.clear();
    var list = getCitiesResponse?.data!.data ?? [];
    for (var d in list) {
      cities.add(d);
    }
    return cities.map((e) => e.title).toList();
  }

  getCountryList() {
    countries.clear();
    var list = getCountriesResponse?.data! ?? [];
    for (var d in list) {
      countries.add(d);
    }
    return countries.map((e) => e.country).toList();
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

  setDistrictTehsilAndAreaId(BuildContext context, {dynamic value, String? type}) {
    if (type == "c") {
      cityId = value;
    } else if (type == "s") {
      state = value;
    } else if (type == "m") {
      country = value;
    }
    notifyListeners();
  }

  resetProvider() {
    cityId = null;
    state = null;
    country = null;
    notifyListeners();
  }
}
