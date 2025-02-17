import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sep3/Model/DoctorModel/DoctorDataResponseModel.dart';
import 'package:sep3/Model/DoctorModel/DoctorRequestModel.dart';
import 'package:sep3/Model/DoctorModel/GetDoctorPatientResponseModel.dart';
import 'package:sep3/Model/DoctorModel/SpecializationsResponseModel.dart';
import 'package:sep3/Provider/HouseholdProvider/houselholdProvider.dart';
import 'package:sep3/Provider/MedicalHistoryProvider/MedicalHistoryProvider.dart';
import 'package:sep3/Provider/PatientsProvider/PatientsProvider.dart';
import 'package:sep3/Service/DoctorService/DoctorService.dart';
import 'package:sep3/Utils/globalvariables.dart';

import '../../Components/ShowToast/ShowToast.dart';

class DoctorProvider extends ChangeNotifier {
  DoctorDataResponseModel? doctorDataResponse;
  GetDoctorPatientResponseModel? getDoctorPatientResponse;
  SpecializationsResponseModel? specializationsResponse;

  setDoctorDataResponse(DoctorDataResponseModel response) {
    doctorDataResponse = response;
    notifyListeners();
  }

  setDoctorPatientResponse(GetDoctorPatientResponseModel response) {
    getDoctorPatientResponse = response;
    notifyListeners();
  }

  /// Specializations
  setSpecializationsResponse(SpecializationsResponseModel response) {
    specializationsResponse = response;
    notifyListeners();
  }

  SpecializationData? getSpecializationById(int id) {
    var specializationData = specializationsResponse?.data?.firstWhere((element) => element.id == id);
    return specializationData;
  }

  /// RequestDoctor
  bool isEmergency = false;
  bool isForFamilyMember = false;

  setEmergency() {
    isEmergency = !isEmergency;
    notifyListeners();
  }

  setForFamilyMember(value) {
    isForFamilyMember = value;
    print('Isfor family member check :: $isForFamilyMember');
    notifyListeners();
  }

  bool isLoading = false;

  set setLoading(val) {
    isLoading = val;
    notifyListeners();
  }

  int? selectedSpecializationId;

  set setSpecializationId(value) {
    selectedSpecializationId = value;
    notifyListeners();
  }

  TextEditingController detailTextController = TextEditingController();

  requestADoctor(BuildContext context, {String? household, int? patientId}) async {
    setLoading = true;
    var medicalHistoryProvider = context.read<MedicalHistoryProvider>();
    var houseHoldProvider = context.read<HouseholdProvider>();
    var patientsProvider = context.read<PatientsProvider>();
    var audio = medicalHistoryProvider.pickedAudio != null
        ? "data:audio/${medicalHistoryProvider.pickedAudio?.audioType};base64,${medicalHistoryProvider.pickedAudio?.audioInBase64}"
        : null;
    DoctorRequestModel requestModel = DoctorRequestModel(
        uid: patientId,
        houseNo: household,
        categoyId: selectedSpecializationId,
        detail: detailTextController.text.trim(),
        isEmergency: isEmergency,
        createdBy: userProfileId,
        file: audio);

    print("requestModel:: ${requestModel.toJson()}");

    try {
      var response = await DoctorService().requestADoctor(context, requestModel.toJson());
      if (response.responseData != null && response.responseData!.success!) {
        ShowToast().showToast(context, 'Doctor has been requested');
        resetProvider();
        medicalHistoryProvider.resetProvider();
        houseHoldProvider.setHousehold = null;
        patientsProvider.resetProvider();
        Navigator.of(context).pop();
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

  resetProvider() {
    selectedSpecializationId = null;
    detailTextController.clear();
    notifyListeners();
  }
}
