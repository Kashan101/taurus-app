import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/ShowToast/ShowToast.dart';
import 'package:taurus/Model/VisitsModel/addVisitRequestModel.dart';
import 'package:taurus/Model/VisitsModel/visitsResponseModel.dart';
import 'package:taurus/Service/VisitsServices/visitsServices.dart';
import 'package:taurus/Utils/HelperFunction/HelperFunction.dart';
import 'package:taurus/Utils/globalvariables.dart';
import 'package:intl/intl.dart';

import '../../Model/VisitsModel/visitAddResponseModel.dart';
import '../HouseholdProvider/houselholdProvider.dart';
import '../PatientsProvider/PatientsProvider.dart';

class VisitsProvider extends ChangeNotifier {
  VisitsResponseModel? _visitsResponseModel;

  VisitsResponseModel? get visitsResponseModel => _visitsResponseModel;

  TextEditingController searchController = TextEditingController();
  List<VisitsData> filteredVisitsList = [];

  set setVisitsList(VisitsResponseModel responseModel) {
    _visitsResponseModel = responseModel;
    notifyListeners();
    searchController.clear();
    setFilteredVisitsList();
  }

  setFilteredVisitsList() {
    filteredVisitsList.clear();
    var visitsList = visitsResponseModel?.data?.toList() ?? [];
    if (searchController.text.isEmpty) {
      filteredVisitsList.addAll(visitsList);
    } else {
      for (var vis in visitsList) {
        if (vis.task != null && vis.patient != null && vis.houseNo != null) {
          if (vis.task!.title!.toLowerCase().contains(searchController.text.toLowerCase()) ||
              vis.houseNo!.toLowerCase().contains(searchController.text.toLowerCase()) ||
              vis.patient!.fullName!.toLowerCase().contains(searchController.text.toLowerCase())) {
            filteredVisitsList.add(vis);
          }
        }
      }
      notifyListeners();
    }
    notifyListeners();
  }

  /// Add visit

  bool isLoading = false;

  set setLoading(val) {
    isLoading = val;
    notifyListeners();
  }

  TextEditingController currentDateController =
      TextEditingController(text: DateFormat('yyyy-MM-dd').format(DateTime.now()));
  TextEditingController detailTextController = TextEditingController();

  AddVisitRequestModel? requestModel;

  setVisitResponse({String? household, int? patientId, String? taskId}) {
    requestModel = AddVisitRequestModel(
        uid: patientId,
        houseNo: household,
        taskId: taskId,
        date: currentDateController.text,
        detail: detailTextController.text.trim(),
        createdBy: userProfileId,
        lat: position?.latitude.toString(),
        lng: position?.longitude.toString());
    notifyListeners();
  }

  Future<VisitAddResponseModel?> addVisit(BuildContext context) async {
    try {
      var response = await VisitsServices().addVisit(context, requestModel?.toJson());
      if (response.responseData != null && response.responseData!.success!) {
        return response.responseData;
      } else {
        ShowToast().showToast(context, 'something went wrong while adding visit', error: true);
        return null;
      }
    } catch (e) {
      debugPrint(e.toString());
      ShowToast().showToast(context, 'something went wrong while adding visit');
      return null;
    }
  }

  addVisitDirectly(BuildContext context, {String? household, int? patientId, String? taskId}) async {
    setLoading = true;
    AddVisitRequestModel requestModel = AddVisitRequestModel(
        uid: patientId,
        houseNo: household,
        taskId: taskId,
        date: currentDateController.text,
        detail: detailTextController.text.trim(),
        createdBy: userProfileId,
        lat: position?.latitude.toString(),
        lng: position?.longitude.toString());

    try {
      var response = await VisitsServices().addVisit(context, requestModel.toJson());
      if (response.responseData != null && response.responseData!.success!) {
        ShowToast().showToast(context, 'Visit added Successfully');
        context.read<HouseholdProvider>().setHousehold = null;
        context.read<PatientsProvider>().resetProvider();
        resetProvider();
        Navigator.pop(context, true);
      } else {
        ShowToast().showToast(context, 'something went wrong', error: true);
      }
    } catch (e) {
      debugPrint(e.toString());
      ShowToast().showToast(context, 'something went wrong');
    } finally {
      setLoading = false;
    }
  }

  /// Submit Survey
  int? visitId;

  set setVisitId(value) {
    visitId = value;
    notifyListeners();
  }

  resetProvider() {
    detailTextController.clear();
    notifyListeners();
  }
}
