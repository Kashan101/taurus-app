import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Screen/PatientHome/PatientsScreens/PatientDetailView.dart';

import '../../../Components/Text/StaticLocalizeText.dart';
import '../../../Provider/UserProfileProvider/UserProfileProvider.dart';
import '../../../Utils/Constants/ColorConstants.dart';

class FamilyMemberListViewUI extends StatefulWidget {
  const FamilyMemberListViewUI({super.key});

  @override
  State<FamilyMemberListViewUI> createState() => _FamilyMemberListViewUIState();
}

class _FamilyMemberListViewUIState extends State<FamilyMemberListViewUI> {
  @override
  Widget build(BuildContext context) {
    return Consumer<UserProfileProvider>(builder: (context, userProfileProvider, child) {
      var familyMembersList = userProfileProvider.userFamilyMembersResponse?.data?.toList() ?? [];
      return familyMembersList.isNotEmpty
          ? ListView.builder(
              shrinkWrap: true,
              itemCount: familyMembersList.length,
              itemBuilder: (context, index) {
                var familyMember = familyMembersList[index];
                return InkWell(
                  onTap: () {
                    Navigator.of(context).push(CupertinoPageRoute(builder: (context) {
                      return PatientDetailView(
                        patientId: familyMember.id,
                        isFamilyMember: true,
                      );
                    }));
                  },
                  child: Container(
                    height: 89.sp,
                    decoration: const BoxDecoration(
                        border: Border(bottom: BorderSide(color: ColorConstants.borderColor))),
                    child: Center(
                      child: ListTile(
                        contentPadding: EdgeInsets.symmetric(horizontal: 26.w),
                        leading: CircleAvatar(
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
                    ),
                  ),
                );
              })
          : Center(
              child: StaticLocalizedText(
                'No family members',
                fontSize: 14.sp,
                fontColor: ColorConstants.lightGray,
              ),
            );
      ;
    });
  }
}
