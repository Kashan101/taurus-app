import 'package:flutter/cupertino.dart';
import 'package:sep3/Model/TermsAndCondtiotonsResponseModel/TermsAndCondtiotonsResponseModel.dart';

class TermsAndConditionsProvider extends ChangeNotifier {
  TermsAndConditionsResponseModel? termsAndConditionsResponseModel;

  termsAndConditions(TermsAndConditionsResponseModel data) {
    termsAndConditionsResponseModel = data;
    notifyListeners();
  }
}
