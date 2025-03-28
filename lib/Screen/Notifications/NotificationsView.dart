import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/CustomAppBarWidget/CustomAppBarWidget.dart';
import 'package:taurus/Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import 'package:taurus/Components/ShowToast/ShowToast.dart';
import 'package:taurus/Model/NotificationsModel/NotificationsResponseModel.dart';
import 'package:taurus/Provider/NotificationsProvider/notificationsProvider.dart';
import 'package:taurus/Screen/Notifications/NotificationsViewUI.dart';
import 'package:taurus/Service/NotificationServices/notificationServices.dart';
import '../../Components/Text/StaticLocalizeText.dart';
import '../../Service/Api/ApiCallResponse.dart';
import '../../Utils/Constants/ColorConstants.dart';

class NotificationsView extends StatefulWidget {
  const NotificationsView({super.key});

  @override
  State<NotificationsView> createState() => _NotificationsViewState();
}

class _NotificationsViewState extends State<NotificationsView> {
  Future<ApiCallResponse<NotificationsResponseModel>>? _getNotifications;

  @override
  void initState() {
    // TODO: implement initState
    _getNotifications = NotificationServices().getNotificationsList(context);
    super.initState();
  }

  Future<void> _handleRefresh() async {
    setState(() {
      _getNotifications = NotificationServices().getNotificationsList(context);
    });
    await Future.delayed(const Duration(milliseconds: 1500));
  }

  @override
  Widget build(BuildContext context) {
    return CustomBackgroundLayer(
        child: Scaffold(
      backgroundColor: Colors.transparent,
      appBar: CustomAppBarWidget(
          title: 'Notifications', showBackButton: true, customActions: [_buildMarkAsReadButton()]),
      body: RefreshIndicator(
        onRefresh: _handleRefresh,
        child: FutureBuilder<ApiCallResponse<NotificationsResponseModel>?>(
            future: _getNotifications,
            builder: (context, AsyncSnapshot<ApiCallResponse<NotificationsResponseModel>?> snapshot) {
              if (!snapshot.hasData) {
                return const Center(child: CupertinoActivityIndicator());
              } else {
                return NotificationsViewUI();
              }
            }),
      ),
    ));
  }

  _buildMarkAsReadButton() {
    return InkWell(
      onTap: () async {
        var notificationProvider = context.read<NotificationsProvider>();
        var ids = notificationProvider.getUnreadNotificationsId();
        print(jsonEncode(ids));
        notificationProvider.setLoading = true;
        var response = await NotificationServices().readNotifications(context, ids);
        if (response.responseData != null && response.responseData!.success!) {
          _handleRefresh().then((value) {
            notificationProvider.setLoading = false;
          });
        } else {
          notificationProvider.setLoading = false;
          ShowToast().showToast(context, response.responseData?.error ?? 'Something went wrong');
        }
      },
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        child: SizedBox(
          height: 30.sp,
          child: Center(
            child: StaticLocalizedText(
              'Mark all as Read',
              fontWeight: FontWeight.w500,
              fontSize: 9.sp,
              fontColor: ColorConstants.appPrimaryColor,
            ),
          ),
        ),
      ),
    );
  }
}
