import 'package:flutter/material.dart';
import 'package:sep3/Components/Text/StaticLocalizeText.dart';
import 'package:sep3/Screen/CHWHome/DashboardCHWScreen.dart';
import 'package:sep3/Screen/HealthLiteracyScreen/ChatAI/ChatAIView.dart';
import 'package:sep3/Screen/PatientHome/Appointments/AppointmentsViewUI.dart';
import 'package:sep3/Screen/PatientHome/PatientsScreens/PatientsListView.dart';
import 'package:sep3/Screen/UserProfile/UserProfile.dart';

class CHWTabNavigation {
  final Widget page;
  final Widget title;
  final Icon icon;

  CHWTabNavigation({required this.page, required this.title, required this.icon});

  static List<CHWTabNavigation> get items => [
        CHWTabNavigation(
          page: const DashboardCHWScreen(
            title: "chw",
          ),
          icon: const Icon(Icons.home),
          title: const Text("Home"),
        ),
        CHWTabNavigation(
          page: const PatientsListView(
              // title: "chw",
              ),
          icon: const Icon(Icons.personal_injury_outlined),
          title: const Text("Patients"),
        ),
        CHWTabNavigation(
          page: PatientAppointmentsScreen(
            data: const {
              "title": "chw",
              "doctorId": 0,
            },
          ),
          icon: const Icon(Icons.menu_book),
          title: const Text("Appointments"),
        ),
        CHWTabNavigation(
          page: ChatAIView(),
          // page: DashboardDoctorScreen(
          //   title: "Assignments",
          // ),
          icon: const Icon(Icons.personal_injury_rounded),
          title: const Text("Doctors"),
        ),
        CHWTabNavigation(
          page: const UserProfile(),
          icon: const Icon(Icons.person),
          title: const Text("Profile"),
        ),
      ];
}
