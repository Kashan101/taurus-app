// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:taurus/Components/Buttons/CustomFillButton.dart';
// import 'package:taurus/Components/Text/StaticLocalizeText.dart';
// import 'package:taurus/Utils/Constants/AssetsConstants.dart';
// import 'package:taurus/Utils/Constants/ColorConstants.dart';
// import 'package:taurus/Utils/Constants/RouteConstants.dart';
//
// class GetStarted extends StatefulWidget {
//   const GetStarted({super.key});
//
//   @override
//   State<GetStarted> createState() => _GetStartedState();
// }
//
// class _GetStartedState extends State<GetStarted> {
//   @override
//   Widget build(BuildContext context) {
//     var size = MediaQuery.of(context).size;
//
//     return Scaffold(
//         body: Container(
//             height: double.infinity,
//             width: double.infinity,
//             decoration: BoxDecoration(
//               image: DecorationImage(
//                 image: AssetImage(AssetConstants().getStartedImage),
//                 fit: BoxFit.cover,
//               ),
//             ),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.end,
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     StaticLocalizedText(
//                       "Find Trusted Doctors",
//                       fontColor: ColorConstants.blackColor,
//                       textAlign: TextAlign.start,
//                       fontWeight: FontWeight.w500,
//                       fontSize: 24.0,
//                     ),
//                     Padding(
//                       padding: const EdgeInsets.all(16.0),
//                       child: StaticLocalizedText(
//                         textAlign: TextAlign.center,
//                         "Contrary to popular belief, Lorem Ipsum is not simply random text. It has roots in a piece of it over 2000 years old.",
//                         fontColor: ColorConstants.lightGray,
//                         textHeight: 1.3,
//                         fontSize: 14.sp,
//                       ),
//                     ),
//                     Padding(
//                       padding: EdgeInsets.symmetric(vertical: 30.sp, horizontal: 15.sp),
//                       child: CustomFilledButton(
//                         title: "Get Started",
//                         btnColor: ColorConstants.appPrimaryColor,
//                         fontWeight: FontWeight.w700,
//                         onPressed: () {
//                           Navigator.of(context)
//                               .pushNamedAndRemoveUntil(RouteConstant.patientHomeScreenUI, (route) => false);
//                         },
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             )));
//   }
// }
