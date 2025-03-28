import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/BottomSheet/CustomBottomSheet.dart';
import 'package:taurus/Components/Buttons/CustomCircleButton.dart';
import 'package:taurus/Components/Text/StaticLocalizeText.dart';
import 'package:taurus/Components/TextStyle/TextStyle.dart';
import 'package:taurus/Provider/UserProfileProvider/UserProfileProvider.dart';
import 'package:taurus/Utils/Constants/AppIcons.dart';
import 'package:taurus/Utils/Constants/AssetsConstants.dart';
import 'package:taurus/Utils/Constants/ColorConstants.dart';

class ImagePickerBottomSheet {
  imagePickerBottomSheet(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return CustomBottomSheet().customBottomSheet(context,
        Consumer<UserProfileProvider>(builder: (context, userProfileProvider, _) {
      return Container(
        height: size.height * 0.25,
        padding: EdgeInsets.symmetric(horizontal: 15.sp, vertical: 15.sp),
        decoration: BoxDecoration(
            color: ColorConstants.whiteColor,
            borderRadius:
                BorderRadius.only(topRight: Radius.circular(32.sp), topLeft: Radius.circular(32.sp))),
        child: Column(
          children: [
            Container(
              height: 40.sp,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    height: 4.sp,
                    width: 65.sp,
                    decoration: BoxDecoration(
                        color: ColorConstants.lightGray.withOpacity(0.2),
                        borderRadius: BorderRadius.all(Radius.circular(5.sp))),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      StaticLocalizedText(
                        "Select Any",
                        textAlign: TextAlign.center,
                        style: AppTextStyle().mediumText().copyWith(fontSize: 18.sp),
                      ),
                      CustomCircleIconButton(
                        onTap: () => Navigator.of(context).pop(),
                        height: 25.sp,
                        width: 25.sp,
                        boxColor: ColorConstants.lightGray.withOpacity(0.2),
                        icon: AppIcons.close,
                        iconColor: ColorConstants.lightGray,
                        setIconSize: 16.sp,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 8.sp,
            ),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  InkWell(
                    onTap: () => userProfileProvider.imagePicker(context, ImageSource.camera),
                    child: Row(
                      children: [
                        CustomCircleIconButton(
                          boxColor: ColorConstants.appPrimaryColor.withOpacity(0.2),
                          padding: EdgeInsets.all(7.sp),
                          iconImage: Image.asset(
                            AssetConstants.cameraIcon,
                            color: ColorConstants.appPrimaryColor,
                          ),
                        ),
                        SizedBox(
                          width: 15.sp,
                        ),
                        StaticLocalizedText(
                          "Camera",
                          textAlign: TextAlign.start,
                          style: AppTextStyle().mediumText().copyWith(fontSize: 18.sp),
                        ),
                      ],
                    ),
                  ),
                  InkWell(
                    onTap: () => userProfileProvider.imagePicker(context, ImageSource.gallery),
                    child: Row(
                      children: [
                        CustomCircleIconButton(
                          boxColor: ColorConstants.appPrimaryColor.withOpacity(0.2),
                          padding: EdgeInsets.all(7.sp),
                          iconImage: Image.asset(
                            AssetConstants.galleryIcon,
                            color: ColorConstants.appPrimaryColor,
                          ),
                        ),
                        SizedBox(
                          width: 15.sp,
                        ),
                        StaticLocalizedText(
                          "Gallery",
                          textAlign: TextAlign.start,
                          style: AppTextStyle().mediumText().copyWith(fontSize: 18.sp),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }));
  }
}
