import 'package:flutter/cupertino.dart';
import 'package:sep3/Model/FAQResponseModel/FAQResponseModel.dart';

class FAQProvider extends ChangeNotifier {
  FAQResponseModel? faqResponseModel;

  faq(FAQResponseModel data) {
    faqResponseModel = data;
    notifyListeners();
  }
}
