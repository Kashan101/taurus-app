import 'package:flutter/cupertino.dart';
import 'package:sep3/Model/RequestModel/RequestLogResponseModel.dart';

class RequestLogsProvider extends ChangeNotifier {
  RequestLogsResponseModel? _requestLogsResponseModel;

  RequestLogsResponseModel? get requestLogsResponseModel => _requestLogsResponseModel;

  set setRequestLogs(RequestLogsResponseModel responseModel) {
    _requestLogsResponseModel = responseModel;
    notifyListeners();
  }
}
