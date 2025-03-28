import 'package:flutter/cupertino.dart';
import 'package:taurus/Model/FAQResponseModel/FAQResponseModel.dart';

class FAQProvider extends ChangeNotifier {
  FAQResponseModel? faqResponseModel;

  faq(FAQResponseModel data) {
    faqResponseModel = data;
    notifyListeners();
  }
}
