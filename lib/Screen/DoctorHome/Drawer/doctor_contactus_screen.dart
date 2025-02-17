import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:url_launcher/link.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../Components/Buttons/CustomFillButton.dart';
import '../../../Components/Text/StaticLocalizeText.dart';
import '../../../Utils/Constants/AssetsConstants.dart';
import '../../../Utils/Constants/ColorConstants.dart';

class DoctorContactUsScreen extends StatefulWidget {
  const DoctorContactUsScreen({super.key});

  @override
  State<DoctorContactUsScreen> createState() => _DoctorContactUsScreenState();
}

class _DoctorContactUsScreenState extends State<DoctorContactUsScreen> {
  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    await launchUrl(launchUri);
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
          "Contact Us",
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
                  "Details",
                  fontColor: ColorConstants.appPrimaryColor,
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(8.0, 0.0, 8.0, 8.0),
                child: InkWell(
                  onLongPress: () async {
                    await Clipboard.setData(ClipboardData(text: "support@doctorhunt.com"));
                    Fluttertoast.showToast(
                        msg: "Email copied to clipboard!",
                        toastLength: Toast.LENGTH_SHORT,
                        gravity: ToastGravity.BOTTOM,
                        timeInSecForIosWeb: 1,
                        backgroundColor: Colors.green,
                        textColor: Colors.white,
                        fontSize: 16.0);
                  },
                  child: StaticLocalizedText(
                    "support@doctorhunt.com",
                  ),
                ),
              ),
              SizedBox(
                height: 8.0,
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(8.0, 0.0, 8.0, 8.0),
                child: StaticLocalizedText(
                  "Contact",
                  fontColor: ColorConstants.appPrimaryColor,
                ),
              ),
              CustomFilledButton(
                title: "Request a call",
                buttonIcon: Icons.call,
                btnColor: ColorConstants.whiteColor,
                buttonIconColor: ColorConstants.appDarkPrimaryColor,
                textColor: ColorConstants.appDarkPrimaryColor,
                fontWeight: FontWeight.w700,
                onPressed: () {
                  _makePhoneCall("03057777924");
                },
              ),
              SizedBox(
                height: 8.0,
              ),
              StaticLocalizedText(
                "Social Media",
                fontColor: ColorConstants.appPrimaryColor,
              ),
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(0.0, 8.0, 8.0, 8.0),
                    child: Link(
                      uri: Uri.parse(
                          'https://pub.dev/documentation/url_launcher/latest/link/link-library.html'),
                      target: LinkTarget.blank,
                      builder: (BuildContext ctx, FollowLink? openLink) {
                        return InkWell(
                          onTap: openLink,
                          child: CircleAvatar(
                            radius: 12.0,
                            backgroundImage: AssetImage(AssetConstants().twitter),
                            backgroundColor: ColorConstants.whiteColor,
                          ),
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Link(
                      uri: Uri.parse(
                          'https://pub.dev/documentation/url_launcher/latest/link/link-library.html'),
                      target: LinkTarget.blank,
                      builder: (BuildContext ctx, FollowLink? openLink) {
                        return InkWell(
                          onTap: openLink,
                          child: CircleAvatar(
                            radius: 12.0,
                            backgroundImage: AssetImage(AssetConstants().facebook),
                            backgroundColor: ColorConstants.whiteColor,
                          ),
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Link(
                      uri: Uri.parse(
                          'https://pub.dev/documentation/url_launcher/latest/link/link-library.html'),
                      target: LinkTarget.blank,
                      builder: (BuildContext ctx, FollowLink? openLink) {
                        return InkWell(
                          onTap: openLink,
                          child: CircleAvatar(
                            radius: 12.0,
                            backgroundImage: AssetImage(AssetConstants().instagram),
                            backgroundColor: ColorConstants.whiteColor,
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
