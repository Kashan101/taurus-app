import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:taurus/Service/HiveServices/hiveServices.dart';
import 'package:taurus/Utils/Constants/KeysConstants.dart';

import 'Service/ConnectivityServices/connectivityServices.dart';
import 'Service/NotificationServices/notificationServices.dart';
import 'Utils/globalvariables.dart';
import 'firebase_options.dart';
import 'my_app.dart';

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // If you're going to use other Firebase services in the background, such as Firestore,
  // make sure you call `initializeApp` before using other Firebase services.
  print("Message Clicked:: ${message.notification?.body.toString()}");
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  NotificationServices().showNotification(
      title: message.notification?.title, body: message.notification?.body, payload: message.data['payload']);
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  HiveService().openBox();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  final RemoteMessage? message = await FirebaseMessaging.instance.getInitialMessage();
  if (message != null) {
    print("Message Clicked:: ${message.data['payload']}");
    fcmPayload = message.data['payload'];
  }
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  Stripe.publishableKey = KeysConstant.stripePublishableKey;
  await Stripe.instance.applySettings();
  runApp(const MyApp());
  initNoInternetListener();
}
