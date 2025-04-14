import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/AppLoader/ShowLoaderLayer.dart';
import 'package:taurus/Components/AppNetworkImage/AppNetworkImage.dart';
import 'package:taurus/Components/Buttons/CustomFillButton.dart';
import 'package:taurus/Components/CustomAppBarWidget/CustomAppBarWidget.dart';
import 'package:taurus/Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import 'package:taurus/Provider/DoctorProvider/DoctorProvider.dart';
import 'package:taurus/Provider/LoadingProvider/LoadingProvider.dart';
import 'package:taurus/Screen/PatientHome/Dashboard/Widgets/DoctorAvailableDateBottomSheet.dart';
import 'package:taurus/Screen/PatientHome/Dashboard/Widgets/DoctorFeesBottomSheet.dart';
import 'package:taurus/Screen/PatientHome/Dashboard/Widgets/DoctorRatingBottomSheet.dart';
import 'package:taurus/Utils/Constants/AppIcons.dart';
import 'package:taurus/Utils/HelperFunction/HelperFunction.dart';
import 'package:taurus/Utils/globalvariables.dart';

import '../../../Components/CustomOutlineTextField/CustomOutlineTextField.dart';
import '../../../Components/SideMenu/chw_side_menu.dart';
import '../../../Components/Text/StaticLocalizeText.dart';
import '../../../Model/AppointmentModel.dart';
import '../../../Model/TimingModel.dart';
import '../../../Utils/Constants/ColorConstants.dart';
import '../../../Utils/Constants/RouteConstants.dart';
import '../../CHWHome/BookAvailableDoctorScreen/BookAvailableDoctorView.dart';
import 'Widgets/DoctorSpecialityBottomSheet.dart';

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
    return Consumer2<DoctorProvider, LoadingProvider>(builder: (context, doctorProvider, loadingProvider, _) {
      var doctorDataResponse = doctorProvider.doctorDataResponse;
      var specializationsResponse = doctorProvider.specializationsResponse;
      return CustomBackgroundLayer(
        child: ShowLoaderLayer(
          startLoading: loadingProvider.isLoading,
          child: Scaffold(
            backgroundColor: Colors.transparent,
            appBar: CustomAppBarWidget(title: 'Available Doctors', showBackButton: true, customActions: [
              InkWell(
                onTap: () {
                  doctorProvider.resetFilter(context);
                },
                child: Row(
                  children: [
                    StaticLocalizedText(
                      maxLines: 1,
                      "Reset",
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                      overflow: TextOverflow.ellipsis,
                      fontColor: ColorConstants.blackColor,
                    ),
                    Icon(
                      AppIcons.reset,
                      color: ColorConstants.lightGray,
                    ),
                  ],
                ),
              )
            ]),
            body: Padding(
              padding: const EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        AppIcons.filter,
                        color: ColorConstants.lightGray,
                      ),
                      Expanded(
                        child: SingleChildScrollView(
                          child: Row(
                            children: List.generate(filterList.length, (index) {
                              var data = filterList[index];
                              return Padding(
                                padding: EdgeInsets.symmetric(horizontal: 8.sp),
                                child: CustomFilledButton(
                                  title: data,
                                  width: 0.sp,
                                  height: 30.sp,
                                  padding: EdgeInsets.symmetric(horizontal: 8.sp),
                                  borderColor: ColorConstants.appPrimaryColor,
                                  btnColor: ColorConstants.whiteColor,
                                  textColor: ColorConstants.appPrimaryColor,
                                  fontWeight: FontWeight.w500,
                                  borderRadius: BorderRadius.circular(12.r),
                                  fontSize: 14.sp,
                                  onPressed: () async {
                                    if (index == 0) {
                                      if (specializationsResponse!.data != null &&
                                          specializationsResponse.data!.isNotEmpty) {
                                        var specializations = specializationsResponse.data;
                                        doctorSpecialityBottomSheet(
                                            context, specializations!.map((item) => item.title!).toList(),
                                            (value) {
                                          doctorProvider.setFilterValue(context, value, "s");
                                        });
                                      }
                                    } else if (index == 1) {
                                      doctorFeesBottomSheet(
                                          context, ["Below 20\$", "Below 50\$", "Below 70\$", "Below 100\$"],
                                          (value) {
                                        RegExp regExp = RegExp(r'\d+'); // Matches numbers in the string
                                        String? number = regExp.firstMatch(value)?.group(0);
                                        doctorProvider.setFilterValue(context, int.parse(number!), "f");
                                      });
                                    } else if (index == 2) {
                                      doctorRatingBottomSheet(context, [
                                        "Above 2.0 🌟",
                                        "Above 3.0 🌟",
                                        "Above 4.0 🌟",
                                        "Above 4.5 🌟"
                                      ], (value) {
                                        RegExp regExp =
                                            RegExp(r'\d+(\.\d+)?'); // Matches integers and decimals
                                        String? number = regExp.firstMatch(value)?.group(0);
                                        doctorProvider.setFilterValue(context, number, "r");
                                      });
                                    } else if (index == 3) {
                                      DateTime? selectedDate = await showDatePicker(
                                        context: context,
                                        initialDate: DateTime.now(),
                                        firstDate: DateTime.now(),
                                        lastDate: DateTime.now().add(Duration(days: 15)),
                                      );

                                      if (selectedDate != null) {
                                        doctorProvider.setFilterValue(
                                            context,
                                            HelperFunction()
                                                .changeDateTimeFormat("dd MMM yyyy", "$selectedDate"),
                                            "d");
                                      }
                                    }
                                  },
                                ),
                              );
                            }),
                          ),
                        ),
                      )
                    ],
                  ),
                  SizedBox(
                    height: 10.sp,
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      child: doctorDataResponse != null &&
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
                                  mainAxisExtent: 140.sp),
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
                                        appNetworkImage(doctorResponse.file!.path, double.infinity, 75.sp,
                                            BoxFit.contain),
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
                                              // Padding(
                                              //   padding: const EdgeInsets.all(2.0),
                                              //   child: StaticLocalizedText(
                                              //     maxLines: 1,
                                              //     "Price: ${doctorResponse.fee ?? 0}\$",
                                              //     fontSize: 11.sp,
                                              //     fontWeight: FontWeight.w400,
                                              //     overflow: TextOverflow.ellipsis,
                                              //     fontColor: ColorConstants.blackColor,
                                              //   ),
                                              // ),
                                            ],
                                          ),
                                        ))
                                      ],
                                    ),
                                  ),
                                );
                              })
                          : SizedBox(),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }

  List filterList = ["Speciality", "Fees", "Rating", "Date"];
}
