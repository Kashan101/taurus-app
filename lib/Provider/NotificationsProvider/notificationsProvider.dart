import 'package:flutter/cupertino.dart';
import 'package:taurus/Model/NotificationsModel/NotificationsMarkReadRequestModel.dart';
import 'package:taurus/Model/NotificationsModel/NotificationsResponseModel.dart';

class NotificationsProvider extends ChangeNotifier {
  NotificationsResponseModel? _notificationsResponseModel;

  NotificationsResponseModel? get notificationsResponseModel => _notificationsResponseModel;

  set setNotificationsList(NotificationsResponseModel responseModel) {
    _notificationsResponseModel = responseModel;
    notifyListeners();
    setNotificationCount = responseModel.data?.count;
  }

  List<NotificationsMarkReadRequestModel> getUnreadNotificationsId() {
    List<NotificationsMarkReadRequestModel> unreadNotificationsIds = [];
    notificationsResponseModel?.data?.notifications?.forEach((element) {
      if (element.isRead == 0) {
        unreadNotificationsIds.add(NotificationsMarkReadRequestModel(id: element.id!));
      }
    });
    return unreadNotificationsIds;
  }

  bool isLoading = false;

  set setLoading(bool value) {
    isLoading = value;
    notifyListeners();
  }

  int? unReadNotificationCount = 0;

  set setNotificationCount(value) {
    unReadNotificationCount = value;
    notifyListeners();
  }
}
