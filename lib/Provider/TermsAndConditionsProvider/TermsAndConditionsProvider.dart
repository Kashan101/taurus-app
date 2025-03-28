import 'package:flutter/cupertino.dart';
import 'package:taurus/Model/TermsAndCondtiotonsResponseModel/TermsAndCondtiotonsResponseModel.dart';

class TermsAndConditionsProvider extends ChangeNotifier {
  TermsAndConditionsResponseModel? termsAndConditionsResponseModel;

  termsAndConditions(TermsAndConditionsResponseModel data) {
    termsAndConditionsResponseModel = data;
    notifyListeners();
  }
}
