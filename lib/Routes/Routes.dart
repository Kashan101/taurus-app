import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import 'package:taurus/Screen/Authentication/Login/LoginScreen.dart';
import 'package:taurus/Screen/Authentication/Signup/GeneralSignupScreen.dart';
import 'package:taurus/Screen/CHWHome/GeneralCHWHomePage.dart';
import 'package:taurus/Screen/CHWHome/TaskManagement/satisfection_screen.dart';
import 'package:taurus/Screen/CHWHome/TaskManagement/task_management_screen.dart';
import 'package:taurus/Screen/DoctorHome/Drawer/doctor_contactus_screen.dart';
import 'package:taurus/Screen/DoctorHome/Drawer/doctor_pp_screen.dart';
import 'package:taurus/Screen/SupportScreen/SupportScreenUI.dart';
import 'package:taurus/Screen/DoctorHome/Drawer/doctor_t_n_c_screen.dart';
import 'package:taurus/Screen/DoctorHome/Drawer/faqs_screen.dart';
import 'package:taurus/Screen/DoctorHome/GeneralDoctorPPScreen.dart';
import 'package:taurus/Screen/DoctorHome/GeneralFAQScreen.dart';
import 'package:taurus/Screen/DoctorHome/GeneralDoctorHomePage.dart';
import 'package:taurus/Screen/DoctorHome/Profile/GeneralDoctorProfileUpdate.dart';
import 'package:taurus/Screen/DoctorHome/GeneralDoctorTermsAndConditionsScreen.dart';
import 'package:taurus/Screen/DoctorHome/Profile/doctor_profile_scren.dart';
import 'package:taurus/Screen/PatientHome/Appointments/AppointmentsViewUI.dart';
import 'package:taurus/Screen/PatientHome/Appointments/patient_cancel_appointment_screen.dart';
import 'package:taurus/Screen/PatientHome/Appointments/CancelledAppointmentsTabUI.dart';
import 'package:taurus/Screen/PatientHome/Appointments/CompletedAppointmentsTabUI.dart';
import 'package:taurus/Screen/PatientHome/Appointments/UpcomingAppointmentsTabUI.dart';
import 'package:taurus/Screen/PatientHome/Dashboard/patient_dashboard_screen.dart';
import 'package:taurus/Screen/PatientHome/Appointments/AppointmentBookingScreen.dart';
import 'package:taurus/Screen/FacilityCentersScreen/nearby_facility_center_screen.dart';
import 'package:taurus/Screen/FacilityCentersScreen/GeneralFacilityCenterScreen.dart';
import 'package:taurus/Screen/PatientHome/GeneralPatientHomePage.dart';
import 'package:taurus/Screen/PatientHome/FamilyMemberScreens/AddFamilyMemberViewUI.dart';
import 'package:taurus/Screen/UserProfile/GeneralUserProfileUpdate.dart';
import 'package:taurus/Screen/UserProfile/UserProfile.dart';
import 'package:taurus/Screen/VHA/vha_screen.dart';
import 'package:taurus/Screen/Welcome/welcome_screen.dart';
import '../Screen/DoctorHome/Drawer/doctor_feedback_screen.dart';
import '../Screen/DoctorHome/DutyRoasterScreen/AddDutyRoasterView.dart';
import '../Screen/Notifications/NotificationsView.dart';
import '../Screen/PatientHome/Appointments/patient_appointment_details_screen.dart';
import '../Screen/PatientHome/Prescriptions/patient_prescription_details_screen.dart';
import '../Screen/Splash/splash_screen.dart';
import '../Utils/Constants/RouteConstants.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    const animationDuration = Duration(microseconds: 300);
    final routeArgs = settings.arguments;
    switch (settings.name) {
      case RouteConstant.initialRoute:
        return PageTransition(
            child: SplashScreen(), type: PageTransitionType.fade, duration: animationDuration);
      case RouteConstant.welcomeUI:
        return PageTransition(
            child: Welcome(), type: PageTransitionType.leftToRight, duration: animationDuration);
      case RouteConstant.userSignupUI:
        return PageTransition(
            child: GeneralSignupScreen(), type: PageTransitionType.leftToRight, duration: animationDuration);
      // case RouteConstant.getStartedUI:
      //   return PageTransition(child: GetStarted(), type: PageTransitionType.leftToRight, duration: animationDuration);
      case RouteConstant.userLoginUI:
        return PageTransition(
            child: LoginScreen(
              data: routeArgs,
            ),
            type: PageTransitionType.leftToRight,
            duration: animationDuration);
      case RouteConstant.doctorHomeUI:
        return PageTransition(
            child: GeneralDoctorHomePage(),
            type: PageTransitionType.leftToRight,
            duration: animationDuration);
      case RouteConstant.doctorProfileUI:
        return PageTransition(
            child: DoctorProfileScreen(
              title: routeArgs!,
            ),
            type: PageTransitionType.leftToRight,
            duration: animationDuration);
      case RouteConstant.doctorUpdateProfileUI:
        return PageTransition(
            child: GeneralDoctorProfileUpdate(),
            type: PageTransitionType.leftToRight,
            duration: animationDuration);
      case RouteConstant.doctorCalculatorUI:
        return PageTransition(
            child: AddDutyRoaster(
              title: routeArgs!,
            ),
            type: PageTransitionType.leftToRight,
            duration: animationDuration);
      case RouteConstant.doctorFeedbackUI:
        return PageTransition(
            child: DoctorFeedbackScreen(
              data: routeArgs!,
            ),
            type: PageTransitionType.leftToRight,
            duration: animationDuration);
      case RouteConstant.doctorTNCUI:
        return PageTransition(
            child: DoctorTAndCScreen(), type: PageTransitionType.leftToRight, duration: animationDuration);
      case RouteConstant.doctorPPUI:
        return PageTransition(
            child: DoctorPPScreen(), type: PageTransitionType.leftToRight, duration: animationDuration);
      case RouteConstant.supportUI:
        return PageTransition(
            child: const SupportScreenUI(),
            type: PageTransitionType.leftToRight,
            duration: animationDuration);
      case RouteConstant.doctorContactUsUI:
        return PageTransition(
            child: DoctorContactUsScreen(),
            type: PageTransitionType.leftToRight,
            duration: animationDuration);
      case RouteConstant.notificationsUI:
        return PageTransition(
            child: NotificationsView(), type: PageTransitionType.leftToRight, duration: animationDuration);
      case RouteConstant.doctorFaqsUI:
        return PageTransition(
            child: DoctorFaqsScreen(
                // title: routeArgs!,
                ),
            type: PageTransitionType.leftToRight,
            duration: animationDuration);
      case RouteConstant.patientHomeScreenUI:
        return PageTransition(
            child: GeneralPatientHomePage(),
            type: PageTransitionType.leftToRight,
            duration: animationDuration);
      case RouteConstant.patientDashboardScreenUI:
        return PageTransition(
            child: DashboardPatientScreen(
              title: routeArgs!,
            ),
            type: PageTransitionType.leftToRight,
            duration: animationDuration);
      // case RouteConstant.availableDoctorListScreenUI:
      //   return PageTransition(
      //       child: AvailableDoctorListScreen(
      //         title: routeArgs!,
      //       ),
      //       type: PageTransitionType.leftToRight,
      //       duration: animationDuration);
      // case RouteConstant.appointmentBookingScreen:
      //   return PageTransition(
      //       child: AppointmentBookingScreen(
      //         data: routeArgs!,
      //       ),
      //       type: PageTransitionType.leftToRight,
      //       duration: animationDuration);
      case RouteConstant.patientPrescriptionDetailsScreenUI:
        return PageTransition(
            child: PatientPrescriptionDetailsScreen(
              data: routeArgs!,
            ),
            type: PageTransitionType.leftToRight,
            duration: animationDuration);
        ;
      case RouteConstant.nearbyFacilityCenterScreenUI:
        return PageTransition(
            child: NearbyFacilityCenterScreen(),
            type: PageTransitionType.leftToRight,
            duration: animationDuration);
      case RouteConstant.patientAppointmentsScreenUI:
        return PageTransition(
            child: PatientAppointmentsScreen(
              data: routeArgs!,
            ),
            type: PageTransitionType.leftToRight,
            duration: animationDuration);
      case RouteConstant.patientUpcommingScreennUI:
        return PageTransition(
            child: const UpcomingAppointmentsTabUI(),
            type: PageTransitionType.leftToRight,
            duration: animationDuration);
      case RouteConstant.patientCompletedgScreennUI:
        return PageTransition(
            child: const CompletedAppointmentsTabUI(),
            type: PageTransitionType.leftToRight,
            duration: animationDuration);
      case RouteConstant.patientCancelledgScreennUI:
        return PageTransition(
            child: const CancelledAppointmentsTabUI(),
            type: PageTransitionType.leftToRight,
            duration: animationDuration);
      case RouteConstant.patientCancelAppointmentUI:
        return PageTransition(
            child: PatientCancelAppointmentScreen(
              data: routeArgs!,
            ),
            type: PageTransitionType.leftToRight,
            duration: animationDuration);
      case RouteConstant.patientAppointmentDetailsUI:
        return PageTransition(
            child: PatientAppointmentDetailsScreen(
              data: routeArgs,
            ),
            type: PageTransitionType.leftToRight,
            duration: animationDuration);
      case RouteConstant.addFamilyUI:
        return PageTransition(
            child: EditOrUpdateUserFamilyMember(
              data: routeArgs,
            ),
            type: PageTransitionType.leftToRight,
            duration: animationDuration);
      case RouteConstant.chwHomeUI:
        return PageTransition(
            child: GeneralCHWHomePage(), type: PageTransitionType.leftToRight, duration: animationDuration);
      case RouteConstant.userProfileUI:
        return PageTransition(
            child: const UserProfile(), type: PageTransitionType.leftToRight, duration: animationDuration);
      case RouteConstant.userUpdateProfileUI:
        return PageTransition(
            child: GeneralUserProfileUpdate(),
            type: PageTransitionType.leftToRight,
            duration: animationDuration);
      case RouteConstant.taskManagementUI:
        return PageTransition(
            child: TaskManagementScreen(
              title: routeArgs!,
            ),
            type: PageTransitionType.leftToRight,
            duration: animationDuration);
      case RouteConstant.satisfectionUI:
        return PageTransition(
            child: SatisfectionScreen(
              title: routeArgs!,
            ),
            type: PageTransitionType.leftToRight,
            duration: animationDuration);
      // case RouteConstant.liveSessionUI:
      //   return PageTransition(
      //       child: const VideoCallingScreen(),
      //       type: PageTransitionType.leftToRight,
      //       duration: animationDuration);
      case RouteConstant.vhaUI:
        return PageTransition(
            child: VHAScreen(
              title: routeArgs!,
            ),
            type: PageTransitionType.leftToRight,
            duration: animationDuration);

      case RouteConstant.privacyPolicyUI:
        return PageTransition(
            child: GeneralDoctorPPPage(), type: PageTransitionType.leftToRight, duration: animationDuration);
      case RouteConstant.termsAndConditionUI:
        return PageTransition(
            child: GeneralDoctorTermsAndConditionsScreen(),
            type: PageTransitionType.leftToRight,
            duration: animationDuration);
      case RouteConstant.faqUI:
        return PageTransition(
            child: GeneralFAQScreen(), type: PageTransitionType.leftToRight, duration: animationDuration);
      case RouteConstant.nearByFacilityCenterUI:
        return PageTransition(
            child: GeneralFacilityCenterScreen(),
            type: PageTransitionType.leftToRight,
            duration: animationDuration);
      // case RouteConstant.assignmentDetailsUI:
      //   return PageTransition(
      //       child: AssignmentDetails(
      //         title: routeArgs!,
      //       ),
      //       type: PageTransitionType.leftToRight,
      //       duration: animationDuration);

      default:
        return _errorRoute();
    }
  }

  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(builder: (_) {
      return Scaffold(
        appBar: AppBar(
          title: const Text("Error"),
        ),
        body: const Center(
          child: Text("Error"),
        ),
      );
    });
  }
}
