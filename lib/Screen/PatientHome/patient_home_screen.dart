import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/SideMenu/patient_side_menu.dart';
import 'package:taurus/Provider/BottomNavigationProvider/BottomNavigationProvider.dart';

import '../../Components/SideMenu/patient_tab_navigation.dart';
import '../../Utils/Constants/ColorConstants.dart';
import 'package:taurus/Utils/globalvariables.dart' as globals;

class PatientHomeScreen extends StatefulWidget {
  const PatientHomeScreen({super.key});

  @override
  State<PatientHomeScreen> createState() => _PatientHomeScreenState();
}

class _PatientHomeScreenState extends State<PatientHomeScreen> {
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
          key: globals.globalKey,
          drawer: const PatientSideMenu(),
          body: IndexedStack(
            index: bottomNavigationProvider.selectedIndex,
            children: [
              for (final tabItem in PatientTabNavigation.items) tabItem.page,
            ],
          ),
          bottomNavigationBar: SafeArea(
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(30.0),
                topRight: Radius.circular(30.0),
              ),
              child: BottomNavigationBar(
                items: const [
                  BottomNavigationBarItem(icon: Icon(CupertinoIcons.home), label: "Home"),
                  BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: "Appointments"),
                  // BottomNavigationBarItem(icon: Icon(Icons.smart_toy), label: "AI"),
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
      );
    });
  }
}
