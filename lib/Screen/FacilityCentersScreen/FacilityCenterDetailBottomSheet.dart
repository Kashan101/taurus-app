import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:taurus/Utils/Constants/ColorConstants.dart';

import '../../Components/Buttons/CustomFillButton.dart';
import '../../Components/Text/StaticLocalizeText.dart';
import '../../Model/NearByFacilityResponseModel/NearByFacilityResponseModel.dart';
import '../../Utils/Constants/AssetsConstants.dart';
import '../../Utils/Constants/RouteConstants.dart';

class FacilityCenterDetailBottomSheet extends StatefulWidget {
  final NearbyFacilityData? facilityCenterData;

  const FacilityCenterDetailBottomSheet({super.key, this.facilityCenterData});

  @override
  State<FacilityCenterDetailBottomSheet> createState() => _FacilityCenterDetailBottomSheetState();
}

class _FacilityCenterDetailBottomSheetState extends State<FacilityCenterDetailBottomSheet> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration:
          BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(20.r))),
      child: SingleChildScrollView(
        controller: ModalScrollController.of(context),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 21.w, vertical: 12.sp),
          child: Column(
            children: [
              const SizedBox(
                  width: 150.0,
                  child: Divider(
                    thickness: 5.0,
                  )),
              SizedBox(
                height: 12.sp,
              ),
              Row(
                children: [
                  SizedBox(
                    child: Image.network(
                      widget.facilityCenterData?.file?.path != null
                          ? widget.facilityCenterData!.file!.path.toString()
                          : AssetConstants().bgImage,
                      height: 102.sp,
                      width: 150.w,
                      // height: MediaQuery.of(context).size.height,
                      // width: MediaQuery.of(context).size.width,
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(
                    width: 15.w,
                  ),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        StaticLocalizedText(
                          widget.facilityCenterData?.title.toString() ?? "",
                          fontWeight: FontWeight.w500,
                          maxLines: 1,
                          letterSpacing: -0.3,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 4.0),
                          child: StaticLocalizedText(
                            "${widget.facilityCenterData?.openTime!} - ${widget.facilityCenterData!.closeTime!}",
                            maxLines: 1,
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
              SizedBox(
                height: 12.sp,
              ),
              GridView.count(
                // Create a grid with 2 columns. If you change the scrollDirection to
                // horizontal, this produces 2 rows.
                shrinkWrap: true,
                crossAxisCount: 3,
                childAspectRatio: (.10 / .03),
                physics: const ClampingScrollPhysics(),
                // Generate 100 widgets that display their index in the List.
                children: List.generate(widget.facilityCenterData!.services!.length, (sIndex) {
                  return Padding(
                    padding: const EdgeInsets.all(3.0),
                    child: InkWell(
                      onTap: () {
                        // Navigator.of(context)
                        //     .pushNamedAndRemoveUntil(
                        //         RouteConstant
                        //             .doctorKnowledgePdfDetailsListUI,
                        //         (route) => true);
                      },
                      child: CustomFilledButton(
                        btnColor: ColorConstants.appPrimaryColor.withOpacity(0.88),
                        title: widget.facilityCenterData?.services![sIndex],
                        fontWeight: FontWeight.w700,
                        fontSize: 10,
                        onPressed: () {
                          // Navigator.of(context).pushNamed(RouteConstant.doctorMyPatientsMedicalHistoryUI,
                          //     arguments: {"title": "", "patientId": 0});
                        },
                      ),
                    ),
                  );
                }),
              ),
              SizedBox(
                height: 20.sp,
              ),
              Row(
                children: [
                  Expanded(
                    child: StaticLocalizedText(
                      "Contact Number:",
                      maxLines: 1,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Expanded(
                    child: StaticLocalizedText(
                      widget.facilityCenterData?.phoneNo ?? '',
                      maxLines: 1,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      fontColor: ColorConstants.lightGray,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 13.sp),
              Row(
                children: [
                  Expanded(
                    child: StaticLocalizedText(
                      "Receptionist:",
                      maxLines: 1,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Expanded(
                    child: StaticLocalizedText(
                      widget.facilityCenterData?.manager ?? "",
                      maxLines: 1,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      fontColor: ColorConstants.lightGray,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 13.sp),
              Row(
                children: [
                  Expanded(
                    child: StaticLocalizedText(
                      "Address:",
                      maxLines: 1,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Expanded(
                    child: StaticLocalizedText(
                      widget.facilityCenterData?.location ?? '',
                      maxLines: 1,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      fontColor: ColorConstants.lightGray,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 33.sp),
            ],
          ),
        ),
      ),
    );
  }
}
