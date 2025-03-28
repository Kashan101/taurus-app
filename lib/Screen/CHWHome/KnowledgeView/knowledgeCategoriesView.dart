import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/CustomAppBarWidget/CustomAppBarWidget.dart';
import 'package:taurus/Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import 'package:taurus/Components/Text/StaticLocalizeText.dart';
import 'package:taurus/Provider/KnowledgeProvider/KnowledgeProvider.dart';
import 'package:taurus/Screen/HealthLiteracyScreen/healthLiteracyView.dart';

import '../../../Utils/globalvariables.dart';
import 'knowledgeCategoryCard.dart';

class KnowledgeCategoriesView extends StatefulWidget {
  const KnowledgeCategoriesView({super.key});

  @override
  State<KnowledgeCategoriesView> createState() => _KnowledgeCategoriesViewState();
}

class _KnowledgeCategoriesViewState extends State<KnowledgeCategoriesView> {
  @override
  Widget build(BuildContext context) {
    return CustomBackgroundLayer(
        child: Scaffold(
      backgroundColor: Colors.transparent,
      appBar: CustomAppBarWidget(title: 'Knowledge', showBackButton: true),
      body: Consumer<KnowledgeProvider>(builder: (context, knowledgeProvider, child) {
        var knowledgeCategoriesList = knowledgeProvider.knowledgeCategoryResponseModel?.data?.toList() ?? [];
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.sp),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // SizedBox(height: 20.sp,),
              StaticLocalizedText(
                'Categories',
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
              ),
              SizedBox(
                height: 18.15.sp,
              ),
              Expanded(
                child: GridView.builder(
                    shrinkWrap: true,
                    itemCount: knowledgeCategoriesList.length,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.zero,
                    gridDelegate:
                        SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, mainAxisSpacing: 18.96.sp),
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
                          width: 95.94.w,
                          height: 87.63.sp,
                          categoryName: knowledgeCategoryData.title,
                          backgroundColor: colors[index],
                          centerImage: knowledgeCategoryData.file?.path,
                        ),
                      );
                    }),
              ),
            ],
          ),
        );
      }),
    ));
  }
}
