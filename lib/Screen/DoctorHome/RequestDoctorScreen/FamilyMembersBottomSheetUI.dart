import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/Text/StaticLocalizeText.dart';
import 'package:taurus/Provider/PatientsProvider/PatientsProvider.dart';
import 'package:taurus/Provider/UserProfileProvider/UserProfileProvider.dart';
import 'package:taurus/Utils/Constants/ColorConstants.dart';

class FamilyMembersBottomSheetUI extends StatefulWidget {
  const FamilyMembersBottomSheetUI({super.key});

  @override
  State<FamilyMembersBottomSheetUI> createState() => _FamilyMembersBottomSheetUIState();
}

class _FamilyMembersBottomSheetUIState extends State<FamilyMembersBottomSheetUI> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.sizeOf(context);
    return Consumer2<UserProfileProvider, PatientsProvider>(
        builder: (context, userProfileProvider, patientProvider, child) {
      var familyMembersList = userProfileProvider.userFamilyMembersResponse?.data?.toList() ?? [];
      return familyMembersList.isNotEmpty
          ? ListView.builder(
              shrinkWrap: true,
              itemCount: familyMembersList.length,
              itemBuilder: (context, index) {
                var familyMember = familyMembersList[index];
                return Padding(
                  padding: EdgeInsets.only(bottom: 30.sp),
                  child: RadioListTile(
                    value: patientProvider.selectedFamilyMemberId == familyMember.id,
                    groupValue: true,
                    toggleable: true,
                    onChanged: (val) {
                      print("${patientProvider.selectedFamilyMemberId}, ${familyMember.id}");
                      if (patientProvider.selectedFamilyMemberId == familyMember.id) {
                        patientProvider.setFamilyMemberId = -1;
                        Navigator.pop(context, false);
                      } else {
                        patientProvider.setFamilyMemberId = familyMember.id!;
                        Navigator.pop(context, true);
                      }
                    },
                    activeColor: ColorConstants.appPrimaryColor,
                    controlAffinity: ListTileControlAffinity.trailing,
                    secondary: CircleAvatar(
                      radius: 19.r,
                      backgroundImage: Image.network(familyMember.file!.path!).image,
                    ),
                    title: Row(
                      children: [
                        StaticLocalizedText(
                          '${familyMember.fullName}',
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w400,
                        ),
                        StaticLocalizedText(
                          ' ${familyMember.relation}',
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w400,
                          fontColor: Colors.red,
                        ),
                      ],
                    ),
                  ),
                );
              })
          : Container(
              height: 50.sp,
              width: size.width,
              child: Center(
                child: StaticLocalizedText(
                  'No family member found',
                  fontColor: ColorConstants.lightGray,
                  fontSize: 14.sp,
                  letterSpacing: -0.3,
                ),
              ),
            );
    });
  }
}
