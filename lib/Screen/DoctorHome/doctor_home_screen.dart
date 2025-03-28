import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/SideMenu/doctor_tab_navigation.dart';
import 'package:taurus/Provider/BottomNavigationProvider/BottomNavigationProvider.dart';

import '../../Utils/Constants/ColorConstants.dart';

class DoctorHomeScreen extends StatefulWidget {
  @override
  State<DoctorHomeScreen> createState() => _DoctorHomeScreenState();
}

class _DoctorHomeScreenState extends State<DoctorHomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Consumer<BottomNavigationProvider>(builder: (context, bottomNavigationProvider, _) {
      return PopScope(
        canPop: bottomNavigationProvider.shouldCloseApp,
        onPopInvoked: (val) {
          if (bottomNavigationProvider.selectedIndex != 0) {
            bottomNavigationProvider.setSelectedIndex(0);
          }
        },
        child: Scaffold(
          bottomNavigationBar: SafeArea(
            child: Container(
              decoration: BoxDecoration(
                borderRadius:
                    const BorderRadius.only(topRight: Radius.circular(30), topLeft: Radius.circular(30)),
                boxShadow: [
                  BoxShadow(color: ColorConstants.lightGray, spreadRadius: 0, blurRadius: 5),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30.0),
                  topRight: Radius.circular(30.0),
                ),
                child: BottomNavigationBar(
                  items: const [
                    BottomNavigationBarItem(icon: Icon(CupertinoIcons.home), label: "Home"),
                    BottomNavigationBarItem(icon: Icon(Icons.personal_injury_outlined), label: "Patients"),
                    BottomNavigationBarItem(icon: Icon(Icons.date_range), label: "Calendar"),
                    BottomNavigationBarItem(icon: Icon(CupertinoIcons.profile_circled), label: "Profile"),
                  ],
                  unselectedItemColor: ColorConstants.lightGray,
                  currentIndex: bottomNavigationProvider.selectedIndex,
                  selectedItemColor: ColorConstants.appPrimaryColor,
                  onTap: (index) => bottomNavigationProvider.setSelectedIndex(index),
                ),
              ),
            ),
          ),
          body: IndexedStack(
            index: bottomNavigationProvider.selectedIndex,
            children: [
              for (final tabItem in DoctorTabNavigation.items) tabItem.page,
            ],
          ),
        ),
      );
    });
  }
}
