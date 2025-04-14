import 'dart:developer';

import 'package:chips_choice/chips_choice.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_stripe/flutter_stripe.dart' as stripe;
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/Buttons/CustomFillButton.dart';
import 'package:taurus/Components/TableCalenderWidget/CustomTableCalenderWidget.dart';
import 'package:taurus/Model/AppointmentModel/AppointmentResponseModel.dart';
import 'package:taurus/Provider/DoctorProvider/DoctorProvider.dart';
import 'package:taurus/Provider/HouseholdProvider/houselholdProvider.dart';
import 'package:taurus/Provider/PatientsProvider/PatientsProvider.dart';
import 'package:taurus/Provider/UserProfileProvider/UserProfileProvider.dart';
import 'package:taurus/Service/PaymentService/PaymentService.dart';
import 'package:taurus/Utils/globalvariables.dart';

import '../../../Components/AppNetworkImage/AppNetworkImage.dart';
import '../../../Components/CustomOutlineTextField/SearchDropdownTextField.dart';
import '../../../Components/ShowToast/ShowToast.dart';
import '../../../Components/Text/StaticLocalizeText.dart';
import '../../../Model/DoctorModel/DoctorDataResponseModel.dart' as ddr;
import '../../../Provider/AppointmentProvider/AppointmentProvider.dart';
import '../../../Service/AppointmentService/AppointmentService.dart';
import '../../../Utils/Constants/ColorConstants.dart';
import '../../../Utils/HelperFunction/AppointmentStatus.dart';
import '../../../Utils/HelperFunction/HelperFunction.dart';

class BookAvailableDoctorViewUI extends StatefulWidget {
  final int? doctorId;

  const BookAvailableDoctorViewUI({super.key, this.doctorId});

  @override
  State<BookAvailableDoctorViewUI> createState() => _BookAvailableDoctorViewUIState();
}

