import 'package:flutter/material.dart';
import 'package:radio_group_v2/radio_group_v2.dart';

import '../../../Components/Buttons/CustomFillButton.dart';
import '../../../Components/CustomOutlineTextField/CustomOutlineTextField.dart';
import '../../../Components/Text/StaticLocalizeText.dart';
import '../../../Utils/Constants/ColorConstants.dart';
import '../../../Utils/Constants/RouteConstants.dart';

class DoctorFaqsScreen extends StatefulWidget {
  const DoctorFaqsScreen({super.key});

  // final Object title;

  @override
  State<DoctorFaqsScreen> createState() => _DoctorFaqsScreennState();
}

class _DoctorFaqsScreennState extends State<DoctorFaqsScreen> {
  @override
  initState() {
    // this.title = widget.title;
  }

  DateTime selectedDate = DateTime.now();

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
        context: context, initialDate: selectedDate, firstDate: DateTime(2015, 8), lastDate: DateTime(2101));
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  // SessionsModel? selectedGender, selectedHospital;

  // List<SessionsModel> genderModel = [
  //   SessionsModel("Make"),
  //   SessionsModel("Female"),
  //   SessionsModel("Other"),
  // ];

  // List<SessionsModel> hospitalModel = [
  //   SessionsModel("GEO"),
  //   SessionsModel("Health Care"),
  //   SessionsModel("Foji Foundation"),
  //   SessionsModel("PAF"),
  //   SessionsModel("Children"),
  //   SessionsModel("Health Bridge"),
  // ];

  // List<SessionsModel> questionsModel = [
  //   SessionsModel("Are you visiting hospital for monthly check ups?"),
  //   SessionsModel("Was there any case of hospitalization to any family member during the last one year?"),
  //   SessionsModel("Do you have a health Insurance Policy?"),
  //   SessionsModel("Is your employment covering your full medical expenditure?"),
  //   SessionsModel("What is your average monthly health expense of your family."),
  //   SessionsModel("Which is the most used source of fund for meeting your medical expense?"),
  // ];

  RadioGroupController myController = RadioGroupController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: StaticLocalizedText(
          "Survey form",
          fontWeight: FontWeight.bold,
          fontColor: ColorConstants.blackColor,
        ),
        centerTitle: true,
      ),
      // body: Padding(
      //   padding: const EdgeInsets.all(16.0),
      //   child: SingleChildScrollView(
      //     child: Column(
      //       mainAxisAlignment: MainAxisAlignment.start,
      //       crossAxisAlignment: CrossAxisAlignment.start,
      //       children: [
      //         CustomOutlineTextFormField(
      //           innerPadding: 10.0,
      //           hintText: "name",
      //           borderSideColor: ColorConstants.lightGray,
      //           keyboardType: TextInputType.name,
      //         ),
      //         SizedBox(
      //           height: 8.0,
      //         ),
      //         CustomOutlineTextFormField(
      //           innerPadding: 10.0,
      //           hintText: "phone number",
      //           borderSideColor: ColorConstants.lightGray,
      //           keyboardType: TextInputType.number,
      //         ),
      //         SizedBox(
      //           height: 8.0,
      //         ),
      //         CustomOutlineTextFormField(
      //           innerPadding: 10.0,
      //           hintText: "email",
      //           borderSideColor: ColorConstants.lightGray,
      //           keyboardType: TextInputType.emailAddress,
      //         ),
      //         SizedBox(
      //           height: 8.0,
      //         ),
      //         IntrinsicHeight(
      //           child: Row(
      //             crossAxisAlignment: CrossAxisAlignment.stretch,
      //             children: [
      //               Expanded(
      //                 child: Padding(
      //                     padding: const EdgeInsets.only(right: 4.0),
      //                     child: InkWell(
      //                       onTap: () {
      //                         _selectDate(context);
      //                       },
      //                       child: Container(
      //                         decoration: BoxDecoration(
      //                             borderRadius: BorderRadius.all(Radius.circular(8)),
      //                             border: Border.all(color: ColorConstants.lightGray)),
      //                         child: Align(
      //                           alignment: Alignment.centerLeft,
      //                           child: Padding(
      //                             padding: const EdgeInsets.all(8.0),
      //                             child: StaticLocalizedText("${selectedDate.toLocal()}".split(' ')[0]),
      //                           ),
      //                         ),
      //                       ),
      //                     )),
      //               ),
      //               Expanded(
      //                 child: Padding(
      //                   padding: const EdgeInsets.only(left: 4.0),
      //                   child: DropdownButtonFormField(
      //                     hint: Padding(
      //                       padding: const EdgeInsets.only(left: 8.0),
      //                       child: StaticLocalizedText("Select Gender"),
      //                     ),
      //                     icon: Padding(
      //                       padding: const EdgeInsets.only(right: 8.0),
      //                       child: Icon(
      //                         Icons.keyboard_arrow_down,
      //                         color: ColorConstants.lightGray,
      //                       ),
      //                     ),
      //                     padding: EdgeInsets.zero,
      //                     decoration: InputDecoration(
      //                       contentPadding: EdgeInsets.only(left: 8.0),
      //                       enabledBorder: OutlineInputBorder(
      //                         borderSide: const BorderSide(
      //                           color: ColorConstants.lightGray,
      //                         ),
      //                         borderRadius: BorderRadius.circular(8.0),
      //                       ),
      //                       focusedBorder: OutlineInputBorder(
      //                         borderSide: const BorderSide(
      //                           color: ColorConstants.lightGray,
      //                         ),
      //                         borderRadius: BorderRadius.circular(8.0),
      //                       ),
      //                     ),
      //                     dropdownColor: ColorConstants.whiteColor,
      //                     value: selectedGender,
      //                     items: genderModel.map((value) {
      //                       return DropdownMenuItem(
      //                           value: value,
      //                           child: Padding(
      //                             padding: const EdgeInsets.only(left: 8.0),
      //                             child: StaticLocalizedText(
      //                               "" + value.name,
      //                               fontColor: ColorConstants.blackColor,
      //                             ),
      //                           ));
      //                     }).toList(),
      //                     onChanged: (newValue) {
      //                       setState(() {
      //                         selectedGender = newValue;
      //                       });
      //                     },
      //                   ),
      //                 ),
      //               ),
      //             ],
      //           ),
      //         ),
      //         SizedBox(
      //           height: 8.0,
      //         ),
      //         DropdownButtonFormField(
      //           hint: Padding(
      //             padding: const EdgeInsets.only(left: 8.0),
      //             child: StaticLocalizedText("Select Hospital"),
      //           ),
      //           icon: Padding(
      //             padding: const EdgeInsets.only(right: 8.0),
      //             child: Icon(
      //               Icons.keyboard_arrow_down,
      //               color: ColorConstants.lightGray,
      //             ),
      //           ),
      //           padding: EdgeInsets.zero,
      //           decoration: InputDecoration(
      //             contentPadding: EdgeInsets.only(left: 8.0),
      //             enabledBorder: OutlineInputBorder(
      //               borderSide: const BorderSide(
      //                 color: ColorConstants.lightGray,
      //               ),
      //               borderRadius: BorderRadius.circular(8.0),
      //             ),
      //             focusedBorder: OutlineInputBorder(
      //               borderSide: const BorderSide(
      //                 color: ColorConstants.lightGray,
      //               ),
      //               borderRadius: BorderRadius.circular(8.0),
      //             ),
      //           ),
      //           dropdownColor: ColorConstants.whiteColor,
      //           value: selectedHospital,
      //           items: hospitalModel.map((value) {
      //             return DropdownMenuItem(
      //                 value: value,
      //                 child: Padding(
      //                   padding: const EdgeInsets.only(left: 8.0),
      //                   child: StaticLocalizedText(
      //                     "" + value.name,
      //                     fontColor: ColorConstants.blackColor,
      //                   ),
      //                 ));
      //           }).toList(),
      //           onChanged: (newValue) {
      //             setState(() {
      //               selectedHospital = newValue;
      //             });
      //           },
      //         ),
      //         SizedBox(
      //           height: 8.0,
      //         ),
      //         CustomOutlineTextFormField(
      //           innerPadding: 10.0,
      //           maxLines: 5,
      //           minLines: 3,
      //           hintText: "write details",
      //           borderSideColor: ColorConstants.lightGray,
      //           keyboardType: TextInputType.name,
      //         ),
      //         SizedBox(
      //           height: 8.0,
      //         ),
      //         ListView.builder(
      //           physics: ClampingScrollPhysics(),
      //           shrinkWrap: true,
      //           scrollDirection: Axis.vertical,
      //           itemCount: questionsModel.length,
      //           itemBuilder: (BuildContext context, int index) => Column(
      //             mainAxisAlignment: MainAxisAlignment.start,
      //             crossAxisAlignment: CrossAxisAlignment.start,
      //             children: [
      //               InkWell(
      //                 onTap: () {},
      //                 child: Padding(
      //                   padding: const EdgeInsets.all(4.0),
      //                   child: Column(
      //                     mainAxisAlignment: MainAxisAlignment.start,
      //                     crossAxisAlignment: CrossAxisAlignment.start,
      //                     children: [
      //                       StaticLocalizedText(
      //                         questionsModel[index].name,
      //                         maxLines: 2,
      //                       ),
      //                       RadioGroup(
      //                         values: ["Yes", "No"],
      //                         indexOfDefault: 1,
      //                         decoration: RadioGroupDecoration(
      //                           spacing: 10.0,
      //                           // labelStyle: TextStyle(
      //                           //   color: Colors.blue,
      //                           // ),
      //                           // activeColor: Colors.amber,
      //                         ),
      //                       ),
      //                     ],
      //                   ),
      //                 ),
      //               ),
      //             ],
      //           ),
      //         ),
      //         SizedBox(
      //           height: 8.0,
      //         ),
      //         // Visibility(
      //         //   visible: title.toString() == "not submit" ? true : false,
      //         //   child: CustomFilledButton(
      //         //     title: "Submit",
      //         //     btnColor: ColorConstants.appPrimaryColor,
      //         //     fontWeight: FontWeight.w700,
      //         //     onPressed: () {
      //         //       Navigator.of(context).pushNamedAndRemoveUntil(RouteConstant.doctorHomeUI, (route) => false);
      //         //     },
      //         //   ),
      //         // )
      //       ],
      //     ),
      //   ),
      // ),
    );
  }
}
