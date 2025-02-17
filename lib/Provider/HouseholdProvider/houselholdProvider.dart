import 'package:flutter/cupertino.dart';

import '../../Model/HouseholdModel/householdResponseModel.dart';
import '../../Model/HouseholdModel/householdStoreResponseModel.dart';

class HouseholdProvider extends ChangeNotifier {
  HouseHoldResponseModel? _houseHoldResponseModel;

  HouseHoldResponseModel? get houseHoldResponseModel => _houseHoldResponseModel;

  HouseHoldStoreResponseModel? _houseHoldStoreResponseModel;

  HouseHoldStoreResponseModel? get householdStoreResponseModel => _houseHoldStoreResponseModel;

  List<HouseHoldData> householdData = [];

  set setHouseholds(HouseHoldResponseModel responseModel) {
    _houseHoldResponseModel = responseModel;
    notifyListeners();
  }

  set setNewHousehold(HouseHoldStoreResponseModel responseModel) {
    _houseHoldStoreResponseModel = responseModel;
    notifyListeners();
  }

  setHouseHoldList() {
    householdData.clear();
    var list = houseHoldResponseModel?.data ?? [];
    for (var h in list) {
      householdData.add(h);
    }
    return householdData.map((e) => e.houseNo).toList();
  }

  String? household;

  set setHousehold(val) {
    household = val;
    notifyListeners();
  }
}
