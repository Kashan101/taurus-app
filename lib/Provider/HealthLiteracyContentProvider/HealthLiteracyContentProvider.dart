import 'package:flutter/material.dart';
import 'package:taurus/Model/HealthLiteracyContentModel/HealthLiteracyContentResponseModel.dart';

class HealthLiteracyContentProvider extends ChangeNotifier {
  HealthLiteracyContentResponseModel? healthLiteracyContentResponse;

  setHealthLiteracyContentResponse(HealthLiteracyContentResponseModel response) {
    healthLiteracyContentResponse = response;
    notifyListeners();
  }
}
