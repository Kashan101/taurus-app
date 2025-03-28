import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/CustomAppBarWidget/CustomAppBarWidget.dart';
import 'package:taurus/Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import 'package:taurus/Components/CustomOutlineTextField/SearchDropDownWithAPI.dart';
import 'package:taurus/Components/ShowToast/ShowToast.dart';
import 'package:taurus/Components/Text/StaticLocalizeText.dart';
import 'package:taurus/Provider/HouseholdProvider/houselholdProvider.dart';
import 'package:taurus/Provider/LocationProvider/LocationProvider.dart';
import 'package:taurus/Service/HouseholdServices/HouseholdServices.dart';
import 'package:taurus/Service/UserProfileService/GetAreaDataService.dart';

import '../../../Components/Buttons/CustomFillButton.dart';
import '../../../Utils/Constants/ColorConstants.dart';

class AddHouseholdView extends StatefulWidget {
  const AddHouseholdView({super.key});

  @override
  State<AddHouseholdView> createState() => _AddHouseholdViewState();
}

class _AddHouseholdViewState extends State<AddHouseholdView> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool isLoading = false;
  bool isSaving = false;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.sizeOf(context);
    return CustomBackgroundLayer(
        child: Form(
      key: _formKey,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: CustomAppBarWidget(
          title: 'Add Household',
          showBackButton: true,
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.sp),
          child: ListView(
            children: [
              SearchDropDownWithApi(
                future: GetAreaDataService().callGetAreaDataService(context),
                dropDownButton: const Icon(
                  Icons.keyboard_arrow_down,
                  color: ColorConstants.lightGray,
                  size: 25,
                ),
                selectedItem: null,
                items: context.read<LocationProvider>().getCountryList(),
                hintText: "Country*",
                onChange: (dynamic value) async {
                  // int? id = context
                  //     .read<LocationProvider>()
                  //     .villageCouncils
                  //     .firstWhere((element) => element.title == value)
                  //     .id;
                  // context.read<LocationProvider>().areaId = id;
                  // setState(() {
                  //   isLoading = true;
                  // });
                  // await HouseholdServices().createHousehold(context, vcId: id!).then((value) {
                  //   if (value.responseData != null && value.responseData!.success!) {
                  //     setState(() {
                  //       isLoading = false;
                  //     });
                  //   } else {
                  //     setState(() {
                  //       isLoading = false;
                  //     });
                  //     ShowToast().showFlushBar(context, message: 'Something went wrong');
                  //   }
                  // });
                },
                validator: (value) => value != null ? null : 'Please select VC',
              ),
              SizedBox(
                height: 18.sp,
              ),
              Container(
                height: 38.sp,
                width: size.width,
                decoration: BoxDecoration(
                  color: ColorConstants.skyBlue.withOpacity(0.19),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Center(
                  child: isLoading
                      ? const CupertinoActivityIndicator(
                          color: Colors.black,
                        )
                      : Consumer<HouseholdProvider>(builder: (context, householdProvider, child) {
                          return StaticLocalizedText(
                            householdProvider.householdStoreResponseModel?.data ?? "-",
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w300,
                            fontColor: ColorConstants.lightGray,
                          );
                        }),
                ),
              ),
              SizedBox(
                height: 10.sp,
              ),
              isSaving
                  ? CupertinoActivityIndicator(
                      color: Colors.black,
                    )
                  : CustomFilledButton(
                      height: 54.sp,
                      title: 'Save',
                      btnColor: ColorConstants.appPrimaryColor,
                      borderRadius: BorderRadius.circular(12.r),
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          setState(() {
                            isSaving = true;
                          });
                          HouseholdServices().getHouseholdList(context).then((value) {
                            if (value.responseData != null && value.responseData!.success!) {
                              setState(() {
                                isSaving = false;
                              });
                              Navigator.pop(context);
                            } else {
                              setState(() {
                                isSaving = false;
                              });
                              ShowToast().showFlushBar(context, message: 'Something went wrong');
                            }
                          }).onError((error, stackTrace) {
                            setState(() {
                              isSaving = false;
                            });
                          });
                        }
                      },
                    )
            ],
          ),
        ),
      ),
    ));
  }
}
