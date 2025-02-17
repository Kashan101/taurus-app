import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:sep3/Provider/LocationProvider/LocationProvider.dart';
import '../../../Components/CustomOutlineTextField/SearchDropdownTextField.dart';
import '../../../Components/Text/StaticLocalizeText.dart';
import '../../../Utils/Constants/ColorConstants.dart';

class BuildLocationSection extends StatefulWidget {
  final String? selectedDistrict;
  final String? selectedTehsil;
  final String? selectedArea;
  final Function(dynamic value)? onDistrictChange;
  final Function(dynamic value)? onTehsilChange;
  final Function(dynamic value)? onVCChange;

  const BuildLocationSection(
      {super.key,
      this.onDistrictChange,
      this.onTehsilChange,
      this.onVCChange,
      this.selectedDistrict,
      this.selectedTehsil,
      this.selectedArea});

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
            'Location مقام',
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
            selectedItem: widget.selectedDistrict,
            items: context.read<LocationProvider>().getDistrictsList(),
            hintText: 'District* ضلع',
            onChange: widget.onDistrictChange,
            // onChange: (dynamic value) {
            //   // int? id = getDistrictsResponse?.data?.firstWhere((element) => element.title == value).id;
            //   // authProvider.setDistrictTehsilAndAreaId(context, id: id, type: "d");
            // },
            validator: (value) => value != null ? null : 'Please select district',
          ),
          SizedBox(
            height: 18.sp,
          ),
          locationProvider.loadingTehsil
              ? const Center(
                  child: CupertinoActivityIndicator(
                    color: Colors.black,
                  ),
                )
              : SearchDropDown(
                  // future: _getTehsilResponse,
                  dropDownButton: const Icon(
                    Icons.keyboard_arrow_down,
                    color: ColorConstants.lightGray,
                    size: 25,
                  ),
                  selectedItem: widget.selectedTehsil,
                  items: context.read<LocationProvider>().getTehsilsList(),
                  hintText: 'Tehsil* تحصیل',
                  onChange: widget.onTehsilChange,
                  // onChange: (dynamic value) {
                  //   // int? id = getTehsilResponse?.data?.firstWhere((element) => element.title == value).id;
                  //   // authProvider.setDistrictTehsilAndAreaId(context, id: id, type: "t");
                  // },
                  validator: (value) => value != null ? null : 'Please select tehsil',
                ),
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
                  selectedItem: widget.selectedArea,
                  items: context.read<LocationProvider>().getVCList(),
                  hintText: "VC* گاوٴں کانسل",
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
