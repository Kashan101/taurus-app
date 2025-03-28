import 'package:flutter/material.dart';
import 'package:taurus/Screen/DoctorHome/Dashboard/DoctorDashboardView.dart';
import 'package:taurus/Screen/PatientHome/PatientsScreens/PatientsListView.dart';
import 'package:taurus/Screen/UserProfile/UserProfile.dart';

import '../../Screen/DoctorHome/DutyRoasterScreen/AddDutyRoasterView.dart';

class DoctorTabNavigation {
  final Widget page;
  final Widget title;
  final Icon icon;

  DoctorTabNavigation({required this.page, required this.title, required this.icon});

  static List<DoctorTabNavigation> get items => [
        DoctorTabNavigation(
          page: DoctorDashboardView(
            title: "doctor",
          ),
          icon: const Icon(Icons.home),
          title: const Text("Home"),
        ),
        DoctorTabNavigation(
          page: const PatientsListView(),
          // page: DoctorMyPatientScreen(
          //   title: "doctor",
          // ),
          icon: const Icon(Icons.personal_injury_outlined),
          title: const Text("Patients"),
        ),
        DoctorTabNavigation(
          page: const AddDutyRoaster(
            title: "doctor",
          ),
          // page: DashboardDoctorScreen(
          //   title: "Assignments",
          // ),
          icon: const Icon(Icons.date_range),
          title: const Text("Calendar"),
        ),
        DoctorTabNavigation(
          page: const UserProfile(),
          // page: DoctorProfileScreen(
          //   title: "doctor",
          // ),
          icon: const Icon(Icons.person),
          title: const Text("Profile"),
        ),
      ];
}
