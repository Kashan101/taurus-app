import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/AppNetworkImage/AppNetworkImage.dart';
import 'package:taurus/Components/ShowToast/ShowToast.dart';
import 'package:taurus/Provider/UserProfileProvider/UserProfileProvider.dart';
import 'package:taurus/Screen/PatientHome/PatientsScreens/PatientProfileEditView.dart';
import 'package:taurus/Service/SharePreferencesService/SharePreferenceService.dart';
import 'package:taurus/Utils/Constants/KeysConstants.dart';
import 'package:share_plus/share_plus.dart';
import '../../Provider/AuthProvider/AuthProvider.dart';
import '../../Screen/Authentication/ResetPassword/ChangePasswordScreen.dart';
import '../../Screen/DoctorHome/RequestDoctorScreen/RequestLogsView.dart';
import '../../Utils/Constants/AssetsConstants.dart';
import '../../Utils/Constants/ColorConstants.dart';
import '../../Utils/Constants/RouteConstants.dart';
import '../Buttons/CustomFillButton.dart';
import '../Text/StaticLocalizeText.dart';

class PatientSideMenu extends StatefulWidget {
  const PatientSideMenu({super.key});

  @override
  State<PatientSideMenu> createState() => _PatientSideMenuState();
}

class _PatientSideMenuState extends State<PatientSideMenu> {
  @override
  Widget build(BuildContext context) {
    return Consumer<UserProfileProvider>(builder: (context, userProfileProvider, child) {
      var userProfile = userProfileProvider.getUserProfile();
      return SizedBox(
        width: 300.w,
        child: ScaffoldMessenger(
          child: Builder(builder: (context) {
            return Scaffold(
              backgroundColor: Colors.transparent,
              body: Drawer(
                child: ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    Container(
                      padding: EdgeInsets.only(left: 25.w, right: 13.w, bottom: 10.sp),
                      margin: EdgeInsets.zero,
                      decoration: BoxDecoration(
                          color: ColorConstants.appPrimaryColor,
                          image: DecorationImage(
                              fit: BoxFit.cover,
                              opacity: 0.24,
                              image: Image.asset(
                                AssetConstants.drawerHeaderBackground,
                                // color: ColorConstants.appPrimaryColor,
                              ).image)),
                      child: SafeArea(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Align(
                              alignment: Alignment.centerRight,
                              child: CustomFilledButton(
                                width: 55.w,
                                height: 22.sp,
                                btnColor: ColorConstants.whiteColor,
                                title: 'Edit',
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w300,
                                textColor: ColorConstants.appPrimaryColor,
                                borderRadius: BorderRadius.circular(50.r),
                                onPressed: () {
                                  // Navigator.of(context)
                                  //     .pushNamedAndRemoveUntil(RouteConstant.userUpdateProfileUI, (route) => true);
                                  Navigator.of(context).push(
                                    CupertinoPageRoute(builder: (context) {
                                      return const PatientProfileEditView();
                                    }),
                                  );
                                },
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                const snackBar = SnackBar(
                                  behavior: SnackBarBehavior.floating,
                                  content: Text('Yay! A SnackBar!'),
                                );
                                ScaffoldMessenger.of(context).showSnackBar(snackBar);
                              },
                              child: CircleAvatar(
                                radius: 46.r,
                                backgroundImage: Image.network(userProfile!.file!.path!).image,
                                backgroundColor: ColorConstants.whiteColor,
                              ),
                            ),
                            SizedBox(
                              height: 15.sp,
                            ),
                            StaticLocalizedText(
                              userProfile.fullName ?? '',
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                              fontColor: ColorConstants.whiteColor,
                            ),
                            SizedBox(
                              height: 4.sp,
                            ),
                            StaticLocalizedText(
                              userProfile.as ?? '',
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w300,
                              fontColor: ColorConstants.whiteColor,
                            ),
                          ],
                        ),
                      ),
                    ),
                    ListTile(
                      leading: Icon(
                        Icons.add_home_outlined,
                        size: 12.sp,
                      ),
                      title: StaticLocalizedText(
                        'Add Family Member',
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                      ),
                      onTap: () {
                        Navigator.of(context)
                            .pushNamed(RouteConstant.addFamilyUI, arguments: {"comeFromDrawer": true});
                      },
                    ),
                    // ListTile(
                    //   leading: Icon(
                    //     Icons.assignment_outlined,
                    //     size: 12.sp,
                    //   ),
                    //   title: StaticLocalizedText(
                    //     'Request Log',
                    //     fontSize: 12.sp,
                    //     fontWeight: FontWeight.w400,
                    //   ),
                    //   onTap: () {
                    //     Navigator.of(context).push(
                    //       CupertinoPageRoute(builder: (context) {
                    //         return const RequestLogsView();
                    //       }),
                    //     );
                    //   },
                    // ),
                    // ListTile(
                    //   leading: Icon(
                    //     Icons.local_hospital_outlined,
                    //     size: 12.sp,
                    //   ),
                    //   title: StaticLocalizedText(
                    //     'Nearby facility',
                    //     fontSize: 12.sp,
                    //     fontWeight: FontWeight.w400,
                    //   ),
                    //   onTap: () {
                    //     Navigator.of(context)
                    //         .pushNamedAndRemoveUntil(RouteConstant.nearByFacilityCenterUI, (route) => true);
                    //   },
                    // ),
                    ListTile(
                      leading: Icon(
                        Icons.vpn_key_outlined,
                        size: 12.sp,
                      ),
                      title: StaticLocalizedText(
                        'Change Password',
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                      ),
                      onTap: () {
                        Navigator.of(context).push(
                          CupertinoPageRoute(builder: (context) {
                            return const ChangePasswordScreen();
                          }),
                        );
                      },
                    ),
                    // ListTile(
                    //   leading: Icon(
                    //     Icons.support_agent,
                    //     size: 12.sp,
                    //   ),
                    //   title: StaticLocalizedText(
                    //     'Support',
                    //     fontSize: 12.sp,
                    //     fontWeight: FontWeight.w400,
                    //   ),
                    //   onTap: () {
                    //     Navigator.of(context)
                    //         .pushNamedAndRemoveUntil(RouteConstant.supportUI, (route) => true);
                    //   },
                    // ),
                    // ListTile(
                    //   leading: Icon(Icons.assistant),
                    //   title: Text('Virtual Health Assistant'),
                    //   onTap: () =>
                    //   {Navigator.of(context).pushNamedAndRemoveUntil(RouteConstant.vhaUI, (route) => true, arguments: "chw")},
                    // ),
                    // ListTile(
                    //   leading: Icon(Icons.insert_invitation),
                    //   title: Text('Invite Friend'),
                    //   onTap: () => {
                    //     Share.shareUri(Uri.parse("https://www.google.com/"))
                    //     // Navigator.of(context).pushNamedAndRemoveUntil(
                    //     //     RouteConstant.supportUI, (route) => true)
                    //   },
                    // ),
                    // ListTile(
                    //   leading: Icon(Icons.feedback),
                    //   title: Text('Feedback and suggestion'),
                    //   onTap: () => {
                    //     Navigator.of(context)
                    //         .pushNamedAndRemoveUntil(RouteConstant.doctorFeedbackUI, (route) => true, arguments: "chw")
                    //   },
                    // ),
                    // ListTile(
                    //   leading: Icon(Icons.track_changes),
                    //   title: Text('Terms and Conditions'),
                    //   onTap: () => {Navigator.of(context).pushNamedAndRemoveUntil(RouteConstant.doctorTNCUI, (route) => true)},
                    // ),
                    // ListTile(
                    //   leading: Icon(Icons.support),
                    //   title: Text('Support'),
                    //   onTap: () =>
                    //   {Navigator.of(context).pushNamedAndRemoveUntil(RouteConstant.doctorSupportUI, (route) => true)},
                    // ),
                    // ListTile(
                    //   leading: Icon(Icons.contact_page),
                    //   title: Text('Contact Us'),
                    //   onTap: () =>
                    //   {Navigator.of(context).pushNamedAndRemoveUntil(RouteConstant.doctorContactUsUI, (route) => true)},
                    // ),
                    //
                    // ListTile(
                    //   leading: Icon(Icons.privacy_tip),
                    //   title: Text('Privacy Policy'),
                    //   onTap: () => {Navigator.of(context).pushNamedAndRemoveUntil(RouteConstant.doctorPPUI, (route) => true)},
                    // ),
                    // ListTile(
                    //   leading: Icon(Icons.question_answer),
                    //   title: Text('FAQ’S'),
                    //   onTap: () {
                    //     Navigator.of(context).pushNamed(RouteConstant.faqUI);
                    //   },
                    // ),
                    // ListTile(
                    //   leading: Icon(Icons.question_answer),
                    //   title: Text('Submitted Survey'),
                    //   onTap: () => {
                    //     Navigator.of(context)
                    //         .pushNamedAndRemoveUntil(RouteConstant.doctorFaqsUI, (route) => true, arguments: "chw")
                    //   },
                    // ),
                    // ListTile(
                    //   leading: Icon(Icons.task),
                    //   title: Text('Task Management'),
                    //   onTap: () => {
                    //     Navigator.of(context)
                    //         .pushNamedAndRemoveUntil(RouteConstant.taskManagementUI, (route) => true, arguments: "")
                    //   },
                    // ),
                    ListTile(
                      leading: Icon(
                        Icons.logout,
                        size: 12.sp,
                      ),
                      title: StaticLocalizedText(
                        'Logout',
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        fontColor: Colors.red,
                      ),
                      iconColor: Colors.red,
                      textColor: Colors.red,
                      onTap: () {
                        showDialog(
                            barrierDismissible: true,
                            context: context,
                            builder: (BuildContext context) {
                              return _buildDialog();
                            });
                      },
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      );
    });
  }

  Widget _buildDialog() {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7.r)), //this right here
      child: Container(
        width: 294.w,
        height: 124.sp,
        decoration: BoxDecoration(color: ColorConstants.whiteColor, borderRadius: BorderRadius.circular(7.r)),
        // clipBehavior: Clip.antiAlias,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Padding(
                padding: EdgeInsets.only(bottom: 25.sp),
                child: Center(
                  child: StaticLocalizedText(
                    textAlign: TextAlign.center,
                    "Are you sure you want to logout?",
                    fontWeight: FontWeight.w400,
                    fontSize: 15.sp,
                  ),
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: CustomFilledButton(
                      height: 54.sp,
                      width: 100.w,
                      title: "No",
                      textColor: ColorConstants.appPrimaryColor,
                      btnColor: ColorConstants.whiteColor,
                      fontWeight: FontWeight.w400,
                      fontSize: 15.sp,
                      borderColor: ColorConstants.appPrimaryColor,
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                    ),
                  ),
                  SizedBox(
                    width: 8.w,
                  ),
                  Expanded(
                    child: CustomFilledButton(
                      height: 54.sp,
                      width: 100.w,
                      title: "Yes",
                      btnColor: ColorConstants.appPrimaryColor,
                      fontWeight: FontWeight.w400,
                      fontSize: 15.sp,
                      onPressed: () async {
                        context.read<AuthProvider>().logout(context);
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
