// import 'package:chips_choice/chips_choice.dart';
// import 'package:dropdown_search/dropdown_search.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_rating_bar/flutter_rating_bar.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:provider/provider.dart';
// import 'package:taurus/Components/AppLoader/AppLoader.dart';
// import 'package:taurus/Components/AppLoader/ShowLoaderLayer.dart';
// import 'package:taurus/Components/AppNetworkImage/AppNetworkImage.dart';
// import 'package:taurus/Components/CustomAppBarWidget/CustomAppBarWidget.dart';
// import 'package:taurus/Components/CustomBackgroundLayer/customBackgroundLayer.dart';
// import 'package:taurus/Components/ShowToast/ShowToast.dart';
// import 'package:taurus/Model/AppointmentModel.dart';
// import 'package:taurus/Model/DoctorModel/DoctorDataResponseModel.dart';
// import 'package:taurus/Provider/AppointmentProvider/AppointmentProvider.dart';
// import 'package:taurus/Provider/DoctorProvider/DoctorProvider.dart';
// import 'package:taurus/Provider/LoadingProvider/LoadingProvider.dart';
// import 'package:taurus/Service/AppointmentService/AppointmentService.dart';
// import 'package:taurus/Service/AppointmentService/BookAppointmentService.dart';
// import 'package:taurus/Service/AppointmentService/UpdateAppointmentService.dart';
// import 'package:taurus/Utils/HelperFunction/AppointmentStatus.dart';
// import 'package:taurus/Utils/HelperFunction/HelperFunction.dart';
//
// import '../../../Components/Buttons/CustomFillButton.dart';
// import '../../../Components/Text/StaticLocalizeText.dart';
// import '../../../Model/TimingModel.dart';
// import '../../../Utils/Constants/AssetsConstants.dart';
// import '../../../Utils/Constants/ColorConstants.dart';
// import '../../../Utils/Constants/RouteConstants.dart';
//
// class AppointmentBookingScreen extends StatefulWidget {
//   AppointmentBookingScreen({super.key, this.data});
//
//   var data;
//
//   @override
//   State<AppointmentBookingScreen> createState() => _AppointmentBookingScreenState();
// }
//
// class _AppointmentBookingScreenState extends State<AppointmentBookingScreen> {
//   String? title;
//
//   String? selectedDate;
//
//   Future<void> _selectDate(BuildContext context) async {
//     var appointmentProvider = Provider.of<AppointmentProvider>(context, listen: false);
//     final DateTime? picked = await showDatePicker(
//         context: context,
//         initialDate: DateTime.now(),
//         firstDate: DateTime.now(),
//         lastDate: DateTime.now().add(const Duration(days: 28)));
//     if (picked != null) {
//       setState(() {
//         selectedDate = HelperFunction().changeDateTimeFormat("dd MMM yyyy", "$picked");
//         appointmentProvider.setLoading(true);
//         AppointmentService()
//             .getAppointments(context,
//                 prams: "?doctor_id=${widget.data["doctorId"]}&date=$selectedDate", getAppointmentSlots: true)
//             .then((response) {
//           appointmentProvider.setLoading(false);
//         });
//       });
//     }
//   }
//
//   @override
//   initState() {
//     super.initState();
//     title = widget.data["doctorName"];
//     WidgetsBinding.instance.addPostFrameCallback((_) => Provider.of<AppointmentProvider>(context, listen: false).reset());
//   }
//
//   int _specilistValue = -1, _speciDayValue = -1, _appointmentSelectTimeId = -1;
//
//   Future<void> _showMyDialog(BuildContext context) async {
//     var appBar = AppBar();
//     Dialog errorDialog = Dialog(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)), //this right here
//       child: SizedBox(
//         height: (MediaQuery.of(context).size.height - appBar.preferredSize.height) / 2,
//         child: Padding(
//           padding: const EdgeInsets.all(24.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.center,
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: <Widget>[
//               CircleAvatar(
//                 radius: 48.0,
//                 backgroundImage: AssetImage(AssetConstants().thumbupCv),
//                 backgroundColor: ColorConstants.whiteColor,
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(top: 8),
//                 child: StaticLocalizedText(
//                   "Thank You.",
//                   fontSize: 24,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(top: 8),
//                 child: Center(
//                   child: StaticLocalizedText(
//                     textAlign: TextAlign.center,
//                     "You booked an Appointment Successful",
//                   ),
//                 ),
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(top: 24),
//                 child: CustomFilledButton(
//                   title: "Done",
//                   btnColor: ColorConstants.appPrimaryColor,
//                   fontWeight: FontWeight.w700,
//                   onPressed: () {
//                     if (title.toString() == "chw") {
//                       Navigator.of(context).pushNamedAndRemoveUntil(RouteConstant.chwHomeUI, (route) => false);
//                     } else {
//                       Navigator.of(context).pushNamedAndRemoveUntil(RouteConstant.patientHomeScreenUI, (route) => false);
//                     }
//                   },
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//     showDialog(barrierDismissible: false, context: context, builder: (BuildContext context) => errorDialog);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Consumer3<DoctorProvider, AppointmentProvider, LoadingProvider>(
//         builder: (context, doctorProvider, appointmentProvider, loadingProvider, _) {
//       DoctorData? doctorData =
//           doctorProvider.doctorDataResponse?.data?.where((element) => element.id == widget.data["doctorId"]).first;
//       var appointmentSlotsResponse = appointmentProvider.appointmentSlotsResponse;
//       return CustomBackgroundLayer(
//         child: Scaffold(
//           backgroundColor: Colors.transparent,
//           appBar: CustomAppBarWidget(
//             title: title,
//             showBackButton: true,
//           ),
//           body: ShowLoaderLayer(
//             startLoading: loadingProvider.isLoading,
//             child: Padding(
//               padding: const EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 16.0),
//               child: Column(
//                 children: [
//                   Expanded(
//                       child: SingleChildScrollView(
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.start,
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         SizedBox(
//                           height: 27.sp,
//                         ),
//                         Card(
//                           semanticContainer: true,
//                           clipBehavior: Clip.antiAliasWithSaveLayer,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(10.0),
//                           ),
//                           color: Colors.white,
//                           shadowColor: Colors.white,
//                           elevation: 5,
//                           surfaceTintColor: ColorConstants.whiteColor,
//                           margin: EdgeInsets.fromLTRB(0.0, 0.0, 10.0, 0.0),
//                           child: Padding(
//                             padding: EdgeInsets.fromLTRB(16.w, 29.sp, 0.w, 16.sp),
//                             child: Row(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Container(
//                                   width: 92.w,
//                                   height: 87.sp,
//                                   clipBehavior: Clip.antiAliasWithSaveLayer,
//                                   decoration: BoxDecoration(
//                                     color: ColorConstants.whiteColor,
//                                     borderRadius: BorderRadius.circular(8.r),
//                                     border: Border.all(color: ColorConstants.blackColor.withOpacity(0.12)),
//                                   ),
//                                   child: appNetworkImage(doctorData?.file?.path, 64.sp, 64.sp, BoxFit.cover),
//                                 ),
//                                 SizedBox(
//                                   width: 15.w,
//                                 ),
//                                 Expanded(
//                                   child: Column(
//                                     mainAxisAlignment: MainAxisAlignment.start,
//                                     crossAxisAlignment: CrossAxisAlignment.start,
//                                     children: [
//                                       Row(
//                                         children: [
//                                           Column(
//                                             mainAxisAlignment: MainAxisAlignment.start,
//                                             crossAxisAlignment: CrossAxisAlignment.start,
//                                             children: [
//                                               StaticLocalizedText(
//                                                 doctorData?.fullName ?? "",
//                                                 fontWeight: FontWeight.w500,
//                                                 fontSize: 18.sp,
//                                                 fontColor: ColorConstants.appPrimaryColor,
//                                                 maxLines: 2,
//                                               ),
//                                               Padding(
//                                                 padding: EdgeInsets.only(top: 6.sp),
//                                                 child: StaticLocalizedText(
//                                                   'Master of Surgery- MS',
//                                                   fontColor: ColorConstants.appPrimaryColor.withOpacity(0.27),
//                                                   fontSize: 10.sp,
//                                                   fontWeight: FontWeight.w500,
//                                                 ),
//                                               ),
//                                               Padding(
//                                                 padding: const EdgeInsets.only(top: 4.0),
//                                                 child: Align(
//                                                   alignment: Alignment.topLeft,
//                                                   child: RatingBar.builder(
//                                                     ignoreGestures: true,
//                                                     initialRating: double.parse(doctorData!.rating!),
//                                                     minRating: 0,
//                                                     direction: Axis.horizontal,
//                                                     allowHalfRating: true,
//                                                     itemCount: 5,
//                                                     itemSize: 12.sp,
//                                                     itemPadding: EdgeInsets.only(right: 8.0),
//                                                     itemBuilder: (context, _) => Icon(
//                                                       Icons.star_rate,
//                                                       color: Colors.amber,
//                                                     ),
//                                                     onRatingUpdate: (rating) {
//                                                       print(rating);
//                                                     },
//                                                   ),
//                                                 ),
//                                               ),
//                                             ],
//                                           )
//                                         ],
//                                       ),
//                                       ChipsChoice.single(
//                                         padding: EdgeInsets.symmetric(horizontal: 0, vertical: 9.sp),
//                                         wrapped: true,
//                                         spacing: 7.w,
//                                         runSpacing: 12.sp,
//                                         choiceItems: C2Choice.listFrom<String, Specializations>(
//                                           source: doctorData!.specializations!,
//                                           value: (i, v) => v.id.toString(),
//                                           label: (i, v) => v.title!,
//                                         ),
//                                         value: true,
//                                         onChanged: (val) {},
//                                         choiceBuilder: (context, index) {
//                                           var specialization = doctorData.specializations?[index];
//                                           return Container(
//                                             height: 24.sp,
//                                             decoration: BoxDecoration(
//                                                 color: ColorConstants.appPrimaryColor.withOpacity(0.06),
//                                                 borderRadius: BorderRadius.circular(7.r),
//                                                 border: Border.all(
//                                                     color: ColorConstants.appPrimaryColor.withOpacity(0.06), width: 0.5.w)),
//                                             child: Align(
//                                               widthFactor: 1,
//                                               alignment: Alignment.center,
//                                               child: Padding(
//                                                 padding: EdgeInsets.symmetric(horizontal: 13.w),
//                                                 child: StaticLocalizedText(
//                                                   specialization?.title ?? '',
//                                                   fontSize: 11.sp,
//                                                   fontWeight: FontWeight.w300,
//                                                   fontColor: ColorConstants.appPrimaryColor,
//                                                 ),
//                                               ),
//                                             ),
//                                           );
//                                         },
//                                       )
//                                     ],
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                         Padding(
//                           padding: const EdgeInsets.all(18.0),
//                           child: Card(
//                             surfaceTintColor: Colors.transparent,
//                             semanticContainer: true,
//                             clipBehavior: Clip.antiAliasWithSaveLayer,
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(10.0),
//                             ),
//                             color: Colors.white,
//                             shadowColor: Colors.white,
//                             elevation: 5,
//                             margin: EdgeInsets.fromLTRB(0.0, 0.0, 10.0, 0.0),
//                             child: Padding(
//                               padding: const EdgeInsets.fromLTRB(8.0, 8.0, 0.0, 8.0),
//                               child: Row(
//                                 children: [
//                                   Expanded(
//                                     child: Card(
//                                       semanticContainer: true,
//                                       clipBehavior: Clip.antiAliasWithSaveLayer,
//                                       shape: RoundedRectangleBorder(
//                                         borderRadius: BorderRadius.circular(10.0),
//                                       ),
//                                       color: ColorConstants.overlayLightColor,
//                                       shadowColor: Colors.white,
//                                       elevation: 0,
//                                       margin: EdgeInsets.fromLTRB(0.0, 0.0, 10.0, 0.0),
//                                       child: Padding(
//                                         padding: const EdgeInsets.all(12.0),
//                                         child: Column(
//                                           children: [
//                                             StaticLocalizedText(
//                                               "100",
//                                               fontWeight: FontWeight.bold,
//                                               fontColor: ColorConstants.blackColor,
//                                               maxLines: 1,
//                                             ),
//                                             StaticLocalizedText(
//                                               "Patient",
//                                               fontColor: ColorConstants.lightGray,
//                                               maxLines: 1,
//                                             ),
//                                           ],
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                   Expanded(
//                                     child: Card(
//                                       semanticContainer: true,
//                                       clipBehavior: Clip.antiAliasWithSaveLayer,
//                                       shape: RoundedRectangleBorder(
//                                         borderRadius: BorderRadius.circular(10.0),
//                                       ),
//                                       color: ColorConstants.overlayLightColor,
//                                       shadowColor: Colors.white,
//                                       elevation: 0,
//                                       margin: EdgeInsets.fromLTRB(0.0, 0.0, 10.0, 0.0),
//                                       child: Padding(
//                                         padding: const EdgeInsets.all(12.0),
//                                         child: Column(
//                                           children: [
//                                             StaticLocalizedText(
//                                               "${doctorData.ongoingAppointmentsCount}",
//                                               fontWeight: FontWeight.bold,
//                                               fontColor: ColorConstants.blackColor,
//                                               maxLines: 1,
//                                             ),
//                                             StaticLocalizedText(
//                                               "Ongoing",
//                                               fontColor: ColorConstants.lightGray,
//                                               maxLines: 1,
//                                             ),
//                                           ],
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                   Expanded(
//                                     child: Card(
//                                       semanticContainer: true,
//                                       clipBehavior: Clip.antiAliasWithSaveLayer,
//                                       shape: RoundedRectangleBorder(
//                                         borderRadius: BorderRadius.circular(10.0),
//                                       ),
//                                       color: ColorConstants.overlayLightColor,
//                                       shadowColor: Colors.white,
//                                       elevation: 0,
//                                       margin: EdgeInsets.fromLTRB(0.0, 0.0, 10.0, 0.0),
//                                       child: Padding(
//                                         padding: const EdgeInsets.all(12.0),
//                                         child: Column(
//                                           children: [
//                                             StaticLocalizedText(
//                                               "${doctorData.rating}",
//                                               fontWeight: FontWeight.bold,
//                                               fontColor: ColorConstants.blackColor,
//                                               maxLines: 1,
//                                             ),
//                                             StaticLocalizedText(
//                                               "Rating",
//                                               fontColor: ColorConstants.lightGray,
//                                               maxLines: 1,
//                                             ),
//                                           ],
//                                         ),
//                                       ),
//                                     ),
//                                   )
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),
//                         StaticLocalizedText(
//                           "Select Date",
//                           fontWeight: FontWeight.bold,
//                           fontColor: ColorConstants.blackColor,
//                         ),
//                         SizedBox(
//                           height: 8.0,
//                         ),
//                         InkWell(
//                           onTap: () {
//                             _selectDate(context);
//                           },
//                           child: Container(
//                             decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.all(Radius.circular(8)),
//                                 border: Border.all(color: ColorConstants.lightGray)),
//                             child: Align(
//                               alignment: Alignment.centerLeft,
//                               child: Padding(
//                                 padding: const EdgeInsets.all(12.0),
//                                 child: StaticLocalizedText(selectedDate ?? "Please select the date"),
//                               ),
//                             ),
//                           ),
//                         ),
//                         SizedBox(
//                           height: 8.0,
//                         ),
//                         StaticLocalizedText(
//                           "Select Time",
//                           fontWeight: FontWeight.bold,
//                           fontColor: ColorConstants.blackColor,
//                         ),
//                         appointmentProvider.isLoading
//                             ? AppLoader(
//                                 loaderColor: ColorConstants.appPrimaryColor,
//                               )
//                             : appointmentSlotsResponse != null &&
//                                     appointmentSlotsResponse.data != null &&
//                                     appointmentSlotsResponse.data != [] &&
//                                     appointmentSlotsResponse.data!.isNotEmpty
//                                 ? Wrap(
//                                     spacing: 8,
//                                     children: List.generate(appointmentSlotsResponse.data!.length, (index) {
//                                       var appointmentSlot = appointmentSlotsResponse.data![index];
//                                       return ChoiceChip(
//                                         shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(8))),
//                                         padding: EdgeInsets.all(4),
//                                         label: StaticLocalizedText(
//                                           appointmentSlot.sTime!,
//                                           fontColor: ColorConstants.whiteColor,
//                                         ),
//                                         side: const BorderSide(color: ColorConstants.transparent),
//                                         selectedShadowColor: ColorConstants.appDarkPrimaryColor,
//                                         checkmarkColor: ColorConstants.appDarkPrimaryColor,
//                                         backgroundColor:
//                                             appointmentSlot.status != AppointmentStatus.Booked.name ? Colors.green : Colors.red,
//                                         shadowColor: ColorConstants.appDarkPrimaryColor,
//                                         selected: _appointmentSelectTimeId == appointmentSlot.id,
//                                         onSelected: (value) {
//                                           setState(() {
//                                             if (appointmentSlot.status != AppointmentStatus.Booked.name) {
//                                               _appointmentSelectTimeId = value ? appointmentSlot.id! : _appointmentSelectTimeId;
//                                             }
//                                           });
//                                         },
//                                         // backgroundColor: color,
//                                         elevation: 0,
//                                         // padding: EdgeInsets.symmetric(
//                                         //     horizontal: 8.sp),
//                                       );
//                                     }),
//                                   )
//                                 : SizedBox(),
//                       ],
//                     ),
//                   )),
//                   Padding(
//                     padding: const EdgeInsets.all(16.0),
//                     child: CustomFilledButton(
//                       title: "Make Appointment",
//                       btnColor: ColorConstants.appPrimaryColor,
//                       fontWeight: FontWeight.w700,
//                       onPressed: () {
//                         if (_appointmentSelectTimeId != -1) {
//                           loadingProvider.setLoading(true);
//                           if (widget.data["appointmentId"] != -1) {
//                             UpdateAppointmentService()
//                                 .callUpdateAppointmentService(context,
//                                     appointmentSlotId: _appointmentSelectTimeId,
//                                     status: AppointmentStatus.Booked.name,
//                                     appointmentId: widget.data["appointmentId"])
//                                 .then((response) {
//                               loadingProvider.setLoading(false);
//                               if (response.responseData?.success == true && response.responseData?.error == null) {
//                                 _showMyDialog(context);
//                               } else {
//                                 ShowToast().showToast(context, response.responseData?.error, error: true);
//                               }
//                             });
//                           } else {
//                             BookAppointmentService()
//                                 .callBookAppointmentService(context,
//                                     doctorId: widget.data["doctorId"],
//                                     appointmentId: _appointmentSelectTimeId,
//                                     status: AppointmentStatus.Booked.name)
//                                 .then((response) {
//                               loadingProvider.setLoading(false);
//                               if (response.responseData?.success == true && response.responseData?.error == null) {
//                                 _showMyDialog(context);
//                               } else {
//                                 ShowToast().showToast(context, response.responseData?.error, error: true);
//                               }
//                             });
//                           }
//                         } else {
//                           ShowToast().showToast(context, "Please select appointment date and time", error: true);
//                         }
//                       },
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       );
//     });
//   }
// }
