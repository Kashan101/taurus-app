import 'package:flutter/cupertino.dart';
import 'package:taurus/Model/TranslationResponseModel/TranslationResponseModel.dart';

class TranslationProvider extends ChangeNotifier {
  TranslationResponseModel? translationResponseModel;

  setTranslations(TranslationResponseModel data) {
    translationResponseModel = data;
    notifyListeners();
  }
}
