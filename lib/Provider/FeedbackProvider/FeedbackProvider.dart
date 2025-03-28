import 'package:flutter/cupertino.dart';
import 'package:taurus/Model/FeedbackResponseModel/FeedbackResponseModel.dart';

class FeedbackProvider extends ChangeNotifier {
  FeedbackResponseModel? feedbackResponseModel;
  List type = ["Feedback", "Suggestion"];
  String? selectedValue;
  TextEditingController commentController = TextEditingController();
  double? selectRating = 0;

  feedback(FeedbackResponseModel data) {
    feedbackResponseModel = data;
    notifyListeners();
  }
}
