import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taurus/Components/Buttons/customBackButton.dart';

import '../../Utils/Constants/ColorConstants.dart';
import '../../Utils/Constants/RouteConstants.dart';
import '../Text/StaticLocalizeText.dart';
import '../TextStyle/TextStyle.dart';

PreferredSizeWidget CustomAppBarWidget(
    {final String? title,
    // final Function()? onNotificationPressed,
    final Function()? onBack,
    bool showBackButton = false,
    bool showActions = false,
    List<Widget>? customActions}) {
  return AppBar(
    // systemOverlayStyle: const SystemUiOverlayStyle(
    //   statusBarColor: Colors.transparent,
    //   // Status bar brightness (optional)
    //   statusBarIconBrightness: Brightness.dark, // For Android (dark icons)
    //   statusBarBrightness: Brightness.light, // For iOS (dark icons)
    // ),
    backgroundColor: Colors.transparent,
    elevation: 0.0,
    centerTitle: true,
    leadingWidth: 66.w,
    title: StaticLocalizedText(
      title ?? '',
      fontWeight: FontWeight.w500,
      fontSize: 18.sp,
      fontColor: ColorConstants.blackColor,
    ),
    leading: Builder(builder: (context) {
      return showBackButton
          ? CustomBackButton(
              onTap: onBack ??
                  () {
                    Navigator.pop(context);
                  },
            )
          : IconButton(
              icon: const Icon(
                Icons.menu,
                color: ColorConstants.appPrimaryColor,
              ),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            );
    }),
    actions: showActions
        ? [
            Builder(builder: (context) {
              return IconButton(
                  color: Colors.black,
                  icon: const Icon(
                    CupertinoIcons.bell_fill,
                    color: ColorConstants.appPrimaryColor,
                  ),
                  onPressed: () {
                    Navigator.of(context)
                        .pushNamedAndRemoveUntil(RouteConstant.notificationsUI, (route) => true);
                  });
            }),
          ]
        : customActions ?? [],
  );
}
