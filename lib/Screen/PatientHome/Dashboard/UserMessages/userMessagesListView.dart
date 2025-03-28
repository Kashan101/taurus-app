import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:taurus/Model/UserMessagesModel/userMessagesResponseModel.dart';
import 'package:taurus/Screen/PatientHome/Dashboard/UserMessages/userMessagesListViewUI.dart';
import 'package:taurus/Service/UserMessagesServices/UserMessagesServices.dart';

import '../../../../Components/CustomAppBarWidget/CustomAppBarWidget.dart';
import '../../../../Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import '../../../../Service/Api/ApiCallResponse.dart';
import '../../../../Utils/Constants/ColorConstants.dart';

class UserMessagesListView extends StatefulWidget {
  const UserMessagesListView({super.key});

  @override
  State<UserMessagesListView> createState() => _UserMessagesListViewState();
}

class _UserMessagesListViewState extends State<UserMessagesListView> {
  Future<ApiCallResponse<UserMessagesResponseModel>>? _getUserMessages;

  @override
  void initState() {
    // TODO: implement initState
    _getUserMessages = UserMessagesServices().getUserMessages(context);
    super.initState();
  }

  Future<void> _handleRefresh() async {
    setState(() {
      _getUserMessages = UserMessagesServices().getUserMessages(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.sizeOf(context);
    return CustomBackgroundLayer(
        child: RefreshIndicator(
      onRefresh: _handleRefresh,
      child: Scaffold(
        backgroundColor: ColorConstants.transparent,
        appBar: CustomAppBarWidget(
          title: 'Messages',
          showBackButton: true,
        ),
        body: FutureBuilder<ApiCallResponse<UserMessagesResponseModel>?>(
            future: _getUserMessages,
            builder: (context, AsyncSnapshot<ApiCallResponse<UserMessagesResponseModel>?> snapshot) {
              if (!snapshot.hasData) {
                return const Center(child: CupertinoActivityIndicator());
              } else if (snapshot.hasError) {
                return SizedBox();
              } else {
                return UserMessagesListViewUI(handleRefresh: _handleRefresh);
              }
            }),
      ),
    ));
  }
}
