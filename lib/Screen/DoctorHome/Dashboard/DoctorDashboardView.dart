import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:sep3/Components/AppNetworkImage/AppNetworkImage.dart';
import 'package:sep3/Components/CustomAppBarWidget/DashboardHeaderWidget.dart';
import 'package:sep3/Provider/AppointmentProvider/AppointmentProvider.dart';
import 'package:sep3/Provider/HealthLiteracyContentProvider/HealthLiteracyContentProvider.dart';
import 'package:sep3/Provider/UserProfileProvider/UserProfileProvider.dart';
import 'package:sep3/Screen/CHWHome/KnowledgeView/knowledgeDashboardWidget.dart';
import 'package:sep3/Screen/DoctorHome/Dashboard/OngoingAppointmentsDashboardWidget/OngoingAppointmentsDashboardWidgetView.dart';

import '../../../Components/SideMenu/doctor_side_menu.dart';
import '../../../Components/Text/StaticLocalizeText.dart';
import '../../../Utils/Constants/ColorConstants.dart';
import '../../../Utils/Constants/RouteConstants.dart';
import '../../PatientHome/PatientsScreens/PatientDetailView.dart';

class DoctorDashboardView extends StatefulWidget {
  final String? title;

  const DoctorDashboardView({super.key, required this.title});

  @override
  State<DoctorDashboardView> createState() => _DoctorDashboardViewState();
}

class _DoctorDashboardViewState extends State<DoctorDashboardView> {
  String? title;

  @override
  initState() {
    super.initState();
    title = widget.title;
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Consumer3<UserProfileProvider, AppointmentProvider, HealthLiteracyContentProvider>(
        builder: (context, userProfileProvider, appointmentProvider, healthLiteracyContentProvider, _) {
      var userProfileResponse = userProfileProvider.userProfileResponse;
      var recentSessionResponse = appointmentProvider.recentSessionsResponse;
      var profileData =
          userProfileResponse != null && userProfileResponse.data != null ? userProfileResponse.data : null;

      return Scaffold(
        drawer: SizedBox(width: MediaQuery.of(context).size.width * 0.70, child: const DoctorSideMenu()),
        appBar: DashboardHeaderWidget(context, profileData: profileData),
        // padding: const EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 0),
        body: Padding(
          padding: const EdgeInsets.fromLTRB(12.0, 0.0, 12.0, 0),
          child: ListView(
            // mainAxisAlignment: MainAxisAlignment.center,
            // mainAxisSize: MainAxisSize.min,
            // crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              OngoingAppointmentsDashboardWidgetView(),
              Padding(
                padding: EdgeInsets.only(top: 21.sp),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: StaticLocalizedText(
                        "Recent Sessions",
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w500,
                        fontColor: ColorConstants.blackColor,
                      ),
                    ),
                    Visibility(
                      visible: false,
                      child: StaticLocalizedText(
                        "view all >",
                        fontColor: ColorConstants.appPrimaryColor,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 12.0,
              ),
              Padding(
                padding: EdgeInsets.only(bottom: 36.sp),
                child: SizedBox(
                  height: 200.sp,
                  child: recentSessionResponse != null &&
                          recentSessionResponse.data != null &&
                          recentSessionResponse.data != [] &&
                          recentSessionResponse.data!.isNotEmpty
                      ? ListView.builder(
                          shrinkWrap: true,
                          scrollDirection: Axis.horizontal,
                          itemCount: recentSessionResponse.data!.length,
                          itemBuilder: (BuildContext context, int index) {
                            var appointmentCompleteData = recentSessionResponse.data![index];
                            return InkWell(
                              onTap: () {
                                Navigator.of(context).push(CupertinoPageRoute(builder: (context) {
                                  return PatientDetailView(
                                    patientId: appointmentCompleteData.patient?.id,
                                  );
                                }));
                              },
                              child: UnconstrainedBox(
                                child: SizedBox(
                                  width: 136.w,
                                  height: 180.sp,
                                  child: Card(
                                    semanticContainer: true,
                                    clipBehavior: Clip.antiAliasWithSaveLayer,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10.0),
                                    ),
                                    color: Colors.white,
                                    shadowColor: Colors.white,
                                    elevation: 5,
                                    margin: EdgeInsets.fromLTRB(0.0, 0.0, 7.sp, 0.0),
                                    child: Column(
                                      children: [
                                        appNetworkImage(appointmentCompleteData.patient?.file?.path,
                                            double.infinity, 131.sp, BoxFit.cover),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: StaticLocalizedText(
                                            appointmentCompleteData.patient?.fullName ?? '',
                                            fontWeight: FontWeight.w500,
                                            fontColor: ColorConstants.appPrimaryColor,
                                            fontSize: 14.sp,
                                            maxLines: 1,
                                          ),
                                        ),
                                        StaticLocalizedText(
                                          maxLines: 1,
                                          "${appointmentCompleteData.sTime!} - ${appointmentCompleteData.eTime!}",
                                          fontColor: ColorConstants.lightGray,
                                          fontSize: 10.sp,
                                          fontWeight: FontWeight.w300,
                                        ),
                                        // SizedBox(
                                        //   height: 12.0,
                                        // )
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        )
                      : Center(
                          child: StaticLocalizedText(
                            "No recent sessions",
                            fontSize: 14.sp,
                            fontColor: ColorConstants.lightGray,
                          ),
                        ),
                ),
              ),
              KnowledgeDashboardWidget(),
              SizedBox(
                height: 30.0,
              ),
            ],
          ),
        ),
      );
    });
  }
}
