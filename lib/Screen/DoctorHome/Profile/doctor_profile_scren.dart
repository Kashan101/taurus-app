import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/AppNetworkImage/AppNetworkImage.dart';
import 'package:taurus/Components/Buttons/CustomFillButton.dart';
import 'package:taurus/Components/CustomOutlineTextField/CustomOutlineTextField.dart';
import 'package:taurus/Components/Text/StaticLocalizeText.dart';
import 'package:taurus/Provider/UserProfileProvider/UserProfileProvider.dart';
import 'package:taurus/Utils/Constants/ColorConstants.dart';
import 'package:taurus/Utils/Constants/RouteConstants.dart';

import '../../../Components/SideMenu/doctor_side_menu.dart';
import '../../../Utils/Constants/AssetsConstants.dart';

class DoctorProfileScreen extends StatefulWidget {
  const DoctorProfileScreen({super.key, required this.title});

  final Object title;

  @override
  State<DoctorProfileScreen> createState() => _DoctorProfileScreenState();
}

class _DoctorProfileScreenState extends State<DoctorProfileScreen> {
  late final Object title;

  @override
  initState() {
    this.title = widget.title;
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        Image.asset(
          AssetConstants().bgImage,
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          fit: BoxFit.cover,
        ),
        Consumer<UserProfileProvider>(builder: (context, userProfileProvider, _) {
          var userProfileResponse = userProfileProvider.userProfileResponse;
          var profileData = userProfileResponse != null && userProfileResponse.data != null
              ? userProfileResponse.data
              : null;

          return Scaffold(
              drawer: SizedBox(width: MediaQuery.of(context).size.width * 0.70, child: DoctorSideMenu()),
              backgroundColor: Colors.transparent,
              appBar: AppBar(
                backgroundColor: Colors.transparent,
                elevation: 0.0,
                title: Center(
                  child: StaticLocalizedText(
                    "My Profile",
                    fontWeight: FontWeight.bold,
                    fontColor: ColorConstants.blackColor,
                  ),
                ),
                leading: Builder(
                  builder: (BuildContext context) {
                    return RotatedBox(
                      quarterTurns: 1,
                      child: IconButton(
                        icon: Icon(
                          Icons.bar_chart_rounded,
                          color: ColorConstants.appPrimaryColor,
                        ),
                        onPressed: () => Scaffold.of(context).openDrawer(),
                      ),
                    );
                  },
                ),
                actions: [
                  IconButton(
                      color: Colors.black,
                      icon: Icon(
                        Icons.notifications,
                        color: ColorConstants.appPrimaryColor,
                      ),
                      onPressed: () {
                        Navigator.of(context).pushNamedAndRemoveUntil(
                            RouteConstant.notificationsUI, (route) => true,
                            arguments: title);
                      }),
                ],
              ),
              body: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15.sp),
                  child: Column(
                    children: [
                      ClipOval(
                        child: SizedBox.fromSize(
                          size: Size.fromRadius(50.sp),
                          child: appNetworkImage(
                              profileData?.file?.path ?? "", double.infinity, double.infinity, BoxFit.cover,
                              showDefaultProfileImage: true),
                        ),
                      ),
                      SizedBox(
                        height: 8.0,
                      ),
                      CustomOutlineTextFormField(
                        innerPadding: 10.0,
                        controller: userProfileProvider.fullNameController,
                        hintText: "Full Name",
                        readOnly: true,
                        keyboardType: TextInputType.name,
                        selectedBorderSideColor: ColorConstants.appDarkPrimaryColor,
                        borderSideColor: ColorConstants.lightGray,
                      ),
                      // SizedBox(
                      //   height: 8.0,
                      // ),
                      // CustomOutlineTextFormField(
                      //   innerPadding: 10.0,
                      //   hintText: "CNIC",
                      //   controller: userProfileProvider.cnicController,
                      //   readOnly: true,
                      //   keyboardType: TextInputType.number,
                      //   selectedBorderSideColor: ColorConstants.appDarkPrimaryColor,
                      //   borderSideColor: ColorConstants.lightGray,
                      // ),
                      SizedBox(
                        height: 8.0,
                      ),
                      CustomOutlineTextFormField(
                        innerPadding: 10.0,
                        hintText: "Phone Number",
                        controller: userProfileProvider.phoneNumberController,
                        readOnly: true,
                        keyboardType: TextInputType.number,
                        selectedBorderSideColor: ColorConstants.appDarkPrimaryColor,
                        borderSideColor: ColorConstants.lightGray,
                      ),
                      SizedBox(
                        height: 8.0,
                      ),
                      CustomOutlineTextFormField(
                        innerPadding: 10.0,
                        hintText: "Email",
                        controller: userProfileProvider.emailController,
                        readOnly: true,
                        keyboardType: TextInputType.emailAddress,
                        selectedBorderSideColor: ColorConstants.appDarkPrimaryColor,
                        borderSideColor: ColorConstants.lightGray,
                      ),
                      SizedBox(
                        height: 8.0,
                      ),
                      IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(left: 4.0),
                                child: CustomOutlineTextFormField(
                                  innerPadding: 10.0,
                                  hintText: "age",
                                  controller: TextEditingController(text: "${profileData?.age ?? 0}"),
                                  readOnly: true,
                                  keyboardType: TextInputType.number,
                                  selectedBorderSideColor: ColorConstants.appDarkPrimaryColor,
                                  borderSideColor: ColorConstants.lightGray,
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 8.0,
                            ),
                            Expanded(
                              child: Padding(
                                  padding: const EdgeInsets.only(right: 4.0),
                                  child: Container(
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.all(Radius.circular(8)),
                                        border: Border.all(color: ColorConstants.lightGray)),
                                    child: Align(
                                      alignment: Alignment.centerLeft,
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: StaticLocalizedText(
                                          profileData?.dob ?? "Date of Birth",
                                          style: TextStyle(color: ColorConstants.lightGray),
                                        ),
                                      ),
                                    ),
                                  )),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 8.0,
                      ),
                      CustomOutlineTextFormField(
                        innerPadding: 10.0,
                        hintText: "Specialization ",
                        readOnly: true,
                        controller: TextEditingController(text: userProfileProvider.qualificationName),
                        keyboardType: TextInputType.name,
                        selectedBorderSideColor: ColorConstants.appDarkPrimaryColor,
                        borderSideColor: ColorConstants.lightGray,
                      ),
                      SizedBox(
                        height: 8.0,
                      ),
                      CustomOutlineTextFormField(
                        innerPadding: 10.0,
                        hintText: "Qualification",
                        readOnly: true,
                        controller: TextEditingController(text: userProfileProvider.qualificationName),
                        keyboardType: TextInputType.name,
                        selectedBorderSideColor: ColorConstants.appDarkPrimaryColor,
                        borderSideColor: ColorConstants.lightGray,
                      ),
                      SizedBox(
                        height: 8.0,
                      ),
                      Row(
                        children: [
                          CustomFilledButton(
                            width: 96.0,
                            title: "Edit",
                            btnColor: ColorConstants.appPrimaryColor,
                            fontWeight: FontWeight.w700,
                            onPressed: () {
                              Navigator.of(context).pushNamed(RouteConstant.doctorUpdateProfileUI,
                                  arguments: "Update Profile");
                            },
                          ),
                          SizedBox(
                            width: 8.0,
                          ),
                          CustomFilledButton(
                            width: 96.0,
                            title: "Save",
                            btnColor: ColorConstants.appPrimaryColor,
                            fontWeight: FontWeight.w700,
                            onPressed: () {
                              Navigator.of(context)
                                  .pushNamedAndRemoveUntil(RouteConstant.chwHomeUI, (route) => false);
                            },
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 15.sp,
                      ),
                    ],
                  ),
                ),
              ));
        })
      ],
    );
  }
}
