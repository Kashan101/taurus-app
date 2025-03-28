import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:taurus/Utils/HelperFunction/HelperFunction.dart';

import '../../Utils/Constants/AppIcons.dart';
import '../../Utils/Constants/AssetsConstants.dart';
import '../../Utils/Constants/ColorConstants.dart';
import '../BottomSheet/CustomBottomSheet.dart';
import '../Buttons/CustomCircleButton.dart';
import '../Text/StaticLocalizeText.dart';
import '../TextStyle/TextStyle.dart';
import 'package:path/path.dart';

class CustomImagePicker {
  imagePickerBottomSheet(BuildContext context, {Function()? onGalleryTap, Function()? onCameraTap}) {
    Size size = MediaQuery.of(context).size;
    return CustomBottomSheet().customBottomSheet(
        context,
        Container(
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
                      onTap: onCameraTap,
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
                      onTap: onGalleryTap,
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
        ));
  }

  Future<PickedImage?> imagePicker(
    BuildContext context,
    ImageSource source,
  ) async {
    ImagePicker picker = ImagePicker();
    try {
      final pickedFile = await picker.pickImage(
        source: source,
      );
      if (pickedFile != null) {
        var compressedFile = await HelperFunction().compressImage(File(pickedFile.path));
        var userImage = File(compressedFile.path);
        var imageType = compressedFile.path.split(".").last;
        List<int> imageBytes = userImage.readAsBytesSync(); //convert to bytes
        var imageInBase64 = base64Encode(imageBytes); //convert bytes to base64 string
        print(imageInBase64);
        print(imageType);
        // Return the picked image data
        return PickedImage(
            userImage: userImage,
            imageType: imageType,
            imageInBase64: imageInBase64,
            fileName: basename(compressedFile.path));
      } else {
        return null;
      }
    } catch (e) {
      // Handle exceptions
      if (e is PlatformException) {
        print('Error: $e');
      }
      return null;
    }
  }
}

class PickedImage {
  final File? userImage;
  final String? imageType;
  final String? imageInBase64;
  final String? fileName;

  PickedImage({this.userImage, this.imageType, this.imageInBase64, this.fileName});
}
