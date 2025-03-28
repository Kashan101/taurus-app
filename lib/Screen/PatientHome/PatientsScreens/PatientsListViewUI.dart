import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/Text/StaticLocalizeText.dart';
import 'package:taurus/Provider/PatientsProvider/PatientsProvider.dart';
import 'package:taurus/Screen/PatientHome/PatientsScreens/PatientDetailView.dart';

import '../../../Components/Buttons/CustomFillButton.dart';
import '../../../Components/CustomOutlineTextField/CustomOutlineTextField.dart';
import '../../../Model/PatientsModel/PatientsResponseModel.dart';
import '../../../Utils/Constants/ColorConstants.dart';

class PatientsListViewUI extends StatefulWidget {
  const PatientsListViewUI({super.key});

  @override
  State<PatientsListViewUI> createState() => _PatientsListViewUIState();
}

class _PatientsListViewUIState extends State<PatientsListViewUI> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      child: Consumer<PatientsProvider>(builder: (context, patientsProvider, child) {
        return Column(
          children: [
            Container(
              decoration: BoxDecoration(
                  color: ColorConstants.whiteColor,
                  borderRadius: BorderRadius.circular(6.r),
                  boxShadow: [BoxShadow(blurRadius: 20, color: ColorConstants.blackColor.withOpacity(0.08))]),
              child: CustomOutlineTextFormField(
                controller: patientsProvider.searchController,
                innerPadding: 10.0,
                hintText: "Search...",
                hintStyle:
                    TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w400, color: ColorConstants.lightGray),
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
                  patientsProvider.searchController.text = val;
                  patientsProvider.setFilteredPatientsList();
                },
              ),
            ),
            SizedBox(
              height: 19.sp,
            ),
            Expanded(
                child: patientsProvider.filteredPatientsList.isNotEmpty
                    ? ListView.builder(
                        shrinkWrap: true,
                        itemCount: patientsProvider.filteredPatientsList.length,
                        itemBuilder: (context, index) {
                          var patientData = patientsProvider.filteredPatientsList[index];
                          return _buildPatientCard(patientData);
                        })
                    : Center(
                        child: StaticLocalizedText(
                        'No patients',
                        fontSize: 14.sp,
                        fontColor: ColorConstants.lightGray,
                      )))
          ],
        );
      }),
    );
  }

  Widget _buildPatientCard(PatientsListData? patientData) {
    return InkWell(
      onTap: () {
        Navigator.of(context).push(CupertinoPageRoute(builder: (context) {
          return PatientDetailView(
            patientId: patientData.id,
          );
        }));
      },
      child: Container(
        height: 54.sp,
        margin: EdgeInsets.only(bottom: 11.sp),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: ColorConstants.appPrimaryColor.withOpacity(0.16))),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 11.w),
          child: Row(
            children: [
              CircleAvatar(
                radius: 16.r,
                backgroundImage: Image.network(patientData!.file!.path!).image,
              ),
              SizedBox(
                width: 27.w,
              ),
              Expanded(
                child: StaticLocalizedText(
                  patientData.fullName ?? '',
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                  fontColor: ColorConstants.appPrimaryColor,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              SizedBox(
                width: 20.w,
              ),
              CustomFilledButton(
                width: 45.w,
                height: 17.sp,
                title: "View",
                btnColor: ColorConstants.skyBlue.withOpacity(0.22),
                borderRadius: BorderRadius.circular(50.r),
                fontSize: 9.sp,
                fontWeight: FontWeight.w400,
                textColor: ColorConstants.appPrimaryColor,
                onPressed: () {
                  Navigator.of(context).push(CupertinoPageRoute(builder: (context) {
                    return PatientDetailView(
                      patientId: patientData.id,
                    );
                  }));
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
