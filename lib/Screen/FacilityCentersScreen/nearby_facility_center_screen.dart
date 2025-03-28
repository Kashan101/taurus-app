import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_map_math/flutter_geo_math.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/AppNetworkImage/AppNetworkImage.dart';
import 'package:taurus/Components/Buttons/CustomFillButton.dart';
import 'package:taurus/Components/CustomAppBarWidget/CustomAppBarWidget.dart';
import 'package:taurus/Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import 'package:taurus/Provider/NearFacilityProvider/NearFacilityCenterProvider.dart';
import 'package:taurus/Screen/FacilityCentersScreen/FacilityCenterDetailBottomSheet.dart';
import 'package:taurus/Utils/Constants/AssetsConstants.dart';

import '../../Components/CustomOutlineTextField/CustomOutlineTextField.dart';
import '../../Components/Text/StaticLocalizeText.dart';
import '../../Model/AppointmentModel.dart';
import '../../Utils/Constants/ColorConstants.dart';
import '../../Utils/Constants/RouteConstants.dart';

class NearbyFacilityCenterScreen extends StatefulWidget {
  const NearbyFacilityCenterScreen({super.key});

  @override
  State<NearbyFacilityCenterScreen> createState() => _NearbyFacilityCenterScreenState();
}

class _NearbyFacilityCenterScreenState extends State<NearbyFacilityCenterScreen> {
  @override
  Widget build(BuildContext context) {
    return Consumer<NearFacilityCenterProvider>(builder: (context, nearFacilityCenterProvider, _) {
      var facilityCentersList = nearFacilityCenterProvider.filteredFacilityCenters;
      return CustomBackgroundLayer(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: CustomAppBarWidget(title: 'Nearby Facility Center', showBackButton: true),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    decoration: BoxDecoration(
                        color: ColorConstants.whiteColor,
                        borderRadius: BorderRadius.circular(6.r),
                        boxShadow: [
                          BoxShadow(blurRadius: 20, color: ColorConstants.blackColor.withOpacity(0.08))
                        ]),
                    child: CustomOutlineTextFormField(
                      controller: nearFacilityCenterProvider.searchController,
                      innerPadding: 10.0,
                      hintText: "Search...",
                      hintStyle: TextStyle(
                          fontSize: 15.sp, fontWeight: FontWeight.w400, color: ColorConstants.lightGray),
                      keyboardType: TextInputType.name,
                      borderSideColor: Colors.transparent,
                      prefixIcon: Icon(
                        CupertinoIcons.search,
                        color: ColorConstants.lightGray,
                        size: 15.sp,
                      ),
                      suffixIcon: Icon(
                        Icons.clear,
                        color: ColorConstants.lightGray,
                      ),
                      onChanged: (val) {
                        nearFacilityCenterProvider.searchController.text = val;
                        nearFacilityCenterProvider.setFilteredFacilityCentersList();
                      },
                    ),
                  ),
                  SizedBox(
                    height: 43.sp,
                  ),
                  facilityCentersList.isNotEmpty
                      ? ListView.builder(
                          physics: const ClampingScrollPhysics(),
                          shrinkWrap: true,
                          scrollDirection: Axis.vertical,
                          itemCount: facilityCentersList.length,
                          itemBuilder: (BuildContext context, int index) {
                            var facilityCenterData = facilityCentersList[index];
                            // double distance = FlutterMapMath().distanceBetween(double.parse(facilityCenterData![index].lat.toString()), double.parse(facilityCenterData[index].long.toString()), 0,0, "kilo meters");
                            // print(distance.round());

                            return Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                InkWell(
                                  onTap: () {
                                    showModalBottomSheet(
                                        elevation: 8.0,
                                        isScrollControlled: true,
                                        shape: RoundedRectangleBorder(
                                            //the outline color
                                            borderRadius: BorderRadius.only(
                                          topLeft: Radius.circular(30.sp),
                                          topRight: Radius.circular(30.sp),
                                        )),
                                        context: context,
                                        builder: (context) => FacilityCenterDetailBottomSheet(
                                              facilityCenterData: facilityCenterData,
                                            ));
                                  },
                                  child: SizedBox(
                                    height: 94.sp,
                                    child: Row(
                                      children: [
                                        SizedBox(
                                          width: 138.94,
                                          child: appNetworkImage(facilityCenterData.file!.path,
                                              double.infinity, double.infinity, BoxFit.cover),
                                        ),
                                        SizedBox(
                                          width: 21.w,
                                        ),
                                        Expanded(
                                          child: Column(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              StaticLocalizedText(
                                                facilityCenterData.title ?? "",
                                                fontWeight: FontWeight.w400,
                                                maxLines: 1,
                                              ),
                                              Padding(
                                                padding: EdgeInsets.only(top: 5.sp),
                                                child: StaticLocalizedText(
                                                  "${facilityCenterData.openTime!}"
                                                  "-"
                                                  "${facilityCenterData.closeTime}",
                                                  fontWeight: FontWeight.w400,
                                                  fontSize: 14.sp,
                                                  maxLines: 1,
                                                ),
                                              ),
                                              Padding(
                                                padding: EdgeInsets.only(top: 5.sp),
                                                child: StaticLocalizedText(
                                                  facilityCenterData.location ?? "",
                                                  maxLines: 1,
                                                  fontSize: 13.sp,
                                                  fontWeight: FontWeight.w400,
                                                  fontColor: ColorConstants.lightGray,
                                                  letterSpacing: -0.3,
                                                ),
                                              ),
                                              Padding(
                                                padding: EdgeInsets.only(top: 5.sp),
                                                child: StaticLocalizedText(
                                                  "${facilityCenterData.lat}- ${facilityCenterData.long}",
                                                  maxLines: 1,
                                                  fontSize: 13.sp,
                                                  fontWeight: FontWeight.w400,
                                                  fontColor: ColorConstants.lightGray,
                                                  letterSpacing: -0.3,
                                                ),
                                              ),
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            );
                          })
                      : Center(
                          child: StaticLocalizedText(
                            "No Facility Center",
                            fontSize: 14.sp,
                            fontColor: ColorConstants.lightGray,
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
}
