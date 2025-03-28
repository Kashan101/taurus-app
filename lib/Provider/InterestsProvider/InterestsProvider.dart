import 'package:flutter/cupertino.dart';
import 'package:taurus/Model/InterestsModel/InterestsResponseModel.dart';

class InterestsProvider extends ChangeNotifier {
  InterestsResponseModel? _interestsResponseModel;

  InterestsResponseModel? get interestsResponseModel => _interestsResponseModel;

  set setInterestsList(InterestsResponseModel responseModel) {
    _interestsResponseModel = responseModel;
    notifyListeners();
  }

  List<int> selectedInterests = [];

  addSelectedInterests(int index) {
    if (selectedInterests.contains(index)) {
      selectedInterests.remove(index);
    } else {
      selectedInterests.add(index);
    }
    notifyListeners();
  }

  resetProvider() {
    selectedInterests.clear();
    notifyListeners();
  }
}
