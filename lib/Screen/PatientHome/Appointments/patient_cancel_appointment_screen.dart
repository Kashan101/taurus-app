import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:radio_group_v2/radio_group_v2.dart';
import 'package:taurus/Components/AppLoader/ShowLoaderLayer.dart';
import 'package:taurus/Components/CustomAppBarWidget/CustomAppBarWidget.dart';
import 'package:taurus/Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import 'package:taurus/Components/ShowToast/ShowToast.dart';
import 'package:taurus/Model/AppointmentModel/BookAppointmentRequestModel.dart';
import 'package:taurus/Provider/LoadingProvider/LoadingProvider.dart';
import 'package:taurus/Service/AppointmentService/BookAppointmentService.dart';
import 'package:taurus/Utils/HelperFunction/AppointmentStatus.dart';

import '../../../Components/Buttons/CustomFillButton.dart';
import '../../../Components/CustomOutlineTextField/CustomOutlineTextField.dart';
import '../../../Components/Text/StaticLocalizeText.dart';
import '../../../Service/AppointmentService/AppointmentService.dart';
import '../../../Utils/Constants/ColorConstants.dart';
import '../../../Utils/Constants/RouteConstants.dart';

class PatientCancelAppointmentScreen extends StatefulWidget {
  PatientCancelAppointmentScreen({this.data});

  var data;

  @override
  State<PatientCancelAppointmentScreen> createState() => _PatientCancelAppointmentScreenState();
}

class _PatientCancelAppointmentScreenState extends State<PatientCancelAppointmentScreen> {
  @override
  initState() {
    super.initState();
  }

  RadioGroupController myController = RadioGroupController();
  TextEditingController commentController = TextEditingController();
  var formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Consumer<LoadingProvider>(builder: (context, loadingProvider, _) {
      return CustomBackgroundLayer(
        child: Form(
          key: formKey,
          child: Scaffold(
            backgroundColor: Colors.transparent,
            appBar: CustomAppBarWidget(
              title: 'Cancel',
              showBackButton: true,
            ),
            body: ShowLoaderLayer(
              startLoading: loadingProvider.isLoading,
              child: Padding(
                padding: EdgeInsets.all(25),
                child: Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            StaticLocalizedText(
                              "Please select the reason of cancellations",
                              maxLines: 2,
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w400,
                            ),
                            SizedBox(
                              height: 23.sp,
                            ),
                            RadioGroup(
                              controller: myController,
                              values: const ["Schedule Change", "Unexpected Work", "Travel Delays", "Other"],
                              indexOfDefault: 0,
                              decoration: RadioGroupDecoration(
                                  spacing: 12.sp,
                                  labelStyle: TextStyle(
                                      fontSize: 13.sp,
                                      fontWeight: FontWeight.w400,
                                      color: ColorConstants.lightGray),
                                  activeColor: ColorConstants.appPrimaryColor),
                            ),
                            SizedBox(
                              height: 21.sp,
                            ),
                            CustomOutlineTextFormField(
                              controller: commentController,
                              innerPadding: 10.0,
                              maxLines: 5,
                              minLines: 3,
                              borderRadius: 12.r,
                              hintText: "Enter reason",
                              hintStyle: TextStyle(fontSize: 12.sp),
                              borderSideColor: ColorConstants.lightGray,
                              keyboardType: TextInputType.name,
                              validator: (value) => value!.isNotEmpty ? null : 'Enter reason',
                            ),
                          ],
                        ),
                      ),
                    ),
                    CustomFilledButton(
                      width: 283.w,
                      height: 39.sp,
                      borderRadius: BorderRadius.circular(12.r),
                      title: "Cancel Appointment",
                      btnColor: ColorConstants.appPrimaryColor,
                      fontWeight: FontWeight.w700,
                      onPressed: () {
                        if (myController.value.toString().toLowerCase() == "other" &&
                            formKey.currentState!.validate()) {
                          cancelAppointment();
                        } else if (myController.value.toString().toLowerCase() != "other") {
                          cancelAppointment();
                        }
                      },
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    });
  }

  cancelAppointment() async {
    BookAppointmentRequestModel requestModel = BookAppointmentRequestModel(
        appointmentId: widget.data["appointmentId"],
        reason: myController.value.toString().toLowerCase() == "other"
            ? commentController.text
            : myController.value.toString(),
        status: AppointmentStatus.Cancelled.name);

    try {
      var response = await AppointmentService().bookOrCancelAppointment(context, requestModel.toJson());
      if (response.responseData != null && response.responseData!.success!) {
        // ShowToast().showToast(context, 'You booked an Appointment Successfully');
        Navigator.pop(context, true);
      } else {
        ShowToast().showToast(context, 'Something went wrong', error: true);
      }
    } catch (e) {
      ShowToast().showToast(context, 'Something went wrong', error: true);
    } finally {
      // setBooking = false;
    }
  }
}
