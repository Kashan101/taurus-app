import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taurus/Components/Buttons/CustomFillButton.dart';
import 'package:taurus/Components/Text/StaticLocalizeText.dart';
import 'package:taurus/Utils/Constants/ColorConstants.dart';

import '../../Utils/Constants/AssetsConstants.dart';
import '../../Utils/Constants/RouteConstants.dart';

class Welcome extends StatefulWidget {
  const Welcome({super.key});

  @override
  State<Welcome> createState() => _WelcomeState();
}

class _WelcomeState extends State<Welcome> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    // Future.delayed(Duration(seconds: 3), () {
    //   Navigator.of(context)
    //       .pushNamedAndRemoveUntil(RouteConstant.loginUI, (route) => false);
    // });
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;

    return Scaffold(
        backgroundColor: Colors.white,
        body: Container(
            height: double.infinity,
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 20.sp),
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AssetConstants().bgImage),
                fit: BoxFit.cover,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                    width: 300.w,
                    height: 150.sp,
                    child: Image.asset(
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.contain,
                        alignment: Alignment.center,
                        AssetConstants.appLogo)),
                StaticLocalizedText(
                  "Log In",
                  fontWeight: FontWeight.w500,
                  fontSize: 24.sp,
                  fontColor: ColorConstants.blackColor,
                ),
                SizedBox(
                  height: 30.sp,
                ),
                CustomFilledButton(
                  height: 54.sp,
                  borderRadius: BorderRadius.circular(12.r),
                  fontWeight: FontWeight.w500,
                  fontSize: 18.sp,
                  title: "As a Doctor",
                  btnColor: ColorConstants.transparent,
                  borderColor: ColorConstants.appPrimaryColor,
                  textColor: ColorConstants.appPrimaryColor,
                  onPressed: () {
                    Navigator.pushNamed(context, RouteConstant.userLoginUI, arguments: {"user": "doctor"});
                  },
                ),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 25.sp),
                  child: CustomFilledButton(
                    height: 54.sp,
                    borderRadius: BorderRadius.circular(12.r),
                    fontWeight: FontWeight.w500,
                    fontSize: 18.sp,
                    title: "As a Patient",
                    btnColor: ColorConstants.transparent,
                    borderColor: ColorConstants.appPrimaryColor,
                    textColor: ColorConstants.appPrimaryColor,
                    onPressed: () {
                      Navigator.pushNamed(context, RouteConstant.userLoginUI, arguments: {"user": "patient"});
                    },
                  ),
                ),
                // CustomFilledButton(
                //   height: 54.sp,
                //   borderRadius: BorderRadius.circular(12.r),
                //   fontWeight: FontWeight.w500,
                //   fontSize: 18.sp,
                //   title: "As a CHW",
                //   btnColor: ColorConstants.transparent,
                //   borderColor: ColorConstants.appPrimaryColor,
                //   textColor: ColorConstants.appPrimaryColor,
                //   onPressed: () {
                //     Navigator.pushNamed(context, RouteConstant.userLoginUI, arguments: {"user": "chw"});
                //   },
                // ),
              ],
            )));
  }
}
