import 'package:flutter/cupertino.dart';
import 'package:taurus/Model/NearByFacilityResponseModel/NearByFacilityResponseModel.dart';

class NearFacilityCenterProvider extends ChangeNotifier {
  NearByFacilityResponseModel? nearByFacilityResponseModel;

  List<NearbyFacilityData> filteredFacilityCenters = [];
  TextEditingController searchController = TextEditingController();

  setFacilityCenter(NearByFacilityResponseModel data) {
    nearByFacilityResponseModel = data;
    notifyListeners();
    setFilteredFacilityCentersList();
  }

  setFilteredFacilityCentersList() {
    filteredFacilityCenters.clear();
    var facilityCenters = nearByFacilityResponseModel?.data?.toList() ?? [];
    if (searchController.text.isEmpty) {
      filteredFacilityCenters.addAll(facilityCenters);
    } else {
      for (var fc in facilityCenters) {
        if (fc.title!.toLowerCase().contains(searchController.text.toLowerCase())) {
          filteredFacilityCenters.add(fc);
        }
      }
      notifyListeners();
    }
    notifyListeners();
  }
}
