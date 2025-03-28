import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taurus/Components/ShowToast/ShowToast.dart';
import 'package:taurus/Service/RatingService/RatingService.dart';

import '../../../Components/Buttons/CustomFillButton.dart';
import '../../../Components/CustomOutlineTextField/CustomOutlineTextField.dart';
import '../../../Components/Text/StaticLocalizeText.dart';
import '../../../Utils/Constants/ColorConstants.dart';
import '../../../Utils/Constants/RouteConstants.dart';

class DoctorFeedbackScreen extends StatefulWidget {
  DoctorFeedbackScreen({this.data});

  var data;

  @override
  State<DoctorFeedbackScreen> createState() => _DoctorFeedbackScreenState();
}

class _DoctorFeedbackScreenState extends State<DoctorFeedbackScreen> {
  TextEditingController commentController = TextEditingController();
  double? selectRating = 5;

  @override
  initState() {
    // title = widget.data["title"];

    // new Future.delayed(Duration.zero, () {
    //   _aashowMyDialog(context);
    // });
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
          "Feedback and suggestion",
          fontWeight: FontWeight.bold,
          fontColor: ColorConstants.blackColor,
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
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
                    CustomOutlineTextFormField(
                      innerPadding: 10.0,
                      controller: commentController,
                      hintText: "write here",
                      keyboardType: TextInputType.name,
                      maxLines: 5,
                      minLines: 3,
                      selectedBorderSideColor: ColorConstants.appDarkPrimaryColor,
                      borderSideColor: ColorConstants.lightGray,
                    ),
                    SizedBox(
                      height: 8.0,
                    ),
                    StaticLocalizedText(
                      "Rating",
                      fontColor: ColorConstants.appPrimaryColor,
                    ),
                    SizedBox(
                      height: 8.0,
                    ),
                    RatingBar.builder(
                      initialRating: 5,
                      minRating: 1,
                      direction: Axis.horizontal,
                      allowHalfRating: true,
                      itemCount: 5,
                      itemSize: 28.sp,
                      itemPadding: EdgeInsets.only(right: 8.0),
                      itemBuilder: (context, _) => Icon(
                        Icons.star_rate,
                        color: Colors.amber,
                      ),
                      onRatingUpdate: (rating) {
                        selectRating = rating;
                      },
                    ),
                    SizedBox(
                      height: 8.0,
                    ),
                  ],
                ),
              ),
            ),
            CustomFilledButton(
              title: "Submit",
              btnColor: ColorConstants.appPrimaryColor,
              fontWeight: FontWeight.w700,
              onPressed: () {
                if (selectRating != null) {
                  RatingService()
                      .callRatingService(context,
                          doctorId: widget.data["doctorId"],
                          rating: "$selectRating",
                          comment: commentController.text)
                      .then((response) {
                    if (response.responseData!.success == true) {
                    } else {
                      ShowToast().showToast(context, response.responseData?.error, error: true);
                    }
                  });
                }
              },
            )
          ],
        ),
      ),
    );
  }
}
