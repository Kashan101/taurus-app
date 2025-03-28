import 'package:flutter/cupertino.dart';
import 'package:taurus/Model/KnowledgeModel/KnowledgeCategoryResponseModel.dart';
import 'package:taurus/Service/KnowledgeServices/knowledgeServices.dart';
import 'package:taurus/Utils/Constants/AssetsConstants.dart';

class KnowledgeProvider extends ChangeNotifier {
  KnowledgeCategoryResponseModel? _knowledgeCategoryResponseModel;

  KnowledgeCategoryResponseModel? get knowledgeCategoryResponseModel => _knowledgeCategoryResponseModel;

  set setKnowledgeCategories(KnowledgeCategoryResponseModel responseModel) {
    _knowledgeCategoryResponseModel = responseModel;
    notifyListeners();
  }

  /// chat AI
  bool isLoading = false;

  set setLoading(value) {
    isLoading = value;
    notifyListeners();
  }

  List<ChatMessage> chatMessages = [];

  sendMessage(BuildContext context, String message) async {
    setLoading = true;
    addMessage(true, message);
    try {
      var response = await KnowledgeServices().getKnowledgeByAI(context, message);
      if (response.responseData != null && response.responseData!.success!) {
        if (response.responseData?.data != null) {
          var list = response.responseData?.data?.toList();
          if (list!.isNotEmpty) {
            addMessage(false, 'Here are some result found');
            for (var data in list) addMessage(false, data);
          } else {
            addMessage(false, 'No result');
          }
        }
      }
    } catch (e) {
    } finally {
      setLoading = false;
    }
  }

  addMessage(bool isSender, dynamic message) {
    chatMessages.insert(0, ChatMessage(isSender: isSender, message: message));
    notifyListeners();
  }
}

class ChatMessage {
  final bool isSender;
  final String? message;

  ChatMessage({this.isSender = true, this.message});
}
