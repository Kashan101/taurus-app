import 'package:email_validator/email_validator.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Provider/TextEditingControllerProvider/textEditingControllerProvider.dart';

import '../../../Components/CustomOutlineTextField/CustomOutlineTextField.dart';
import '../../../Components/CustomOutlineTextField/SearchDropdownTextField.dart';
import '../../../Components/Text/StaticLocalizeText.dart';
import '../../../Utils/Constants/ColorConstants.dart';
import '../../../Utils/HelperFunction/CNICInputFormatter.dart';
import '../../../Utils/globalvariables.dart';

class BuildInformationSection extends StatefulWidget {
  final String? selectedRelation;
  final String? selectedGender;
  final String? selectedBloodGroup;
  final String? selectedMaritalStatus;
  final Function(dynamic value)? onRelationChange;
  final Function(dynamic value)? onGenderChange;
  final Function(dynamic value)? onBloodGroupChange;
  final Function(dynamic value)? onMaritalStatusChange;

  const BuildInformationSection(
      {super.key,
      this.onGenderChange,
      this.onBloodGroupChange,
      this.onMaritalStatusChange,
      this.selectedGender,
      this.selectedBloodGroup,
      this.selectedMaritalStatus,
      this.selectedRelation,
      this.onRelationChange});

  @override
  State<BuildInformationSection> createState() => _BuildInformationSectionState();
}

class _BuildInformationSectionState extends State<BuildInformationSection> {
  @override
  Widget build(BuildContext context) {
    return Consumer<TextEditingControllerProvider>(builder: (context, textEditingControllerProvider, child) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          StaticLocalizedText(
            'Information',
            fontSize: 16.sp,
            fontWeight: FontWeight.w500,
          ),
          SizedBox(
            height: 10.sp,
          ),
          CustomOutlineTextFormField(
            hintText: "Name*",
            labelText: "Name*",
            controller: textEditingControllerProvider.nameController,
            keyboardType: TextInputType.name,
            validator: (value) => value!.isEmpty
                ? "Please enter name"
                : nameRegExp.hasMatch(value)
                    ? null
                    : 'Enter a valid name',
            textInputAction: TextInputAction.next,
          ),
          SizedBox(
            height: 18.sp,
          ),
          SearchDropDown(
            enableBorderColor: ColorConstants.appPrimaryColor.withOpacity(0.16),
            selectedItem: widget.selectedRelation,
            items: relations,
            hintText: 'Relation*',
            labelText: 'Relation*',
            onChange: widget.onRelationChange,
            validator: (value) => value != null ? null : 'Please select Relation',
          ),
          SizedBox(
            height: 18.sp,
          ),
          CustomOutlineTextFormField(
            hintText: "Email*",
            labelText: "Email*",
            controller: textEditingControllerProvider.emailController,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            validator: (value) => EmailValidator.validate(value!) ? null : "Please enter a valid email",
          ),
          // SizedBox(
          //   height: 18.sp,
          // ),
          // CustomOutlineTextFormField(
          //   hintText: "CNIC*",
          //   controller: textEditingControllerProvider.cnicController,
          //   keyboardType: TextInputType.number,
          //   inputFormatters: [
          //     FilteringTextInputFormatter.digitsOnly,
          //     // Only allow digits
          //     LengthLimitingTextInputFormatter(13),
          //     // CNIC has 13 digits excluding dashes
          //     CNICInputFormatter(),
          //   ],
          //   validator: (value) => value!.isEmpty
          //       ? "Please enter cnic"
          //       : value.length < 15
          //           ? "Please enter valid cnic"
          //           : null,
          //   textInputAction: TextInputAction.next,
          // ),
          SizedBox(
            height: 18.sp,
          ),
          CustomOutlineTextFormField(
            hintText: "Phone Number*",
            labelText: "Phone Number*",
            controller: textEditingControllerProvider.phoneNumberController,
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly, // Only allow digits
              LengthLimitingTextInputFormatter(11), // Phone no has 11 digits
              // CNICInputFormatter(),
            ],
            validator: (value) => value!.isEmpty
                ? "Please enter phone no."
                : value.length <= 10
                    ? "Please enter valid phone no."
                    : null,
            textInputAction: TextInputAction.next,
          ),
          SizedBox(
            height: 18.sp,
          ),
          Row(
            children: [
              Flexible(
                child: CustomOutlineTextFormField(
                  hintText: "Age*",
                  labelText: "Age*",
                  controller: textEditingControllerProvider.ageController,
                  keyboardType: TextInputType.number,
                  validator: (value) => value!.isEmpty ? "Please enter age" : null,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly, // Only allow digits
                  ],
                  textInputAction: TextInputAction.next,
                ),
              ),
              SizedBox(
                width: 13.sp,
              ),
              Flexible(
                child: SearchDropDown(
                  enableBorderColor: ColorConstants.appPrimaryColor.withOpacity(0.16),
                  selectedItem: widget.selectedGender,
                  items: gender,
                  hintText: 'Gender*',
                  labelText: 'Gender*',
                  onChange: widget.onGenderChange,
                  validator: (value) => value != null ? null : 'Please select Gender',
                ),
              ),
            ],
          ),
          SizedBox(
            height: 18.sp,
          ),
          Row(
            children: [
              Flexible(
                child: CustomOutlineTextFormField(
                  hintText: "Height (ft)",
                  labelText: "Height (ft)",
                  controller: textEditingControllerProvider.heightController,
                  keyboardType: TextInputType.number,
                  validator: (value) => value!.isNotEmpty ? null : 'Please enter height',
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'(^\d*\.?\d{0,1})')), // Only allow digits
                  ],
                  textInputAction: TextInputAction.next,
                ),
              ),
              SizedBox(
                width: 13.sp,
              ),
              Flexible(
                child: CustomOutlineTextFormField(
                  textInputAction: TextInputAction.next,
                  hintText: "Weight (kg)",
                  labelText: "Weight (kg)",
                  controller: textEditingControllerProvider.weightController,
                  keyboardType: TextInputType.number,
                  validator: (value) => value!.isNotEmpty ? null : 'Please enter weight',
                ),
              ),
            ],
          ),
          SizedBox(
            height: 18.sp,
          ),
          SearchDropDown(
            enableBorderColor: ColorConstants.appPrimaryColor.withOpacity(0.16),
            selectedItem: widget.selectedBloodGroup,
            items: bloodGroup,
            hintText: 'Blood Group*',
            labelText: 'Blood Group*',
            onChange: widget.onBloodGroupChange,
            validator: (value) => value != null ? null : 'Please select blood group',
          ),
          SizedBox(
            height: 18.sp,
          ),
          SearchDropDown(
            selectedItem: widget.selectedMaritalStatus,
            items: maritalStatus,
            hintText: 'Marital Status*',
            labelText: 'Marital Status*',
            onChange: widget.onMaritalStatusChange,
            validator: (value) => value != null ? null : 'Please select marital status',
          ),
        ],
      );
    });
  }
}
