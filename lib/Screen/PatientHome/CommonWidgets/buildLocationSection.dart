import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/CustomOutlineTextField/CustomOutlineTextField.dart';
import 'package:taurus/Provider/LocationProvider/LocationProvider.dart';

import '../../../Components/CustomOutlineTextField/SearchDropdownTextField.dart';
import '../../../Components/Text/StaticLocalizeText.dart';
import '../../../Utils/Constants/ColorConstants.dart';

class BuildLocationSection extends StatefulWidget {
  final String? selectedCity;
  final String? selectedState;
  final String? selectedCountry;
  final Function(dynamic value)? onCityChange;
  final Function(dynamic value)? onStateChange;
  final Function(dynamic value)? onVCChange;

  const BuildLocationSection(
      {super.key,
      this.onCityChange,
      this.onStateChange,
      this.onVCChange,
      this.selectedCity,
      this.selectedState,
      this.selectedCountry});

  @override
  State<BuildLocationSection> createState() => _BuildLocationSectionState();
}

class _BuildLocationSectionState extends State<BuildLocationSection> {
  @override
  Widget build(BuildContext context) {
    return Consumer<LocationProvider>(builder: (context, locationProvider, child) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          StaticLocalizedText(
            'Location',
            fontSize: 16.sp,
            fontWeight: FontWeight.w500,
          ),
          SizedBox(
            height: 10.sp,
          ),
          SearchDropDown(
            // future: _getDistrictResponse,
            dropDownButton: const Icon(
              Icons.keyboard_arrow_down,
              color: ColorConstants.lightGray,
              size: 25,
            ),
            selectedItem: widget.selectedCity,
            items: context.read<LocationProvider>().getCityList(),
            hintText: 'City*',
            labelText: 'City*',
            onChange: widget.onCityChange,
            // onChange: (dynamic value) {
            //   // int? id = getDistrictsResponse?.data?.firstWhere((element) => element.title == value).id;
            //   // authProvider.setDistrictTehsilAndAreaId(context, id: id, type: "d");
            // },
            validator: (value) => value != null ? null : 'Please select district',
          ),
          SizedBox(
            height: 18.sp,
          ),

          CustomOutlineTextFormField(
            hintText: "State*",
            labelText: "State*",
            keyboardType: TextInputType.text,
            controller: TextEditingController(text: widget.selectedState ?? ""),
            textInputAction: TextInputAction.next,
            onChanged: widget.onStateChange,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "Please enter state.";
              }
              return null;
            },
          ),
          // locationProvider.loadingTehsil
          //     ? const Center(
          //         child: CupertinoActivityIndicator(
          //           color: Colors.black,
          //         ),
          //       )
          //     : SearchDropDown(
          //         // future: _getTehsilResponse,
          //         dropDownButton: const Icon(
          //           Icons.keyboard_arrow_down,
          //           color: ColorConstants.lightGray,
          //           size: 25,
          //         ),
          //         selectedItem: widget.selectedState,
          //         items: context.read<LocationProvider>().getTehsilsList(),
          //         hintText: 'State*',
          //         onChange: widget.onStateChange,
          //         // onChange: (dynamic value) {
          //         //   // int? id = getTehsilResponse?.data?.firstWhere((element) => element.title == value).id;
          //         //   // authProvider.setDistrictTehsilAndAreaId(context, id: id, type: "t");
          //         // },
          //         validator: (value) => value != null ? null : 'Please select tehsil',
          //       ),
          SizedBox(
            height: 18.sp,
          ),
          locationProvider.loadingArea
              ? const Center(
                  child: CupertinoActivityIndicator(
                    color: Colors.black,
                  ),
                )
              : SearchDropDown(
                  // future: _getAreaResponse,
                  dropDownButton: const Icon(
                    Icons.keyboard_arrow_down,
                    color: ColorConstants.lightGray,
                    size: 25,
                  ),
                  selectedItem: widget.selectedCountry,
                  items: context.read<LocationProvider>().getCountryList(),
                  hintText: "Country*",
                  labelText: "Country*",
                  onChange: widget.onVCChange,
                  // onChange: (dynamic value) async {
                  //   // int? id = getAreaResponse?.data?.firstWhere((element) => element.title == value).id;
                  //   // authProvider.setDistrictTehsilAndAreaId(context, id: id, type: "a");
                  // },
                  validator: (value) => value != null ? null : 'Please select VC',
                ),
        ],
      );
    });
  }
}
