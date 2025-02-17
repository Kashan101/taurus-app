import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sep3/Components/Text/StaticLocalizeText.dart';
import 'package:sep3/Screen/DoctorHome/RequestDoctorScreen/requestDoctorView.dart';
import 'package:sep3/Screen/PatientHome/Dashboard/availableDoctorsListView.dart';
import 'package:sep3/Service/DoctorService/DoctorService.dart';
import 'package:sep3/Utils/Constants/AssetsConstants.dart';
import 'package:sep3/Utils/Constants/ColorConstants.dart';
import 'package:websafe_svg/websafe_svg.dart';

class TelehealthDashboardWidget extends StatefulWidget {
  const TelehealthDashboardWidget({super.key});

  @override
  State<TelehealthDashboardWidget> createState() => _TeleHealthDashboardWidgetState();
}

class _TeleHealthDashboardWidgetState extends State<TelehealthDashboardWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        StaticLocalizedText(
          'Telehealth ٹیلی ہیلتھ',
          fontSize: 16.sp,
          fontWeight: FontWeight.w500,
        ),
        SizedBox(
          height: 10.sp,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildCard('Available Doctors', AssetConstants.medicalTeamIcon, onTap: () async {
              //
              Navigator.of(context).push(
                CupertinoPageRoute(builder: (context) {
                  return const AvailableDoctorListScreen();
                }),
              );
            }),
            _buildCard('Request', AssetConstants.requestIcon, onTap: () async {
              Navigator.of(context).push(
                CupertinoPageRoute(builder: (context) {
                  return const RequestDoctorView();
                }),
              );
            }),
          ],
        )
      ],
    );
  }

  Widget _buildCard(String title, String asset, {Function()? onTap}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 161.w,
        height: 105.sp,
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(9.r), boxShadow: [
          BoxShadow(color: ColorConstants.blackColor.withOpacity(0.25), offset: Offset(0, 4), blurRadius: 4),
        ]),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 31.r,
              backgroundColor: Color(0xfff2f2f2),
              child: Image.asset(asset),
            ),
            SizedBox(
              height: 8.sp,
            ),
            StaticLocalizedText(
              title,
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
              fontColor: ColorConstants.appPrimaryColor,
            )
          ],
        ),
      ),
    );
  }
}
