import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/Buttons/CustomFillButton.dart';
import 'package:taurus/Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import 'package:taurus/Components/Text/StaticLocalizeText.dart';
import 'package:taurus/Components/TextStyle/TextStyle.dart';
import 'package:taurus/Service/SharePreferencesService/SharePreferenceService.dart';
import 'package:taurus/Utils/Constants/AssetsConstants.dart';
import 'package:taurus/Utils/Constants/ColorConstants.dart';
import 'package:taurus/Utils/Constants/KeysConstants.dart';
import 'package:taurus/Utils/Constants/RouteConstants.dart';

import '../../Provider/AuthProvider/AuthProvider.dart';
import '../../Service/ConnectivityServices/connectivityServices.dart';
import '../../Utils/HelperFunction/HelperFunction.dart';

class ErrorScreen extends StatefulWidget {
  final Function()? retry;
  final String? errorMessage;
  final bool showAgainLoginButton;

  ErrorScreen({super.key, this.retry, this.errorMessage, this.showAgainLoginButton = false});

  @override
  State<ErrorScreen> createState() => _ErrorScreenState();
}

class _ErrorScreenState extends State<ErrorScreen> {
  ConnectionStatusListener? connectionListener;

  @override
  void initState() {
    // TODO: implement initState
    connectionListener = ConnectionStatusListener.getInstance();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return CustomBackgroundLayer(
      child: Scaffold(
        backgroundColor: Colors.black.withOpacity(0.5),
        body: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 30.sp, horizontal: 20.sp),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SizedBox(
                  height: 50.sp,
                ),
                Image.asset(
                  AssetConstants.warningIllustration,
                  // height: 300.sp,
                  // width: 300.sp,
                  // color: ColorConstants.whiteColor,
                ),
                StaticLocalizedText(
                  textAlign: TextAlign.center,
                  connectionListener!.hasShownNoInternet
                      ? 'Try fixing your internet connection and try again'
                      : widget.errorMessage ?? "Error",
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w500,
                  fontColor: Colors.white,
                ),
                Spacer(),
                Column(
                  children: [
                    CustomFilledButton(
                      disableButton: false,
                      title: 'Retry',
                      textColor: ColorConstants.whiteColor,
                      btnColor: ColorConstants.appPrimaryColor,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w500,
                      borderRadius: BorderRadius.circular(12.r),
                      width: size.width * 0.5,
                      onPressed: widget.retry,
                    ),
                    widget.showAgainLoginButton
                        ? Padding(
                            padding: EdgeInsets.only(top: 10.sp),
                            child: CustomFilledButton(
                              disableButton: false,
                              title: 'Logout',
                              textColor: ColorConstants.appPrimaryColor,
                              btnColor: ColorConstants.whiteColor,
                              width: size.width * 0.5,
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w500,
                              borderColor: ColorConstants.appPrimaryColor,
                              borderRadius: BorderRadius.circular(12.r),
                              onPressed: () {
                                context.read<AuthProvider>().logout(context);
                              },
                            ),
                          )
                        : SizedBox(),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
