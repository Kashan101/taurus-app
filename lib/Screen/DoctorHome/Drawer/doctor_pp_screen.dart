import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Provider/TermsAndConditionsProvider/TermsAndConditionsProvider.dart';
import 'package:taurus/Service/TermsAndConditionService/TermsAndConditionService.dart';

import '../../../Components/Text/StaticLocalizeText.dart';
import '../../../Utils/Constants/ColorConstants.dart';

class DoctorPPScreen extends StatefulWidget {
  @override
  State<DoctorPPScreen> createState() => _DoctorPPScreenState();
}

class _DoctorPPScreenState extends State<DoctorPPScreen> {
  @override
  Widget build(BuildContext context) {
    return Consumer<TermsAndConditionsProvider>(builder: (context, termsAndConditionsProvider, _) {
      var privacyPolicyData;
      var privacyPolicy = termsAndConditionsProvider.termsAndConditionsResponseModel?.data;
      privacyPolicy?.forEach((e) {
        privacyPolicyData = e.value;
      });
      return Scaffold(
          appBar: AppBar(
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: Colors.black),
              onPressed: () => Navigator.of(context).pop(),
            ),
            title: StaticLocalizedText(
              "Privacy Policy",
              fontWeight: FontWeight.bold,
              fontColor: ColorConstants.blackColor,
            ),
            centerTitle: true,
          ),
          body: SingleChildScrollView(
              child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Html(
              data: privacyPolicyData,
              style: {
                "body": Style(
                    padding: HtmlPaddings.zero,
                    margin: Margins.zero,
                    textAlign: TextAlign.justify,
                    fontSize: FontSize(13),
                    fontWeight: FontWeight.w500)
              },
            ),
          )
              // Placeholder()
              //     InAppWebView(
              //   initialUrlRequest:
              //       URLRequest(url: Uri.parse("https://www.youtube.com/")),
              //   onWebViewCreated: (InAppWebViewController controller) {
              //     setState(() {});
              //   },
              // ),
              ));
    });
  }
}
