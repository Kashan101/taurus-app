import 'package:flutter/cupertino.dart';
import 'package:taurus/Model/UserMessagesModel/userMessagesResponseModel.dart';

class UserMessagesProvider extends ChangeNotifier {
  UserMessagesResponseModel? _userMessagesResponseModel;

  UserMessagesResponseModel? get userMessagesResponseModel => _userMessagesResponseModel;

  set setUserMessages(UserMessagesResponseModel responseModel) {
    _userMessagesResponseModel = responseModel;
    notifyListeners();
  }
}
