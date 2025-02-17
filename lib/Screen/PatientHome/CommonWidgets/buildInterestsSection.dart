import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:sep3/Model/InterestsModel/InterestsResponseModel.dart';
import 'package:sep3/Provider/InterestsProvider/InterestsProvider.dart';
import 'package:sep3/Provider/UserProfileProvider/UserProfileProvider.dart';

import '../../../Components/Text/StaticLocalizeText.dart';
import '../../../Utils/Constants/ColorConstants.dart';

class BuildInterestsSection extends StatefulWidget {
  const BuildInterestsSection({super.key});

  @override
  State<BuildInterestsSection> createState() => _BuildInterestsSectionState();
}

class _BuildInterestsSectionState extends State<BuildInterestsSection> {
  @override
  Widget build(BuildContext context) {
    return Consumer2<UserProfileProvider, InterestsProvider>(
        builder: (context, userProfileProvider, interestProvider, child) {
      List<InterestsData> interestList = interestProvider.interestsResponseModel?.data?.toList() ?? [];
      return interestList.isNotEmpty
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                StaticLocalizedText(
                  'Interest دلچسپی',
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(
                  height: 22.sp,
                ),
                ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.zero,
                    itemCount: interestList.length,
                    itemBuilder: (context, index) {
                      return ListTileTheme(
                        dense: true,
                        horizontalTitleGap: 0.0,
                        minVerticalPadding: 0.0,
                        minLeadingWidth: 0,
                        contentPadding: EdgeInsets.zero,
                        child: CheckboxListTile(
                            activeColor: ColorConstants.appPrimaryColor,
                            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            title: StaticLocalizedText(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w300,
                              interestList[index].title ?? '',
                            ),
                            value: interestProvider.selectedInterests.contains(interestList[index].id)
                                ? true
                                : false,
                            onChanged: (val) {
                              interestProvider.addSelectedInterests(interestList[index].id!);
                            }),
                      );
                    })
              ],
            )
          : SizedBox();
    });
  }
}
