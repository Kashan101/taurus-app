import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:provider/provider.dart';
import 'package:sep3/Components/AppNetworkImage/AppNetworkImage.dart';
import 'package:sep3/Components/CustomAppBarWidget/CustomAppBarWidget.dart';
import 'package:sep3/Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import 'package:sep3/Provider/DoctorProvider/DoctorProvider.dart';
import 'package:sep3/Utils/globalvariables.dart';

import '../../../Components/CustomOutlineTextField/CustomOutlineTextField.dart';
import '../../../Components/SideMenu/chw_side_menu.dart';
import '../../../Components/Text/StaticLocalizeText.dart';
import '../../../Model/AppointmentModel.dart';
import '../../../Model/TimingModel.dart';
import '../../../Utils/Constants/ColorConstants.dart';
import '../../../Utils/Constants/RouteConstants.dart';
import '../../CHWHome/BookAvailableDoctorScreen/BookAvailableDoctorView.dart';

class AvailableDoctorListScreen extends StatefulWidget {
  const AvailableDoctorListScreen({super.key});

  @override
  State<AvailableDoctorListScreen> createState() => _AvailableDoctorListScreenState();
}

class _AvailableDoctorListScreenState extends State<AvailableDoctorListScreen> {
  @override
  initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return CustomBackgroundLayer(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: CustomAppBarWidget(
          title: 'Available Doctors',
          showBackButton: true,
        ),
        body: Consumer<DoctorProvider>(builder: (context, doctorProvider, _) {
          var doctorDataResponse = doctorProvider.doctorDataResponse;
          var specializationsResponse = doctorProvider.specializationsResponse;

          return Padding(
            padding: const EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 16.0),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  doctorDataResponse != null &&
                          doctorDataResponse.data != null &&
                          doctorDataResponse.data != [] &&
                          doctorDataResponse.data!.isNotEmpty
                      ? GridView.builder(
                          shrinkWrap: true,
                          itemCount: doctorDataResponse.data!.length,
                          physics: const BouncingScrollPhysics(),
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              crossAxisSpacing: 2.sp,
                              mainAxisSpacing: 8.sp,
                              mainAxisExtent: 130.sp),
                          itemBuilder: (_, index) {
                            var doctorResponse = doctorDataResponse.data![index];
                            return InkWell(
                              onTap: () {
                                // if (userType == 'chw') {
                                Navigator.of(context).push(
                                  CupertinoPageRoute(builder: (context) {
                                    return BookAvailableDoctorView(
                                      doctorName: doctorResponse.fullName,
                                      doctorId: doctorResponse.id,
                                    );
                                  }),
                                );
                                // } else {
                                //   Navigator.of(context).pushNamed(RouteConstant.appointmentBookingScreen, arguments: {
                                //     "title": title,
                                //     "doctorId": doctorResponse.id,
                                //     "doctorName": doctorResponse.fullName,
                                //     "appointmentId": -1,
                                //   });
                                // }
                              },
                              child: Card(
                                semanticContainer: true,
                                clipBehavior: Clip.antiAliasWithSaveLayer,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                                color: ColorConstants.whiteColor,
                                shadowColor: Colors.white,
                                elevation: 5,
                                child: Column(
                                  children: [
                                    appNetworkImage(
                                        doctorResponse.file!.path, double.infinity, 75.sp, BoxFit.cover),
                                    Expanded(
                                        child: Container(
                                      color: ColorConstants.whiteColor,
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.all(2.0),
                                            child: StaticLocalizedText(
                                              maxLines: 1,
                                              doctorResponse.fullName!,
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w500,
                                              overflow: TextOverflow.ellipsis,
                                              fontColor: ColorConstants.blackColor,
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.all(2.0),
                                            child: StaticLocalizedText(
                                              maxLines: 1,
                                              doctorResponse.specializations!.first.title!,
                                              fontSize: 9.sp,
                                              fontWeight: FontWeight.w300,
                                              overflow: TextOverflow.ellipsis,
                                              fontColor: ColorConstants.lightGray,
                                            ),
                                          ),
                                          Align(
                                            alignment: Alignment.center,
                                            child: RatingBar.builder(
                                              ignoreGestures: true,
                                              initialRating: double.parse(doctorResponse.rating!),
                                              minRating: 0,
                                              direction: Axis.horizontal,
                                              allowHalfRating: true,
                                              itemCount: 5,
                                              itemSize: 6.sp,
                                              itemPadding: EdgeInsets.only(right: 3),
                                              itemBuilder: (context, _) => Icon(
                                                Icons.star_rate,
                                                color: Colors.amber,
                                              ),
                                              onRatingUpdate: (rating) {},
                                            ),
                                          ),
                                        ],
                                      ),
                                    ))
                                  ],
                                ),
                              ),
                            );
                          })
                      : SizedBox(),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