class _BookAvailableDoctorViewUIState extends State<BookAvailableDoctorViewUI> {
  DateTime? _selectedDay;
  DateTime? _focusedDay;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    // TODO: implement initState
    _focusedDay = DateTime.now();
    fetchAppointments();
    super.initState();
  }

  fetchAppointments() async {
    var formattedDate = HelperFunction().changeDateTimeFormat("dd MMM yyyy", "${DateTime.now()}");
    await AppointmentService().getAppointments(context,
        prams: "?doctor_id=${widget.doctorId}&date=$formattedDate", getAppointmentSlots: true);
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.sizeOf(context);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.sp),
      child: Consumer5<HouseholdProvider, PatientsProvider, DoctorProvider, AppointmentProvider,
              UserProfileProvider>(
          builder: (context, householdProvider, patientsProvider, doctorProvider, appointmentProvider,
              userProfileProvider, child) {
        ddr.DoctorData? doctorData =
            doctorProvider.doctorDataResponse?.data?.where((element) => element.id == widget.doctorId).first;
        return Form(
          key: _formKey,
          child: ListView(
            children: [
              userType == 'user'
                  ? SizedBox()
                  : SearchDropDown(
                      selectedItem: householdProvider.household,
                      hintText: 'House Hold*',
                      onChange: (dynamic value) {
                        householdProvider.setHousehold = value;
                        print("HouseHold:: ${householdProvider.household}");
                        patientsProvider.setPatientId = -1;
                      },
                      validator: (value) => value != null ? null : 'Please select HouseHold',
                      items: householdProvider.setHouseHoldList()),
              SizedBox(
                height: 12.sp,
              ),
              userType == 'user'
                  ? SearchDropDown(
                      selectedItem: patientsProvider.selectedFamilyMemberId != -1
                          ? userProfileProvider.userFamilyMembersResponse?.data
                              ?.firstWhere((element) => element.id == patientsProvider.selectedFamilyMemberId)
                              .fullName
                          : null,
                      hintText: 'Select Family Member*',
                      onChange: (dynamic value) {
                        var familyMemberId = userProfileProvider.userFamilyMembersResponse?.data
                            ?.firstWhere((element) => element.fullName == value)
                            .id;
                        patientsProvider.setFamilyMemberId = familyMemberId!;
                        // print("HouseHold:: ${householdProvider.household}");
                      },
                      // validator: (value) => value != null ? null : 'Please select patient',
                      items: userProfileProvider.userFamilyMembersResponse!.data!
                          .map((e) => e.fullName)
                          .toList(),
                    )
                  : SearchDropDown(
                      enabled: householdProvider.household != null ? true : false,
                      helperText: householdProvider.household == null ? 'Select Household to enable' : null,
                      selectedItem: patientsProvider.selectedPatientName,
                      hintText: 'Patient name*',
                      onChange: (dynamic value) {
                        var patientId = patientsProvider.filteredPatientsList
                            .firstWhere((element) => element.fullName == value)
                            .id;
                        patientsProvider.setPatientId = patientId!;
                        // print("HouseHold:: ${householdProvider.household}");
                      },
                      validator: (value) => value != null ? null : 'Please select patient',
                      items: patientsProvider.filteredPatientsList
                          .where((element) =>
                              element.houseNo == (householdProvider.household ?? element.houseNo))
                          .map((e) => e.fullName)
                          .toList(),
                    ),
              SizedBox(
                height: 12.sp,
              ),
              _buildDoctorProfileCard(doctorData),
              SizedBox(
                height: 12.sp,
              ),
              _buildDateAndTimeSection(doctorData, appointmentProvider),
              SizedBox(
                height: 12.sp,
              ),
              _paymentForm(appointmentProvider),
              SizedBox(
                height: 24.sp,
              ),
              appointmentProvider.isBooking
                  ? const CupertinoActivityIndicator(
                      color: ColorConstants.blackColor,
                    )
                  : CustomFilledButton(
                      width: size.width,
                      height: 54.sp,
                      btnColor: ColorConstants.appPrimaryColor,
                      borderRadius: BorderRadius.circular(10.r),
                      title: 'Book Now',
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          if (appointmentProvider.selectedAppointmentId != null) {
                            appointmentProvider.setBooking = true;
                            _generateToken(doctorData, appointmentProvider, userProfileProvider)
                                .then((value) {
                              appointmentProvider.setBooking = false;

                              if (value) {
                                var patientId = userType == 'user'
                                    ? patientsProvider.selectedFamilyMemberId != -1
                                        ? patientsProvider.selectedFamilyMemberId
                                        : userProfileId!
                                    : patientsProvider.selectedPatientId!;

                                userType == 'user' || !appointmentProvider.isFromVisit
                                    ? appointmentProvider.bookAppointment(context,
                                        doctorId: widget.doctorId!,
                                        patientId: patientId!,
                                        status: AppointmentStatus.Booked.name)
                                    : appointmentProvider.bookAppointmentWithVisit(context,
                                        doctorId: widget.doctorId!,
                                        patientId: patientId!,
                                        status: AppointmentStatus.Booked.name);
                              }
                            });
                          } else {
                            ShowToast().showToast(context, "Please select appointment time", error: true);
                          }
                        }
                      },
                    )
            ],
          ),
        );
      }),
    );
  }

  Widget _buildDoctorProfileCard(ddr.DoctorData? doctorData) {
    return Column(
      children: [
        Card(
          semanticContainer: true,
          clipBehavior: Clip.antiAliasWithSaveLayer,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          color: Colors.white,
          shadowColor: Colors.white,
          elevation: 5,
          surfaceTintColor: ColorConstants.whiteColor,
          child: Padding(
            padding: EdgeInsets.fromLTRB(16.w, 29.sp, 0.w, 16.sp),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 92.w,
                  height: 87.sp,
                  clipBehavior: Clip.antiAliasWithSaveLayer,
                  decoration: BoxDecoration(
                    color: ColorConstants.whiteColor,
                    borderRadius: BorderRadius.circular(8.r),
                    border: Border.all(color: ColorConstants.blackColor.withOpacity(0.12)),
                  ),
                  child: appNetworkImage(doctorData?.file?.path, 64.sp, 64.sp, BoxFit.cover),
                ),
                SizedBox(
                  width: 15.w,
                ),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                StaticLocalizedText(
                                  doctorData?.fullName ?? "",
                                  fontWeight: FontWeight.w500,
                                  fontSize: 18.sp,
                                  fontColor: ColorConstants.appPrimaryColor,
                                  maxLines: 2,
                                ),
                                Padding(
                                  padding: EdgeInsets.only(top: 6.sp),
                                  child: StaticLocalizedText(
                                    'Master of Surgery- MS',
                                    fontColor: ColorConstants.appPrimaryColor.withOpacity(0.27),
                                    fontSize: 10.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(top: 4.0),
                                  child: Align(
                                    alignment: Alignment.topLeft,
                                    child: RatingBar.builder(
                                      ignoreGestures: true,
                                      initialRating: double.parse(doctorData!.rating!),
                                      minRating: 0,
                                      direction: Axis.horizontal,
                                      allowHalfRating: true,
                                      itemCount: 5,
                                      itemSize: 12.sp,
                                      itemPadding: EdgeInsets.only(right: 8.0),
                                      itemBuilder: (context, _) => Icon(
                                        Icons.star_rate,
                                        color: Colors.amber,
                                      ),
                                      onRatingUpdate: (rating) {
                                        print(rating);
                                      },
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                      ChipsChoice.single(
                        padding: EdgeInsets.symmetric(horizontal: 0, vertical: 9.sp),
                        wrapped: true,
                        spacing: 7.w,
                        runSpacing: 12.sp,
                        choiceItems: C2Choice.listFrom<String, ddr.Specializations>(
                          source: doctorData.specializations!,
                          value: (i, v) => v.id.toString(),
                          label: (i, v) => v.title!,
                        ),
                        value: true,
                        onChanged: (val) {},
                        choiceBuilder: (context, index) {
                          var specialization = doctorData.specializations?[index];
                          return Container(
                            height: 24.sp,
                            decoration: BoxDecoration(
                                color: ColorConstants.appPrimaryColor.withOpacity(0.06),
                                borderRadius: BorderRadius.circular(7.r),
                                border: Border.all(
                                    color: ColorConstants.appPrimaryColor.withOpacity(0.06), width: 0.5.w)),
                            child: Align(
                              widthFactor: 1,
                              alignment: Alignment.center,
                              child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 13.w),
                                child: StaticLocalizedText(
                                  specialization?.title ?? '',
                                  fontSize: 11.sp,
                                  fontWeight: FontWeight.w300,
                                  fontColor: ColorConstants.appPrimaryColor,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                      // Padding(
                      //   padding: const EdgeInsets.all(2.0),
                      //   child: StaticLocalizedText(
                      //     maxLines: 1,
                      //     "Price: ${doctorData.fee ?? 0}\$",
                      //     fontSize: 11.sp,
                      //     fontWeight: FontWeight.w400,
                      //     overflow: TextOverflow.ellipsis,
                      //     fontColor: ColorConstants.blackColor,
                      //   ),
                      // ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(
          height: 12.sp,
        ),
        Card(
          surfaceTintColor: Colors.transparent,
          semanticContainer: true,
          clipBehavior: Clip.antiAliasWithSaveLayer,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          color: Colors.white,
          shadowColor: Colors.white,
          elevation: 5,

          // margin: EdgeInsets.fromLTRB(0.0, 0.0, 10.0, 0.0),
          child: SizedBox(
            height: 56.sp,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Card(
                  semanticContainer: true,
                  clipBehavior: Clip.antiAliasWithSaveLayer,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  color: ColorConstants.overlayLightColor,
                  shadowColor: Colors.white,
                  elevation: 0,
                  // margin: EdgeInsets.fromLTRB(0.0, 0.0, 10.0, 0.0),
                  child: SizedBox(
                    width: 90.w,
                    height: 46.sp,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        StaticLocalizedText(
                          "0",
                          fontWeight: FontWeight.w500,
                          fontColor: ColorConstants.blackColor,
                          maxLines: 1,
                        ),
                        StaticLocalizedText(
                          "Patient",
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w300,
                          fontColor: ColorConstants.lightGray,
                          maxLines: 1,
                        ),
                      ],
                    ),
                  ),
                ),
                Card(
                  semanticContainer: true,
                  clipBehavior: Clip.antiAliasWithSaveLayer,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  color: ColorConstants.overlayLightColor,
                  shadowColor: Colors.white,
                  elevation: 0,
                  // margin: EdgeInsets.fromLTRB(0.0, 0.0, 10.0, 0.0),
                  child: SizedBox(
                    width: 90.w,
                    height: 46.sp,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        StaticLocalizedText(
                          "${doctorData.ongoingAppointmentsCount ?? 0}",
                          fontWeight: FontWeight.w500,
                          fontColor: ColorConstants.blackColor,
                          maxLines: 1,
                        ),
                        StaticLocalizedText(
                          "Ongoing",
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w300,
                          fontColor: ColorConstants.lightGray,
                          maxLines: 1,
                        ),
                      ],
                    ),
                  ),
                ),
                Card(
                  semanticContainer: true,
                  clipBehavior: Clip.antiAliasWithSaveLayer,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  color: ColorConstants.overlayLightColor,
                  shadowColor: Colors.white,
                  elevation: 0,
                  // margin: EdgeInsets.fromLTRB(0.0, 0.0, 10.0, 0.0),
                  child: SizedBox(
                    width: 90.w,
                    height: 46.sp,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        StaticLocalizedText(
                          "${doctorData.rating}",
                          fontWeight: FontWeight.w500,
                          fontColor: ColorConstants.blackColor,
                          maxLines: 1,
                        ),
                        StaticLocalizedText(
                          "Rating",
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w300,
                          fontColor: ColorConstants.lightGray,
                          maxLines: 1,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDateAndTimeSection(ddr.DoctorData? doctorData, AppointmentProvider appointmentProvider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        StaticLocalizedText(
          'Select Date',
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
        ),
        SizedBox(
          height: 10.sp,
        ),
        CustomTableCalendarWidget(
          focusedDay: _focusedDay!,
          onDaySelected: (selectedDay, focusedDay) {
            setState(() {
              _selectedDay = selectedDay;
              _focusedDay = focusedDay;
            });
            var formattedDate = HelperFunction().changeDateTimeFormat("dd MMM yyyy", "$selectedDay");
            appointmentProvider.setLoading(true);
            AppointmentService()
                .getAppointments(context,
                    prams: "?doctor_id=${doctorData?.id}&date=$formattedDate", getAppointmentSlots: true)
                .then((response) {
              appointmentProvider.setLoading(false);
            });
          },
          selectedDayPredicate: (day) {
            return _selectedDay == day;
          },
        ),
        SizedBox(
          height: 19.sp,
        ),
        StaticLocalizedText(
          'Select Time',
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
        ),
        SizedBox(
          height: 10.sp,
        ),
        appointmentProvider.isLoading
            ? const Center(
                child: Padding(
                padding: EdgeInsets.all(8.0),
                child: CupertinoActivityIndicator(),
              ))
            : appointmentProvider.appointmentSlotsResponse!.isNotEmpty
                ? ChipsChoice.single(
                    padding: EdgeInsets.symmetric(horizontal: 0, vertical: 9.sp),
                    wrapped: true,
                    spacing: 7.w,
                    runSpacing: 12.sp,
                    choiceItems: C2Choice.listFrom<String, AppointmentData>(
                      source: appointmentProvider.appointmentSlotsResponse!,
                      value: (i, v) => v.id.toString(),
                      label: (i, v) => v.sTime!,
                    ),
                    value: true,
                    onChanged: (val) {},
                    choiceBuilder: (context, index) {
                      // TimeOfDay.fromDateTime(DateTime.parse("0000-00-00 $value")
                      var appointmentSlot = appointmentProvider.appointmentSlotsResponse![index];
                      // DateFormat outputFormat = DateFormat('yyyy-mm-dd hh:mm a');
                      // print("date:: ${HelperFunction().formatDate(appointmentSlot.date!)}");
                      // print("endTime:: ${outputFormat.parse('1970-01-01 ${appointmentSlot.eTime!}')}");
                      return InkWell(
                        onTap: checkIfSlotTimeIsValid(appointmentSlot)
                            ? () {
                                if (appointmentSlot.status != AppointmentStatus.Booked.name) {
                                  appointmentProvider.setAppointmentId = appointmentSlot.id;
                                }

                                appointmentProvider.setAppointmentFee(appointmentSlot.totalFee);
                              }
                            : null,
                        child: Container(
                          height: 43.sp,
                          decoration: BoxDecoration(
                              color: checkIfSlotTimeIsValid(appointmentSlot)
                                  ? appointmentSlot.status == AppointmentStatus.Booked.name
                                      ? Colors.red
                                      : Color(0xff6cdc37)
                                  : Colors.grey,
                              borderRadius: BorderRadius.circular(12.r),
                              border: appointmentProvider.selectedAppointmentId == appointmentSlot.id
                                  ? Border.all(color: ColorConstants.appPrimaryColor)
                                  : null),
                          child: Align(
                            widthFactor: 1,
                            alignment: Alignment.center,
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 13.w),
                              child: StaticLocalizedText(
                                appointmentSlot.sTime ?? '',
                                fontSize: 11.sp,
                                fontWeight: FontWeight.w400,
                                fontColor: ColorConstants.whiteColor,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  )
                : Center(
                    child: StaticLocalizedText(
                      'No slots available',
                      fontSize: 14.sp,
                      fontColor: ColorConstants.lightGray,
                    ),
                  ),
      ],
    );
  }

  Widget _paymentForm(AppointmentProvider appointmentProvider) {
    return stripe.CardFormField(
      enablePostalCode: true,
      // style: stripe.CardFormStyle(
      //     backgroundColor: Colors.blue,
      //     placeholderColor: Colors.black,
      //     textColor: Colors.black,
      //     // borderColor: Colors.transparent,
      //     borderWidth: 1),
      onCardChanged: (value) {
        appointmentProvider.cardDetails = value;
      },
    );
  }

  bool checkIfSlotTimeIsValid(AppointmentData appointmentData) {
    var date = DateFormat('d MMM yyyy').parse(appointmentData.date!).toString().split(' ').first;
    var time = appointmentData.eTime!;
    DateFormat outputFormat = DateFormat('yyyy-MM-dd hh:mm a');
    var endTime = outputFormat.parse('$date $time');
    if (endTime.isAfter(DateTime.now())) {
      return true;
    } else {
      return false;
    }
  }

  Future<bool> _generateToken(ddr.DoctorData? doctorData, AppointmentProvider appointmentProvider,
      UserProfileProvider userProfileProvider) async {
    if (appointmentProvider.cardDetails == null || !appointmentProvider.cardDetails!.complete) {
      print("Invalid or incomplete card details.");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please complete the card details.")),
      );
      return false;
    }
    try {
      final token = await stripe.Stripe.instance.createToken(
        stripe.CreateTokenParams.card(
          params: stripe.CardTokenParams(
            name: userProfileProvider.fullNameController.text,
            address: stripe.Address(
              city: userProfileProvider.city ?? "",
              country: userProfileProvider.country ?? "",
              line1: '',
              line2: '',
              postalCode: appointmentProvider.cardDetails!.postalCode ?? "",
              state: userProfileProvider.state ?? "",
            ),
          ),
        ),
      );
      StripePaymentService().callStripePaymentService(
        context,
        doctorId: widget.doctorId!,
        fee: int.parse("${appointmentProvider.totalFee}"),
        appointmentId: appointmentProvider.selectedAppointmentId!,
        token: token.id,
      );
      return true;
    } catch (error, s) {
      log("Error fetching menu, ${error.toString()}", stackTrace: s);
      print("Error generating token: $error");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error generating token: $error")),
      );
      return false;
    }
  }
}
