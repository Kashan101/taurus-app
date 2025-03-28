import 'package:flutter/material.dart';
import 'package:taurus/Components/Text/StaticLocalizeText.dart';
import 'package:taurus/Utils/Constants/AssetsConstants.dart';
import 'package:taurus/Utils/Constants/ColorConstants.dart';

class SocialButtons extends StatelessWidget {
  const SocialButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            color: Colors.white,
            shadowColor: Colors.white,
            elevation: 2.0,
            // will 4.sp
            child: InkWell(
              onTap: () {},
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 8.0,
                      backgroundImage: AssetImage(AssetConstants().googleImage),
                      backgroundColor: ColorConstants.whiteColor,
                    ),
                    SizedBox(
                      width: 8.0,
                    ),
                    StaticLocalizedText(
                      "Google",
                      fontWeight: FontWeight.w300,
                      fontColor: ColorConstants.lightGray,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        SizedBox(
          width: 10,
        ),
        Expanded(
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            color: Colors.white,
            shadowColor: Colors.white,
            elevation: 2.0,
            // will 4.sp
            child: InkWell(
              onTap: () {},
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.all(Radius.circular(3)),
                      child: Image.asset(
                        AssetConstants().facebookImage,
                        height: 16,
                        width: 16,
                      ),
                    ),
                    SizedBox(
                      width: 8.0,
                    ),
                    StaticLocalizedText(
                      "Facebook",
                      fontWeight: FontWeight.w300,
                      fontColor: ColorConstants.lightGray,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
