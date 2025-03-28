import 'dart:math' as math;

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Provider/KnowledgeProvider/KnowledgeProvider.dart';
import 'package:taurus/Screen/CHWHome/KnowledgeView/knowledgeCategoriesView.dart';
import 'package:taurus/Screen/CHWHome/KnowledgeView/knowledgeCategoryCard.dart';

import '../../../Components/Text/StaticLocalizeText.dart';
import '../../../Utils/Constants/ColorConstants.dart';
import '../../../Utils/globalvariables.dart';
import '../../HealthLiteracyScreen/healthLiteracyView.dart';

class KnowledgeDashboardWidgetUI extends StatefulWidget {
  const KnowledgeDashboardWidgetUI({super.key});

  @override
  State<KnowledgeDashboardWidgetUI> createState() => _KnowledgeDashboardWidgetUIState();
}

class _KnowledgeDashboardWidgetUIState extends State<KnowledgeDashboardWidgetUI> {
  @override
  void initState() {
    // TODO: implement initState
    for (int i = 0; i < 10; i++) {
      colors.add(Colors.primaries[(i + math.Random().nextInt(100)) % Colors.accents.length]);
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<KnowledgeProvider>(builder: (context, knowledgeProvider, child) {
      var knowledgeCategoriesList = knowledgeProvider.knowledgeCategoryResponseModel?.data?.toList() ?? [];
      return knowledgeCategoriesList.isNotEmpty
          ? Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    StaticLocalizedText(
                      'Knowledge',
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                    ),
                    InkWell(
                      onTap: () {
                        navigate();
                      },
                      child: StaticLocalizedText(
                        'View all',
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        fontColor: ColorConstants.lightGray,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 14.sp,
                ),
                GridView.builder(
                    shrinkWrap: true,
                    itemCount: knowledgeCategoriesList.take(3).length,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.zero,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3),
                    itemBuilder: (context, index) {
                      var knowledgeCategoryData = knowledgeCategoriesList[index];
                      return InkWell(
                        onTap: () {
                          Navigator.of(context).push(
                            CupertinoPageRoute(builder: (context) {
                              return HealthLiteracyView(
                                categoryId: knowledgeCategoryData.id,
                                categoryName: knowledgeCategoryData.title,
                              );
                            }),
                          );
                        },
                        child: KnowledgeCategoryCard(
                          categoryName: knowledgeCategoryData.title,
                          backgroundColor: colors[index],
                          centerImage: knowledgeCategoryData.file?.path,
                        ),
                      );
                    })
              ],
            )
          : SizedBox();
    });
  }

  navigate() {
    Navigator.of(context).push(
      CupertinoPageRoute(builder: (context) {
        return const KnowledgeCategoriesView();
      }),
    );
  }
}
