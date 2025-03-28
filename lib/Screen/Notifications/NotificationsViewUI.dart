import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Provider/NotificationsProvider/notificationsProvider.dart';
import 'package:taurus/Utils/HelperFunction/HelperFunction.dart';

import '../../Components/Text/StaticLocalizeText.dart';
import '../../Utils/Constants/ColorConstants.dart';

class NotificationsViewUI extends StatefulWidget {
  const NotificationsViewUI({super.key});

  @override
  State<NotificationsViewUI> createState() => _NotificationsViewUIState();
}

class _NotificationsViewUIState extends State<NotificationsViewUI> {
  @override
  Widget build(BuildContext context) {
    return Consumer<NotificationsProvider>(builder: (context, notificationsProvider, child) {
      var notificationsList =
          notificationsProvider.notificationsResponseModel?.data?.notifications?.toList() ?? [];
      return notificationsProvider.isLoading
          ? Center(child: CupertinoActivityIndicator())
          : notificationsList.isNotEmpty
              ? ListView.builder(
                  shrinkWrap: true,
                  // reverse: true,
                  itemCount: notificationsList.length,
                  itemBuilder: (context, index) {
                    var notificationData = notificationsList[index];
                    return Container(
                      color:
                          notificationData.isRead == 0 ? const Color(0xffF6F6F6) : ColorConstants.whiteColor,
                      // height: 84.sp,
                      padding: EdgeInsets.symmetric(vertical: 19.sp),
                      child: ListTile(
                        leading: FittedBox(
                          child: CircleAvatar(
                            radius: 23.r,
                            backgroundColor: ColorConstants.appPrimaryColor.withOpacity(0.43),
                            child: const Icon(
                              CupertinoIcons.calendar,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        title: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            StaticLocalizedText(
                              jsonDecode(notificationData.body!)['title'].toString(),
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w500,
                            ),
                            StaticLocalizedText(
                              '${getDifference(notificationData.createdAt!)}',
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w400,
                              fontColor: ColorConstants.appPrimaryColor,
                            ),
                          ],
                        ),
                        subtitle: StaticLocalizedText(
                          jsonDecode(notificationData.body!)['detail'].toString(),
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w400,
                          fontColor: ColorConstants.lightGray,
                        ),
                      ),
                    );
                  })
              : Center(
                  child: StaticLocalizedText(
                    "No notifications",
                    fontSize: 14.sp,
                    fontColor: ColorConstants.lightGray,
                  ),
                );
    });
  }

  dynamic getDifference(String notificationTime) {
    var difference = DateTime.now().difference(DateTime.parse(notificationTime));
    if (difference.inHours == 0) {
      return 'now';
    } else if (difference.inHours > 0 && difference.inHours < 24) {
      return '${difference.inHours}h';
    } else if (difference.inHours > 24) {
      return HelperFunction().formatDate(notificationTime, shortStyle: true);
    }
  }
}
