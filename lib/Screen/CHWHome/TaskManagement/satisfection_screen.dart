import 'package:flutter/material.dart';

import '../../../Components/Buttons/CustomFillButton.dart';
import '../../../Components/Text/StaticLocalizeText.dart';
import '../../../Utils/Constants/ColorConstants.dart';
import '../../../Utils/Constants/RouteConstants.dart';

class SatisfectionScreen extends StatefulWidget {
  const SatisfectionScreen({super.key, required this.title});

  final Object title;

  @override
  State<SatisfectionScreen> createState() => _SatisfectionScreenState();
}

class _SatisfectionScreenState extends State<SatisfectionScreen> {
  late final Object title;

  @override
  initState() {
    this.title = widget.title;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: StaticLocalizedText(
          "Physician Satisfaction Surveys",
          fontWeight: FontWeight.bold,
          fontColor: ColorConstants.blackColor,
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(8.0, 0.0, 8.0, 8.0),
                child: StaticLocalizedText(
                  "Duration : 12 Oct - 20 Oct",
                  fontColor: ColorConstants.appRedColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(8.0, 0.0, 8.0, 8.0),
                child: StaticLocalizedText(
                  "District  : Lahore",
                  fontColor: ColorConstants.appPrimaryColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(8.0, 0.0, 8.0, 8.0),
                child: StaticLocalizedText(
                  "Make sure that you fill this form within the time duration. Feedback on the flexibility and extent of customization available to administrators, such as the ability to create and manage user accounts, customize task workflows, and set permissions and access levels.",
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: CustomFilledButton(
                  title: "Survey Form",
                  textColor: ColorConstants.whiteColor,
                  btnColor: ColorConstants.appLightPrimaryColor,
                  fontWeight: FontWeight.w700,
                  onPressed: () {
                    Navigator.of(context).pushNamedAndRemoveUntil(RouteConstant.doctorFaqsUI, (route) => true,
                        arguments: title);
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
