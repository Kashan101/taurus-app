import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Provider/BottomNavigationProvider/BottomNavigationProvider.dart';

import '../../Components/SideMenu/chw_tab_navigation.dart';
import '../../Utils/Constants/ColorConstants.dart';

class CHWHomeScreen extends StatefulWidget {
  const CHWHomeScreen({super.key});

  @override
  State<CHWHomeScreen> createState() => _CHWHomeScreenState();
}

class _CHWHomeScreenState extends State<CHWHomeScreen> {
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
          extendBody: false,
          body: IndexedStack(
            index: bottomNavigationProvider.selectedIndex,
            children: [
              for (final tabItem in CHWTabNavigation.items) tabItem.page,
            ],
          ),
          bottomNavigationBar: SafeArea(
            child: Container(
              height: 74.sp,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(borderRadius: BorderRadius.vertical(top: Radius.circular(20.r))),
              child: ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30.0),
                  topRight: Radius.circular(30.0),
                ),
                child: BottomNavigationBar(
                  items: const [
                    BottomNavigationBarItem(icon: Icon(CupertinoIcons.home), label: "Home"),
                    BottomNavigationBarItem(icon: Icon(Icons.personal_injury_outlined), label: "Patients"),
                    BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: "Appointments"),
                    BottomNavigationBarItem(icon: Icon(Icons.smart_toy), label: "AI"),
                    BottomNavigationBarItem(icon: Icon(CupertinoIcons.profile_circled), label: "Profile"),
                  ],
                  unselectedItemColor: ColorConstants.lightGray,
                  currentIndex: bottomNavigationProvider.selectedIndex,
                  selectedItemColor: ColorConstants.appPrimaryColor,
                  onTap: (index) {
                    bottomNavigationProvider.setSelectedIndex(index);
                  },
                ),
              ),
            ),
          ),
        ),
      );
    });
  }
}
