import 'package:flutter/cupertino.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Model/NotificationsModel/NotificationsResponseModel.dart';
import 'package:taurus/Model/genericResponseModel.dart';
import 'package:taurus/Provider/NotificationsProvider/notificationsProvider.dart';
import 'package:taurus/Utils/globalvariables.dart';
import '../../Utils/Constants/ApiUrl.dart';
import '../Api/ApiCallExceptions.dart';
import '../Api/ApiCallFunctions.dart';
import '../Api/ApiCallResponse.dart';

class NotificationServices {
  Future<ApiCallResponse<NotificationsResponseModel>> getNotificationsList(BuildContext context) async {
    try {
      var response =
          await Api().getRequest("${ApiUrl.getNotificationsList}/$userProfileId", context, sendToken: true);
      debugPrint("NotificationsResponse: $response");
      NotificationsResponseModel responseModel = NotificationsResponseModel.fromJson(response);
      debugPrint("NotificationsResponseModel: ${responseModel.toJson()}");
      context.read<NotificationsProvider>().setNotificationsList = responseModel;
      return ApiCallResponse.completed(responseModel);
    } on BadRequestException {
      return ApiCallResponse.error('Bad Request Exception');
    } on UnauthorisedException {
      return ApiCallResponse.error('The User is Un-authorized');
    } on RequestNotFoundException {
      return ApiCallResponse.error('Request Not Found');
    } on UnAuthorizationException {
      return ApiCallResponse.error('The User is Un-authorized');
    } on InternalServerException {
      return ApiCallResponse.error('Internal Server Error');
    } on ServerNotFoundException {
      return ApiCallResponse.error('Server Not Available');
    } on FetchDataException {
      return ApiCallResponse.error('An Error occurred while Fetching the Data');
    } catch (e) {
      return ApiCallResponse.error(e.toString());
    }
  }

  Future<ApiCallResponse<GenericResponseModel>> readNotifications(BuildContext context, dynamic body) async {
    try {
      var response = await Api().postRequest(ApiUrl.readNotifications, body, context, sendToken: true);
      debugPrint("GenericResponse: $response");
      GenericResponseModel responseModel = GenericResponseModel.fromJson(response);
      debugPrint("GenericResponseModel: ${responseModel.toJson()}");
      return ApiCallResponse.completed(responseModel);
    } on BadRequestException {
      return ApiCallResponse.error('Bad Request Exception');
    } on UnauthorisedException {
      return ApiCallResponse.error('The User is Un-authorized');
    } on RequestNotFoundException {
      return ApiCallResponse.error('Request Not Found');
    } on UnAuthorizationException {
      return ApiCallResponse.error('The User is Un-authorized');
    } on InternalServerException {
      return ApiCallResponse.error('Internal Server Error');
    } on ServerNotFoundException {
      return ApiCallResponse.error('Server Not Available');
    } on FetchDataException {
      return ApiCallResponse.error('An Error occurred while Fetching the Data');
    } catch (e) {
      return ApiCallResponse.error(e.toString());
    }
  }

  static final localNotificationsPlugin = FlutterLocalNotificationsPlugin();

  Future<void> requestNotificationPermission() async {
    var status = await Permission.notification.status;
    if (!status.isGranted) {
      status = await Permission.notification.request();
      if (status.isGranted) {
        print('Notification permission granted');
        initializeLocalNotification();
      } else {
        print('Notification permission denied');
      }
    } else {
      print('Notification permission already granted');
      initializeLocalNotification();
    }
  }

  Future<void> initializeLocalNotification() async {
    var initializationSettingsAndroid = const AndroidInitializationSettings("vhw");
    var initializationSettingsIOs = const DarwinInitializationSettings();
    var initSettings =
        InitializationSettings(android: initializationSettingsAndroid, iOS: initializationSettingsIOs);
    localNotificationsPlugin.initialize(initSettings,
        onDidReceiveNotificationResponse: onNotificationClicked);
    localNotificationsPlugin.getNotificationAppLaunchDetails().then((value) {
      if (value!.notificationResponse != null) {
        onNotificationClicked(value.notificationResponse!);
      }
    });
    // await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
    //   alert: true,
    //   badge: true,
    //   sound: true,
    // );
    print("Notifications Initialized");
  }

  Future<void> showNotification(
      {String? id, int length = 0, String? title = "", String? body = "", String? payload}) async {
    var android = const AndroidNotificationDetails('id', 'channel',
        priority: Priority.high,
        importance: Importance.max,
        setAsGroupSummary: true,
        groupAlertBehavior: GroupAlertBehavior.children);
    var iOS = DarwinNotificationDetails(
      badgeNumber: length,
      presentBadge: true,
      presentAlert: true,
      presentSound: true,
    );
    var platform = NotificationDetails(android: android, iOS: iOS);

    await localNotificationsPlugin.show(length, title, body, platform, payload: payload);
  }

  Future<void> onNotificationClicked(NotificationResponse response) async {
    print("Notification Clicked:: ${response.payload}");
  }

  Future<void> onFCMClicked(String? payload) async {
    print("Notification Clicked:: $payload");
  }
}
