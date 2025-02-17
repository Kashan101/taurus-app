import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:sep3/Components/Text/StaticLocalizeText.dart';
import 'package:sep3/Provider/AppointmentProvider/AppointmentProvider.dart';
import 'package:sep3/Provider/AudioPlayerProvider/audioPlayerProvider.dart';
import 'package:sep3/Provider/AuthProvider/AuthProvider.dart';
import 'package:sep3/Provider/DoctorProvider/AddSlotProvider.dart';
import 'package:sep3/Provider/DoctorProvider/DoctorProvider.dart';
import 'package:sep3/Provider/FAQProvider/FAQProvider.dart';
import 'package:sep3/Provider/FeedbackProvider/FeedbackProvider.dart';
import 'package:sep3/Provider/HouseholdProvider/houselholdProvider.dart';
import 'package:sep3/Provider/InterestsProvider/InterestsProvider.dart';
import 'package:sep3/Provider/KnowledgeProvider/KnowledgeProvider.dart';
import 'package:sep3/Provider/LocationProvider/LocationProvider.dart';
import 'package:sep3/Provider/MedicalHistoryProvider/MedicalHistoryProvider.dart';
import 'package:sep3/Provider/NearFacilityProvider/NearFacilityCenterProvider.dart';
import 'package:sep3/Provider/NotificationsProvider/notificationsProvider.dart';
import 'package:sep3/Provider/PatientsProvider/PatientsProvider.dart';
import 'package:sep3/Provider/PrescriptionProvider/PrescriptionProvider.dart';
import 'package:sep3/Provider/RequestLogsProvider/RequestLogsProvider.dart';
import 'package:sep3/Provider/TasksProvider/tasksProvider.dart';
import 'package:sep3/Provider/TermsAndConditionsProvider/TermsAndConditionsProvider.dart';
import 'package:sep3/Provider/TextEditingControllerProvider/textEditingControllerProvider.dart';
import 'package:sep3/Provider/TranslationProvider/TranslationProvider.dart';
import 'package:sep3/Provider/UserMessagesProvider/userMessagesProvider.dart';
import 'package:sep3/Provider/UserProfileProvider/UserProfileProvider.dart';
import 'package:sep3/Provider/VisitsProvider/visitsProvider.dart';

import 'Provider/BottomNavigationProvider/BottomNavigationProvider.dart';
import 'Provider/HealthLiteracyContentProvider/HealthLiteracyContentProvider.dart';
import 'Provider/LoadingProvider/LoadingProvider.dart';
import 'Routes/Routes.dart';
import 'Service/ConnectivityServices/connectivityServices.dart';
import 'Utils/Constants/RouteConstants.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeData _buildTheme(brightness) {
    var baseTheme = ThemeData(brightness: brightness);

    return baseTheme.copyWith(
      textTheme: GoogleFonts.latoTextTheme(baseTheme.textTheme).copyWith(
        bodyLarge: GoogleFonts.oswald(textStyle: baseTheme.textTheme.bodyLarge),
      ),
      // textTheme: GoogleFonts.latoTextTheme(baseTheme.textTheme),
    );
  }

  late ConnectionStatusListener connectionListener;
  bool hasConnection = true;

  @override
  void initState() {
    // TODO: implement initState
    connectionListener = ConnectionStatusListener.getInstance();
    connectionListener.connectionChange.listen((event) {
      setState(() {
        hasConnection = event;
      });
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (_, child) {
          return MultiProvider(
            providers: [
              ChangeNotifierProvider<TextEditingControllerProvider>(
                  create: (context) => TextEditingControllerProvider()),
              ChangeNotifierProvider<LoadingProvider>(create: (context) => LoadingProvider()),
              ChangeNotifierProvider<HealthLiteracyContentProvider>(
                  create: (context) => HealthLiteracyContentProvider()),
              ChangeNotifierProvider<BottomNavigationProvider>(
                  create: (context) => BottomNavigationProvider()),
              ChangeNotifierProvider<AddSlotProvider>(create: (context) => AddSlotProvider()),
              ChangeNotifierProvider<PrescriptionProvider>(create: (context) => PrescriptionProvider()),
              ChangeNotifierProvider<AppointmentProvider>(create: (context) => AppointmentProvider()),
              ChangeNotifierProvider<DoctorProvider>(create: (context) => DoctorProvider()),
              ChangeNotifierProvider<LocationProvider>(create: (context) => LocationProvider()),
              ChangeNotifierProvider<AuthProvider>(create: (context) => AuthProvider()),
              ChangeNotifierProvider<UserProfileProvider>(create: (context) => UserProfileProvider()),
              ChangeNotifierProvider<TermsAndConditionsProvider>(
                  create: (context) => TermsAndConditionsProvider()),
              ChangeNotifierProvider<FAQProvider>(create: (context) => FAQProvider()),
              ChangeNotifierProvider<NearFacilityCenterProvider>(
                  create: (context) => NearFacilityCenterProvider()),
              ChangeNotifierProvider<FeedbackProvider>(create: (context) => FeedbackProvider()),
              ChangeNotifierProvider<TranslationProvider>(create: (context) => TranslationProvider()),
              ChangeNotifierProvider<KnowledgeProvider>(create: (context) => KnowledgeProvider()),
              ChangeNotifierProvider<PatientsProvider>(create: (context) => PatientsProvider()),
              ChangeNotifierProvider<HouseholdProvider>(create: (context) => HouseholdProvider()),
              ChangeNotifierProvider<InterestsProvider>(create: (context) => InterestsProvider()),
              ChangeNotifierProvider<AudioPlayerProvider>(create: (context) => AudioPlayerProvider()),
              ChangeNotifierProvider<MedicalHistoryProvider>(create: (context) => MedicalHistoryProvider()),
              ChangeNotifierProvider<TasksProvider>(create: (context) => TasksProvider()),
              ChangeNotifierProvider<VisitsProvider>(create: (context) => VisitsProvider()),
              ChangeNotifierProvider<RequestLogsProvider>(create: (context) => RequestLogsProvider()),
              ChangeNotifierProvider<UserMessagesProvider>(create: (context) => UserMessagesProvider()),
              ChangeNotifierProvider<NotificationsProvider>(create: (context) => NotificationsProvider()),
            ],
            child: Stack(
              alignment: Alignment.center,
              children: [
                const MaterialApp(
                  title: "TAURUS",
                  debugShowCheckedModeBanner: false,
                  initialRoute: RouteConstant.initialRoute,
                  onGenerateRoute: RouteGenerator.generateRoute,
                ),
                Align(
                  alignment: Alignment.topCenter,
                  child: AnimatedContainer(
                    height: hasConnection ? 0 : 70.sp,
                    duration: Duration(milliseconds: 500),
                    decoration: BoxDecoration(color: Colors.red),
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: StaticLocalizedText(
                        textDirection: TextDirection.ltr,
                        textAlign: TextAlign.start,
                        'No internet connection',
                        fontSize: 14.sp,
                        fontColor: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        });
  }
}
