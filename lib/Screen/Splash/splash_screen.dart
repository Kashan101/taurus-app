import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taurus/Components/AppLoader/AppLoader.dart';
import 'package:taurus/Model/TranslationResponseModel/TranslationResponseModel.dart';
import 'package:taurus/Screen/ErrorScreen/ErrorScreen.dart';
import 'package:taurus/Service/Api/ApiCallResponse.dart';
import 'package:taurus/Service/NotificationServices/notificationServices.dart';
import 'package:taurus/Service/SharePreferencesService/SharePreferenceService.dart';
import 'package:taurus/Service/TranslationService/TranslationService.dart';
import 'package:taurus/Utils/Constants/ColorConstants.dart';
import 'package:taurus/Utils/Constants/KeysConstants.dart';
import 'package:taurus/Utils/globalvariables.dart' as globals;

import '../../Utils/Constants/AssetsConstants.dart';
import '../../Utils/Constants/RouteConstants.dart';
import '../../Utils/globalvariables.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  FirebaseMessaging? messaging;

  checkUserLogin() async {
    try {
      ApiCallResponse<TranslationResponseModel>? response =
          await TranslationService().getTranslation(context);
      bool checkUserLogin = await SharedPreferencesService().checkKey(KeysConstant.accessToken);
      userType = await SharedPreferencesService().getString(KeysConstant.userType);
      String? encryptedId = await SharedPreferencesService().getString(KeysConstant.encryptedId);
      SharedPreferencesService().getString(KeysConstant.userProfileId).then((value) {
        if (value != null && value.isNotEmpty) {
          globals.userProfileId = int.parse(value);
          globals.userEncryptedId = encryptedId;
        }
      });

      if (response?.responseData?.success == true) {
        if (checkUserLogin) {
          if (userType == "chw") {
            Future.delayed(const Duration(milliseconds: 2500), () {
              Navigator.of(context).pushNamedAndRemoveUntil(RouteConstant.chwHomeUI, (route) => false);
            });
          } else if (userType == "user") {
            Future.delayed(const Duration(milliseconds: 2500), () {
              Navigator.of(context)
                  .pushNamedAndRemoveUntil(RouteConstant.patientHomeScreenUI, (route) => false);
            });
          } else if (userType == "doctor") {
            Future.delayed(const Duration(milliseconds: 2500), () {
              Navigator.of(context).pushNamedAndRemoveUntil(RouteConstant.doctorHomeUI, (route) => false);
            });
          }
        } else {
          Future.delayed(const Duration(milliseconds: 2500), () {
            Navigator.of(context).pushNamedAndRemoveUntil(RouteConstant.welcomeUI, (route) => false);
          });
        }
      } else {
        //ShowToast().showFlushBar(context, message: "Facing some data calling issue", error: true);
        Future.delayed(const Duration(milliseconds: 2500), () {
          Navigator.of(context).pushNamedAndRemoveUntil(RouteConstant.welcomeUI, (route) => false);
        });
      }
    } catch (e) {
      print('Exception:: ${e}');
      Navigator.of(context).pushAndRemoveUntil(CupertinoPageRoute(builder: (context) {
        return ErrorScreen(
          retry: checkUserLogin,
        );
      }), (route) => false);
    } finally {}
  }

  getFcmToken() async {
    fcmToken = await SharedPreferencesService().getString(KeysConstant.fcmToken);
    if (fcmToken == null || fcmToken!.isEmpty) {
      messaging = FirebaseMessaging.instance;
      if (Platform.isAndroid) {
        fcmToken = await messaging?.getToken();
      } else {
        fcmToken = await messaging?.getAPNSToken();
      }

      await SharedPreferencesService().setString(KeysConstant.fcmToken, fcmToken);
    }
    debugPrint('Fcm Token:: $fcmToken');
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    NotificationServices().requestNotificationPermission();
    if (fcmPayload != null) {
      NotificationServices().onFCMClicked(fcmPayload);
    }
    checkUserLogin();

    getFcmToken();
    FirebaseMessaging.onMessage.listen((RemoteMessage event) {
      print("message recieved");
      print(event.notification?.body);
      NotificationServices().showNotification(
          title: event.notification?.title, body: event.notification?.body, payload: event.data['payload']);
      try {
        if (context.mounted) {
          setState(() {
            NotificationServices().getNotificationsList(context);
          });
        }
      } catch (e) {
        print(e);
      }
    });

    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      print('Message clicked!:: ${message.data['payload']}');
      NotificationServices().onFCMClicked(message.data['payload']);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        body: Container(
            height: double.infinity,
            width: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AssetConstants().bgImage),
                fit: BoxFit.cover,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(),
                Column(
                  children: [
                    SizedBox(
                        width: 144.sp,
                        height: 144.sp,
                        child: Image.asset(
                            fit: BoxFit.cover, alignment: Alignment.center, AssetConstants().logoImage)),
                    // SizedBox(
                    //   height: 10.sp,
                    // ),
                    SizedBox(
                        width: 300.w,
                        height: 150.sp,
                        child: Image.asset(
                            width: double.infinity,
                            height: double.infinity,
                            fit: BoxFit.contain,
                            alignment: Alignment.center,
                            AssetConstants.appLogo)),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 16.0),
                  child: AppLoader(
                    loaderColor: ColorConstants.appPrimaryColor,
                  ),
                )
              ],
            )));
  }
}
