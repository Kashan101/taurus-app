import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Provider/TermsAndConditionsProvider/TermsAndConditionsProvider.dart';

import '../../../Components/Text/StaticLocalizeText.dart';
import '../../../Utils/Constants/ColorConstants.dart';

class DoctorTAndCScreen extends StatefulWidget {
  const DoctorTAndCScreen({super.key});

  @override
  State<DoctorTAndCScreen> createState() => _DoctorTAndCScreenState();
}

class _DoctorTAndCScreenState extends State<DoctorTAndCScreen> {
  @override
  Widget build(BuildContext context) {
    return Consumer<TermsAndConditionsProvider>(builder: (context, termsAndConditionsProvider, _) {
      var termsData = termsAndConditionsProvider.termsAndConditionsResponseModel?.data;
      var terms;
      termsData?.forEach((e) {
        terms = e.value;
      });
      return Scaffold(
          appBar: AppBar(
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: Colors.black),
              onPressed: () => Navigator.of(context).pop(),
            ),
            title: StaticLocalizedText(
              "Terms and Conditions",
              fontWeight: FontWeight.bold,
              fontColor: ColorConstants.blackColor,
            ),
            centerTitle: true,
          ),
          body: SingleChildScrollView(
              child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Html(
              data: terms,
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
