import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:sep3/Components/Buttons/CustomFillButton.dart';
import 'package:sep3/Components/CustomAppBarWidget/CustomAppBarWidget.dart';
import 'package:sep3/Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import 'package:sep3/Components/SideMenu/patient_side_menu.dart';
import 'package:sep3/Components/Text/StaticLocalizeText.dart';
import 'package:sep3/Model/UserProfileModel/UserProfileResponseModel.dart';
import 'package:sep3/Provider/UserProfileProvider/UserProfileProvider.dart';
import 'package:sep3/Utils/Constants/AppIcons.dart';
import 'package:sep3/Utils/Constants/ColorConstants.dart';
import 'package:sep3/Utils/Constants/RouteConstants.dart';
import 'package:sep3/Utils/HelperFunction/HelperFunction.dart';
import 'package:sep3/Utils/globalvariables.dart';

import '../../../../Components/SideMenu/chw_side_menu.dart';
import '../../../../Components/SideMenu/doctor_side_menu.dart';
import '../../../../Utils/Constants/AssetsConstants.dart';

class UserProfile extends StatefulWidget {
  const UserProfile({super.key});

  @override
  State<UserProfile> createState() => _UserProfileState();
}

class _UserProfileState extends State<UserProfile> {
  @override
  initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.sizeOf(context);
    return CustomBackgroundLayer(
        child: Consumer<UserProfileProvider>(builder: (context, userProfileProvider, _) {
      var userProfileResponse = userProfileProvider.userProfileResponse;
      var profileData =
          userProfileResponse != null && userProfileResponse.data != null ? userProfileResponse.data : null;
      return Scaffold(
          drawer: HelperFunction().getDrawer(context),
          backgroundColor: Colors.transparent,
          appBar: CustomAppBarWidget(
            title: 'My Profile',
          ),
          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: ListView(
              children: [
                _buildProfileHeader(size, profileData),
                SizedBox(
                  height: 22.sp,
                ),
                _buildPersonalInformation(size, profileData),
                SizedBox(
                  height: 12.sp,
                ),
                _buildLocation(size, profileData),
              ],
            ),
          ));
    }));
  }

  Widget _buildProfileHeader(Size size, UserProfileData? profileData) {
    return Container(
      width: size.width,
      height: 170.sp,
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 13.sp),
      decoration: BoxDecoration(
          color: ColorConstants.whiteColor,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: ColorConstants.appPrimaryColor.withOpacity(0.16))),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.centerRight,
            child: CustomFilledButton(
              width: 52.w,
              height: 20.sp,
              title: "Edit",
              btnColor: ColorConstants.appPrimaryColor,
              borderRadius: BorderRadius.circular(50.r),
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
              onPressed: () {
                Navigator.of(context).pushNamedAndRemoveUntil(
                    RouteConstant.userUpdateProfileUI, (route) => true,
                    arguments: "Update Profile");
              },
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              CircleAvatar(
                maxRadius: 50.r,
                backgroundColor: ColorConstants.appPrimaryColor,
                child: CircleAvatar(
                  maxRadius: 49.r,
                  // radius: 49.r,
                  backgroundImage: NetworkImage(profileData?.file?.path ?? ""),
                ),
              ),
              SizedBox(
                width: 19.w,
              ),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    StaticLocalizedText(
                      profileData?.fullName ?? 'N/A',
                      fontWeight: FontWeight.w500,
                      fontColor: ColorConstants.appPrimaryColor,
                      fontSize: 15.sp,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(
                      height: 8.sp,
                    ),
                    StaticLocalizedText(
                      'Phone no: ${profileData?.phoneNo ?? 'N/A'}',
                      fontWeight: FontWeight.w300,
                      fontColor: ColorConstants.lightGray,
                      fontSize: 12.sp,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(
                      height: 8.sp,
                    ),
                    StaticLocalizedText(
                      'Email: ${profileData?.email ?? 'N/A'}',
                      fontWeight: FontWeight.w300,
                      fontColor: ColorConstants.lightGray,
                      fontSize: 12.sp,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              )
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPersonalInformation(Size size, UserProfileData? profileData) {
    return Column(
      // mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        StaticLocalizedText(
          'Personal Information',
          fontSize: 12.sp,
          fontWeight: FontWeight.w500,
          fontColor: ColorConstants.blackColor,
        ),
        Row(
          children: [_buildDataCard(profileData?.cnic), Spacer(), _buildDataCard(profileData?.dob)],
        ),
        Row(
          children: [
            _buildDataCard(profileData?.gender),
            Spacer(),
            _buildDataCard(profileData?.qualification?.title)
          ],
        )
      ],
    );
  }

  Widget _buildLocation(Size size, UserProfileData? profileData) {
    return Column(
      // mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        StaticLocalizedText(
          'Location',
          fontSize: 12.sp,
          fontWeight: FontWeight.w500,
          fontColor: ColorConstants.blackColor,
        ),
        _buildDataCard(profileData?.district?.title, size.width),
        _buildDataCard(profileData?.tehsil?.title, size.width),
        _buildDataCard(profileData?.areas?.title, size.width),
      ],
    );
  }

  _buildDataCard(String? text, [double? width]) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6.sp),
      child: Container(
        width: width ?? 158.w,
        height: 39.sp,
        decoration: BoxDecoration(
            color: ColorConstants.whiteColor,
            borderRadius: BorderRadius.circular(7.r),
            border: Border.all(color: ColorConstants.borderColor),
            boxShadow: [
              BoxShadow(
                color: ColorConstants.blackColor.withOpacity(0.25),
                blurRadius: 4,
                offset: Offset(0, 4),
              )
            ]),
        child: Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: EdgeInsets.only(left: 20.w),
              child: StaticLocalizedText(
                text ?? 'N/A',
                fontSize: 12.sp,
                fontWeight: FontWeight.w400,
                fontColor: ColorConstants.lightGray,
              ),
            )),
      ),
    );
  }
}
