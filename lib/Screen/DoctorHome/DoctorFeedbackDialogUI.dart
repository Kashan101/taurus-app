import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taurus/Components/CustomOutlineTextField/customTextArea.dart';
import 'package:taurus/Components/Text/StaticLocalizeText.dart';
import 'package:taurus/Utils/Constants/ColorConstants.dart';
import '../../Components/Buttons/CustomFillButton.dart';
import '../../Components/ShowToast/ShowToast.dart';
import '../../Service/RatingService/RatingService.dart';

class DoctorFeedbackDialogUI extends StatefulWidget {
  final int? doctorId;

  const DoctorFeedbackDialogUI({super.key, this.doctorId});

  @override
  State<DoctorFeedbackDialogUI> createState() => _DoctorFeedbackDialogUIState();
}

class _DoctorFeedbackDialogUIState extends State<DoctorFeedbackDialogUI> {
  TextEditingController commentController = TextEditingController();
  double? selectRating = 0;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Container(
        width: 335.w,
        height: 450.sp,
        decoration:
            BoxDecoration(color: ColorConstants.whiteColor, borderRadius: BorderRadius.circular(16.r)),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 39.sp),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                  child: StaticLocalizedText(
                'Doctor Feedback',
                fontSize: 24.sp,
                fontWeight: FontWeight.w500,
              )),
              SizedBox(
                height: 32.sp,
              ),
              CustomTextArea(
                hintText: 'write here',
                controller: commentController,
                height: 134.sp,
              ),
              SizedBox(
                height: 17.sp,
              ),
              StaticLocalizedText(
                "Rate",
                fontSize: 19.sp,
                fontWeight: FontWeight.w500,
              ),
              SizedBox(
                height: 12.sp,
              ),
              RatingBar.builder(
                initialRating: 0,
                minRating: 1,
                direction: Axis.horizontal,
                allowHalfRating: true,
                itemCount: 5,
                itemSize: 38.sp,
                itemPadding: EdgeInsets.only(right: 8.0),
                itemBuilder: (context, _) => const Icon(
                  Icons.star_rounded,
                  color: Colors.amber,
                ),
                onRatingUpdate: (rating) {
                  selectRating = rating;
                },
              ),
              SizedBox(
                height: 28.sp,
              ),
              CustomFilledButton(
                title: "Done",
                fontSize: 18.sp,
                btnColor: ColorConstants.appPrimaryColor,
                fontWeight: FontWeight.w500,
                onPressed: () {
                  if (selectRating != null) {
                    RatingService()
                        .callRatingService(context,
                            doctorId: widget.doctorId,
                            rating: "$selectRating",
                            comment: commentController.text.trim())
                        .then((response) {
                      if (response.responseData!.success == true) {
                        ShowToast().showToast(
                          context,
                          response.responseData?.data,
                        );
                        Navigator.pop(context);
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
      ),
    );
  }
}
