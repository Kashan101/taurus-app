import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Model/UserProfileModel/UserProfileResponseModel.dart';
import 'package:taurus/Provider/NotificationsProvider/notificationsProvider.dart';

import '../../Service/NotificationServices/notificationServices.dart';
import '../../Utils/Constants/AssetsConstants.dart';
import '../../Utils/Constants/ColorConstants.dart';
import '../../Utils/Constants/RouteConstants.dart';
import '../../Utils/globalvariables.dart';
import '../AppNetworkImage/AppNetworkImage.dart';
import '../Buttons/CustomFillButton.dart';
import '../Text/StaticLocalizeText.dart';

PreferredSizeWidget DashboardHeaderWidget(BuildContext context, {final UserProfileData? profileData}) {
  NotificationServices().getNotificationsList(context);

  return AppBar(
    toolbarHeight: 100.sp,
    title: Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Align(
          alignment: Alignment.center,
          child: Image.asset(
            AssetConstants.appLogo,
            fit: BoxFit.cover,
            width: 90.w,
            height: 35.sp,
          ),
        ),
        Row(
          children: [
            ClipOval(
              child: SizedBox.fromSize(
                size: Size.fromRadius(24.sp),
                child: appNetworkImage(
                    profileData?.file?.path ?? "", double.infinity, double.infinity, BoxFit.cover,
                    showDefaultProfileImage: true),
              ),
            ),
            SizedBox(
              width: 15.w,
            ),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  StaticLocalizedText(
                    profileData?.fullName ?? "",
                    fontWeight: FontWeight.bold,
                    fontColor: ColorConstants.whiteColor,
                    fontSize: 16.0,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(
                    height: 4.0,
                  ),
                  StaticLocalizedText(
                    fontSize: 12.0,
                    "Welcome Back",
                    fontColor: ColorConstants.whiteColor,
                  )
                ],
              ),
            ),
          ],
        ),
      ],
    ),
    titleSpacing: 0,
    leading: Builder(
      builder: (BuildContext context) {
        return Padding(
          padding: EdgeInsets.only(top: 35.w),
          child: IconButton(
            icon: const Icon(
              Icons.menu,
              color: ColorConstants.whiteColor,
            ),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),
        );
      },
    ),
    flexibleSpace: Container(
      decoration: BoxDecoration(
          gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: ColorConstants.ratingStarGradient)),
    ),
    backgroundColor: ColorConstants.appDarkPrimaryColor,
    elevation: 0.0,
    actions: [
      userType == 'user'
          ? InkWell(
              onTap: () {
                showReminderDialog(context);
              },
              child: Padding(
                padding: EdgeInsets.only(top: 35.w),
                child: Container(
                  height: 32,
                  width: 32,
                  child: Image.asset(AssetConstants().timeToTake),
                ),
              ),
            )
          : SizedBox(),
      Consumer<NotificationsProvider>(builder: (context, notificationProvider, child) {
        return Padding(
          padding: EdgeInsets.only(right: 17.w, top: 35.w),
          child: InkWell(
            onTap: () {
              Navigator.of(context).pushNamedAndRemoveUntil(RouteConstant.notificationsUI, (route) => true);
            },
            child: SizedBox(
              width: 24.sp,
              height: 24.sp,
              child: Stack(
                children: [
                  const Center(
                    child: Icon(
                      CupertinoIcons.bell_fill,
                      color: ColorConstants.whiteColor,
                    ),
                  ),
                  notificationProvider.unReadNotificationCount != 0
                      ? Positioned(
                          top: 0,
                          right: 0,
                          child: Badge(
                            backgroundColor: Color(0xFFFF0000),
                            smallSize: 10.sp,
                          ),
                        )
                      : SizedBox()
                ],
              ),
            ),
          ),
        );
      }),
    ],
  );
}

Future<void> showReminderDialog(BuildContext context) async {
  if (userType == "chw") {
  } else {
    var appBar = AppBar();
    Dialog errorDialog = Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)), //this right here
      child: SizedBox(
        height: (MediaQuery.of(context).size.height - appBar.preferredSize.height) / 2,
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Image.asset(AssetConstants().timeToTake),
              const SizedBox(
                height: 8.0,
              ),
              CustomFilledButton(
                width: 144.0,
                height: 32.0,
                fontSize: 12,
                title: "OK",
                textColor: ColorConstants.whiteColor,
                btnColor: ColorConstants.appPrimaryColor,
                fontWeight: FontWeight.w700,
                onPressed: () {
                  Navigator.of(context).pop();

                  // Navigator.of(context)
                  //     .pushNamedAndRemoveUntil(
                  //         RouteConstant.doctorHomeUI,
                  //         (route) => false);
                },
              ),
            ],
          ),
        ),
      ),
    );
    showDialog(barrierDismissible: true, context: context, builder: (BuildContext context) => errorDialog);
  }
}
