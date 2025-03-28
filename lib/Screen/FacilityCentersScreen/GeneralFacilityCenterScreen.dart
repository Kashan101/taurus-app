import 'package:flutter/material.dart';
import 'package:taurus/Model/NearByFacilityResponseModel/NearByFacilityResponseModel.dart';
import 'package:taurus/Screen/FacilityCentersScreen/nearby_facility_center_screen.dart';
import 'package:taurus/Service/NearFacilityCenterService/FacilityCenterService.dart';

import '../../Components/AppLoader/AppLoader.dart';
import '../../Service/Api/ApiCallResponse.dart';
import '../ErrorScreen/ErrorScreen.dart';

class GeneralFacilityCenterScreen extends StatefulWidget {
  const GeneralFacilityCenterScreen({super.key});

  @override
  State<GeneralFacilityCenterScreen> createState() => _GeneralFacilityCenterScreenState();
}

class _GeneralFacilityCenterScreenState extends State<GeneralFacilityCenterScreen> {
  // Future<List<ApiCallResponse<dynamic>>>? apisList;
  Future<ApiCallResponse<NearByFacilityResponseModel>>? _getFacitlityCenter;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _getFacitlityCenter = FacilityCenterService().getFacilityCenter(context);
  }

  Future _handleRefresh() async {
    setState(() {
      _getFacitlityCenter = FacilityCenterService().getFacilityCenter(context);
      // apisList = Future.wait([_nearByFacilityCenterResponseModel!]);
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<ApiCallResponse<NearByFacilityResponseModel>>(
        future: _getFacitlityCenter,
        builder: (context, AsyncSnapshot<ApiCallResponse<NearByFacilityResponseModel>> snapshot) {
          switch (snapshot.connectionState) {
            case ConnectionState.waiting:
              return AppLoader(showScaffold: true);
              break;
            default:
              if (snapshot.hasData) {
                if (snapshot.data?.status == Status.LOADING) {
                  return AppLoader(
                    showScaffold: true,
                  );
                } else if (snapshot.data?.status == Status.COMPLETED) {
                  return const NearbyFacilityCenterScreen();
                } else if (snapshot.data?.status == Status.ERROR) {
                  return ErrorScreen(
                    retry: _handleRefresh,
                    showAgainLoginButton: true,
                    errorMessage: snapshot.data?.message,
                  );
                }
              }
              return ErrorScreen(
                showAgainLoginButton: true,
                retry: _handleRefresh,
              );
          }
        });
  }
}
