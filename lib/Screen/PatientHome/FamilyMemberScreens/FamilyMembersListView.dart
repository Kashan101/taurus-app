import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taurus/Components/CustomAppBarWidget/CustomAppBarWidget.dart';
import 'package:taurus/Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import 'package:taurus/Model/UserProfileModel/FamilyMembersResponseModel.dart';
import 'package:taurus/Screen/DoctorHome/RequestDoctorScreen/FamilyMembersBottomSheetUI.dart';
import 'package:taurus/Screen/PatientHome/FamilyMemberScreens/AddFamilyMemberViewUI.dart';
import 'package:taurus/Screen/PatientHome/FamilyMemberScreens/FamilyMemberListViewUI.dart';
import 'package:taurus/Service/FamilyMemberServices/FamilyMembersService.dart';

import '../../../Service/Api/ApiCallResponse.dart';
import '../../../Utils/Constants/ColorConstants.dart';

class FamilyMembersListView extends StatefulWidget {
  const FamilyMembersListView({super.key});

  @override
  State<FamilyMembersListView> createState() => _FamilyMembersListViewState();
}

class _FamilyMembersListViewState extends State<FamilyMembersListView> {
  Future<ApiCallResponse<FamilyMembersResponseModel>>? _getFamilyMembers;

  @override
  void initState() {
    // TODO: implement initState
    _getFamilyMembers = FamilyMembersService().getFamilyMembers(context);
    super.initState();
  }

  Future _handleRefresh() async {
    print("Refreshing");
    setState(() {
      _getFamilyMembers = FamilyMembersService().getFamilyMembers(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: _handleRefresh,
      child: PopScope(
        canPop: false,
        child: CustomBackgroundLayer(
            child: Scaffold(
          floatingActionButton: _buildFloatingAction(),
          backgroundColor: Colors.transparent,
          appBar: CustomAppBarWidget(
              title: 'Family Member',
              showBackButton: true,
              onBack: () {
                Navigator.of(context).pop(true);
              }),
          body: FutureBuilder<ApiCallResponse<FamilyMembersResponseModel>?>(
              future: _getFamilyMembers,
              builder: (context, AsyncSnapshot<ApiCallResponse<FamilyMembersResponseModel>?> snapshot) {
                if (!snapshot.hasData) {
                  return Center(child: CupertinoActivityIndicator());
                } else {
                  return FamilyMemberListViewUI();
                }
              }),
        )),
      ),
    );
  }

  _buildFloatingAction() {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: InkWell(
        onTap: () {
          Navigator.of(context).push(CupertinoPageRoute(builder: (context) {
            return EditOrUpdateUserFamilyMember(
              data: const {"comeFromDrawer": true},
            );
          })).then((value) {
            if (value != null && value) {
              _handleRefresh();
            }
          });
        },
        child: CircleAvatar(
          radius: 25.r,
          backgroundColor: ColorConstants.appPrimaryColor,
          child: const Icon(
            Icons.person_add,
            color: ColorConstants.whiteColor,
          ),
        ),
      ),
    );
  }
}
