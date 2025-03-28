import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:pinch_zoom/pinch_zoom.dart';
import 'package:taurus/Components/AppNetworkImage/AppNetworkImage.dart';
import 'package:taurus/Components/Text/StaticLocalizeText.dart';
import 'package:taurus/Utils/Constants/ColorConstants.dart';
import 'package:taurus/Utils/VideoController/video_controller.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class HealthLiteracyContentViewUI extends StatefulWidget {
  final String? fileUrl;
  final String? fileType;

  const HealthLiteracyContentViewUI({super.key, this.fileUrl, this.fileType});

  @override
  State<HealthLiteracyContentViewUI> createState() => _HealthLiteracyContentViewUIState();
}

class _HealthLiteracyContentViewUIState extends State<HealthLiteracyContentViewUI> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.sizeOf(context);

    return Scaffold(
      backgroundColor: ColorConstants.blackColor,
      body: Container(
          child: widget.fileType!.contains('image')
              ? PinchZoom(child: appNetworkImage(widget.fileUrl, size.width, double.infinity, BoxFit.contain))
              : widget.fileType!.contains('pdf')
                  ? SfPdfViewer.network(
                      // key: _pdfViewerKey,
                      widget.fileUrl!,
                      canShowPageLoadingIndicator: false,
                    )
                  : widget.fileType!.contains('video')
                      ? CustomVideoController(videoUrl: widget.fileUrl!)
                      : Center(
                          child: StaticLocalizedText(
                            'invalid content type',
                            fontColor: ColorConstants.whiteColor,
                          ),
                        )),
    );
  }
}
