import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taurus/Utils/Constants/AssetsConstants.dart';

class DashboardCarousel extends StatelessWidget {
  const DashboardCarousel({super.key});

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
      options: CarouselOptions(height: 200.sp, autoPlay: true, enlargeCenterPage: true),
      items: [
        AssetConstants.bannerImage1,
        AssetConstants.bannerImage2,
        AssetConstants.bannerImage3,
        AssetConstants.bannerImage4
      ].map((i) {
        return Builder(
          builder: (BuildContext context) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8.sp),
                child: Image.asset(
                  i,
                  fit: BoxFit.cover,
                  width: MediaQuery.of(context).size.width,
                ),
              ),
            );
          },
        );
      }).toList(),
    );
  }
}
