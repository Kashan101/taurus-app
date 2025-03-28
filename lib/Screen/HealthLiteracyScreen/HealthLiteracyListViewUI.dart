import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/Text/StaticLocalizeText.dart';
import 'package:taurus/Model/HealthLiteracyContentModel/HealthLiteracyContentResponseModel.dart';
import 'package:taurus/Provider/HealthLiteracyContentProvider/HealthLiteracyContentProvider.dart';
import 'package:taurus/Screen/HealthLiteracyScreen/HealthLiteracyContentViewUI.dart';
import 'package:taurus/Utils/HelperFunction/HelperFunction.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

import '../../Components/AppNetworkImage/AppNetworkImage.dart';
import '../../Utils/Constants/ColorConstants.dart';

class HealthLiteracyListViewUI extends StatefulWidget {
  const HealthLiteracyListViewUI({super.key});

  @override
  State<HealthLiteracyListViewUI> createState() => _HealthLiteracyListViewUIState();
}

class _HealthLiteracyListViewUIState extends State<HealthLiteracyListViewUI> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.sizeOf(context);
    return Consumer<HealthLiteracyContentProvider>(builder: (context, healthLiteracyProvider, child) {
      var healthLiteracyList = healthLiteracyProvider.healthLiteracyContentResponse?.data?.toList() ?? [];
      return Padding(
          padding: EdgeInsets.only(top: 20.sp),
          child: healthLiteracyList.isNotEmpty
              ? ListView.builder(
                  itemCount: healthLiteracyList.length,
                  itemBuilder: (context, index) {
                    var healthLiteracyData = healthLiteracyList[index];
                    return InkWell(
                      onTap: () {
                        Navigator.of(context).push(
                          CupertinoPageRoute(builder: (context) {
                            return HealthLiteracyContentViewUI(
                              fileType: healthLiteracyData.file?.type,
                              fileUrl: healthLiteracyData.file?.path,
                            );
                          }),
                        );
                      },
                      child: Container(
                        width: size.width,
                        margin: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.5.sp),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 136.w,
                              height: 98.sp,
                              clipBehavior: Clip.antiAlias,
                              decoration: BoxDecoration(
                                  color: ColorConstants.whiteColor,
                                  borderRadius: BorderRadius.circular(2.r),
                                  // border: Border.all(color: ColorConstants.blackColor.withOpacity(0.01)),
                                  boxShadow: [
                                    BoxShadow(
                                        color: ColorConstants.blackColor.withOpacity(0.26),
                                        offset: Offset(0, -1),
                                        blurRadius: 20)
                                  ]),
                              child: healthLiteracyData.file != null
                                  ? _buildImage(healthLiteracyData!.file!.type!, healthLiteracyData)
                                  : Icon(CupertinoIcons.photo),
                            ),
                            SizedBox(width: 8.w),
                            Expanded(
                              child: Column(
                                // mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  StaticLocalizedText(
                                    healthLiteracyData.title ?? '',
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w500,
                                    fontColor: ColorConstants.appPrimaryColor,
                                  ),
                                  SizedBox(
                                    height: 5.sp,
                                  ),
                                  StaticLocalizedText(
                                    HelperFunction().formatDate(healthLiteracyData.createdAt!),
                                    fontSize: 10.sp,
                                    fontWeight: FontWeight.w300,
                                  ),
                                  SizedBox(
                                    height: 5.sp,
                                  ),
                                  StaticLocalizedText(
                                    healthLiteracyData.desc ?? '',
                                    fontSize: 10.sp,
                                    fontWeight: FontWeight.w300,
                                    fontColor: ColorConstants.lightGray,
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 10,
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    );
                  })
              : Center(
                  child: StaticLocalizedText(
                    "No content",
                    fontSize: 14.sp,
                    fontColor: ColorConstants.lightGray,
                  ),
                ));
    });
  }

  Widget _buildImage(String fileType, HealthLiteracyContentData? healthLiteracyData) {
    final GlobalKey<SfPdfViewerState> _pdfViewerKey = GlobalKey();
    if (fileType.contains('image')) {
      return Stack(
        children: [
          appNetworkImage(healthLiteracyData?.file?.path, double.infinity, double.infinity, BoxFit.cover),
          Container(
              width: double.infinity,
              height: double.infinity,
              color: Colors.black.withOpacity(0.2),
              child: Icon(
                Icons.image,
                size: 30,
              )),
        ],
      );
    } else if (fileType.contains('pdf')) {
      return Stack(
        alignment: Alignment.center,
        children: [
          SfPdfViewer.network(
            // key: _pdfViewerKey,
            healthLiteracyData!.file!.path!,
            canShowPageLoadingIndicator: false,
            canShowScrollHead: false,
            // initialZoomLevel: 1,
            // onDocumentLoaded: (detail) {
            //   Future.delayed(Duration(seconds: 2), () {
            //     showSheet();
            //   });
            // },
          ),
          Container(
              width: double.infinity,
              height: double.infinity,
              color: Colors.black.withOpacity(0.2),
              child: Icon(
                Icons.picture_as_pdf,
                size: 30,
              )),
        ],
      );
    } else if (fileType.contains('video')) {
      return Stack(
        children: [
          appNetworkImage(
              healthLiteracyData?.file?.thumbnail, double.infinity, double.infinity, BoxFit.cover),
          Container(
              width: double.infinity,
              height: double.infinity,
              color: Colors.black.withOpacity(0.2),
              child: Icon(
                Icons.video_collection_outlined,
                size: 30,
              )),
        ],
      );
    }
    return SizedBox();
  }
}
