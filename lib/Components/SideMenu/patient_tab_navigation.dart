import 'package:flutter/material.dart';
import 'package:taurus/Screen/PatientHome/Dashboard/patient_dashboard_screen.dart';
import 'package:taurus/Screen/PatientHome/PatientsScreens/PatientDetailView.dart';
import 'package:taurus/Utils/globalvariables.dart';
import '../../Screen/HealthLiteracyScreen/ChatAI/ChatAIView.dart';
import '../../Screen/PatientHome/Appointments/AppointmentsViewUI.dart';

class PatientTabNavigation {
  final Widget page;
  final Widget title;
  final Icon icon;

  PatientTabNavigation({required this.page, required this.title, required this.icon});

  static List<PatientTabNavigation> get items => [
        PatientTabNavigation(
          page: const DashboardPatientScreen(
            title: "patient",
          ),
          icon: const Icon(Icons.home),
          title: const Text("Home"),
        ),
        PatientTabNavigation(
          page: PatientAppointmentsScreen(
            data: const {
              "title": "patient",
              "doctorId": 0,
            },
          ),
          icon: const Icon(Icons.menu_book),
          title: const Text("Appointments"),
        ),
        // PatientTabNavigation(
        //   page: const ChatAIView(),
        //   // page: DashboardDoctorScreen(
        //   //   title: "Assignments",
        //   // ),
        //   icon: const Icon(Icons.smart_toy),
        //   title: const Text("AI"),
        // ),
        PatientTabNavigation(
          page: PatientDetailView(
            patientId: userProfileId,
          ),
          icon: const Icon(Icons.person),
          title: const Text("Profile"),
        ),
      ];
}
