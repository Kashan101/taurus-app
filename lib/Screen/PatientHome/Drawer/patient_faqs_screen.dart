import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Provider/FAQProvider/FAQProvider.dart';

import '../../../Components/Text/StaticLocalizeText.dart';
import '../../../Model/AppointmentModel.dart';
import '../../../Utils/Constants/ColorConstants.dart';
import '../../../Utils/Constants/RouteConstants.dart';

class PatientFaqsScreen extends StatefulWidget {
  const PatientFaqsScreen({super.key});

  @override
  State<PatientFaqsScreen> createState() => _PatientFaqsScreenState();
}

class _PatientFaqsScreenState extends State<PatientFaqsScreen> {
  @override
  Widget build(BuildContext context) {
    return Consumer<FAQProvider>(builder: (context, faqProvider, _) {
      var faqData = faqProvider.faqResponseModel?.data;
      return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: StaticLocalizedText(
            "FAQs",
            fontWeight: FontWeight.bold,
            fontColor: ColorConstants.blackColor,
          ),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ListView.builder(
                physics: ClampingScrollPhysics(),
                shrinkWrap: true,
                scrollDirection: Axis.vertical,
                itemCount: faqData?.length,
                itemBuilder: (BuildContext context, int index) => Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.of(context).pushNamedAndRemoveUntil(
                            RouteConstant.doctorKnowledgeDetailsListUI, (route) => true);
                      },
                      child: ExpansionTile(
                        title: StaticLocalizedText(
                          faqData![index].question.toString(),
                          fontWeight: FontWeight.bold,
                          fontColor: ColorConstants.appPrimaryColor,
                        ),
                        children: [
                          Container(
                            color: ColorConstants.overlayLightColor,
                            child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Html(
                                  data: faqData[index].answer,
                                  style: {
                                    "body": Style(
                                        fontWeight: FontWeight.w500,
                                        fontSize: FontSize(13),
                                        margin: Margins.zero,
                                        padding: HtmlPaddings.zero,
                                        textAlign: TextAlign.justify)
                                  },
                                )),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
