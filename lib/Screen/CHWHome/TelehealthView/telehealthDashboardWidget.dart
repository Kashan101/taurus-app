import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/ShowToast/ShowToast.dart';
import 'package:taurus/Components/Text/StaticLocalizeText.dart';
import 'package:taurus/Provider/BottomNavigationProvider/BottomNavigationProvider.dart';
import 'package:taurus/Screen/DoctorHome/RequestDoctorScreen/requestDoctorView.dart';
import 'package:taurus/Screen/PatientHome/Dashboard/UserMessages/userMessagesListView.dart';
import 'package:taurus/Screen/PatientHome/Dashboard/availableDoctorsListView.dart';
import 'package:taurus/Utils/Constants/AssetsConstants.dart';
import 'package:taurus/Utils/Constants/ColorConstants.dart';

class TelehealthDashboardWidget extends StatefulWidget {
  const TelehealthDashboardWidget({super.key});

  @override
  State<TelehealthDashboardWidget> createState() => _TeleHealthDashboardWidgetState();
}

class _TeleHealthDashboardWidgetState extends State<TelehealthDashboardWidget> {
  @override
  Widget build(BuildContext context) {
    return Consumer<BottomNavigationProvider>(builder: (context, bottomNavigationProvider, _) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          StaticLocalizedText(
            'Telehealth',
            fontSize: 16.sp,
            fontWeight: FontWeight.w500,
          ),
          SizedBox(
            height: 10.sp,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: _buildCard('Upcoming Appointments', AssetConstants.upcomingIcon, onTap: () async {
                  bottomNavigationProvider.setSelectedIndex(1);
                }, backgroundColor: ColorConstants.transparent, radius: 24.sp),
              ),
              SizedBox(
                width: 16.sp,
              ),
              Expanded(
                child: _buildCard('Message', AssetConstants.chatBubbleIcon, onTap: () async {
                  Navigator.of(context).push(
                    CupertinoPageRoute(builder: (context) {
                      return const UserMessagesListView();
                    }),
                  );
                }, backgroundColor: ColorConstants.transparent, radius: 24.sp),
              ),
            ],
          ),
          SizedBox(
            height: 10.sp,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: _buildCard('Available Doctors', AssetConstants.medicalTeamIcon, onTap: () async {
                  //
                  Navigator.of(context).push(
                    CupertinoPageRoute(builder: (context) {
                      return const AvailableDoctorListScreen();
                    }),
                  );
                }),
              ),
              SizedBox(
                width: 16.sp,
              ),
              Expanded(
                child: _buildCard('Request', AssetConstants.requestIcon, onTap: () async {
                  Navigator.of(context).push(
                    CupertinoPageRoute(builder: (context) {
                      return const RequestDoctorView();
                    }),
                  );
                }),
              ),
            ],
          ),
          SizedBox(
            height: 10.sp,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: _buildCard('Medications', AssetConstants.capsules, onTap: () async {
                  //
                  ShowToast().showFlushBar(context, message: 'Coming Soon');
                }, radius: 24.sp, backgroundColor: ColorConstants.transparent),
              ),
              SizedBox(
                width: 16.sp,
              ),
              Expanded(
                child: _buildCard('Billing Summary', AssetConstants.billIcon, onTap: () async {
                  ShowToast().showFlushBar(
                    context,
                    message: 'Coming Soon',
                  );
                }, radius: 24.sp, backgroundColor: ColorConstants.transparent),
              ),
            ],
          ),
        ],
      );
    });
  }

  Widget _buildCard(String title, String asset, {Function()? onTap, Color? backgroundColor, double? radius}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 105.sp,
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(9.r), boxShadow: [
          BoxShadow(color: ColorConstants.blackColor.withOpacity(0.25), offset: Offset(0, 4), blurRadius: 4),
        ]),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: radius ?? 28.sp,
              backgroundColor: backgroundColor ?? Color(0xfff2f2f2),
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
