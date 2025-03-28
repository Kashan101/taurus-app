import 'package:flutter/material.dart';
import 'package:taurus/Components/ShowToast/ShowToast.dart';
import 'package:taurus/Model/PrescriptionModel/PrescriptionAddRequestModel.dart' as add;
import 'package:taurus/Model/PrescriptionModel/PrescriptionResponseModel.dart';
import 'package:taurus/Service/PrescriptionService/PrescriptionService.dart';
import 'package:taurus/Utils/HelperFunction/HelperFunction.dart';
import 'package:taurus/Utils/globalvariables.dart';

class PrescriptionProvider extends ChangeNotifier {
  PrescriptionsResponseModel? prescriptionResponse;

  setPrescriptionResponse(PrescriptionsResponseModel response) {
    prescriptionResponse = response;
    notifyListeners();
  }

  /// Add prescription
  List<int> prescriptionStep = [];

  addPrescriptionStep(value) {
    if (!prescriptionStep.contains(value)) {
      prescriptionStep.add(value);
    }
    notifyListeners();
  }

  TextEditingController diagnosticsController = TextEditingController();
  List<String> diagnostics = [];

  addDiagnostic(value) {
    diagnostics.add(value);
    notifyListeners();
  }

  TextEditingController testController = TextEditingController();
  List<String> tests = [];

  addTests(value) {
    tests.add(value);
    notifyListeners();
  }

  TextEditingController medicationController = TextEditingController();
  int medicationDays = 1;

  set setMedicationDays(value) {
    medicationDays = value;
    notifyListeners();
  }

  List<String> medicationTimeList = [];

  addMedicationTime(value) {
    if (medicationTimeList.contains(value)) {
      medicationTimeList.remove(value);
    } else {
      medicationTimeList.add(value);
    }
    notifyListeners();
  }

  String? toBeTaken = '';

  set setToBeTakenString(value) {
    toBeTaken = value;
    notifyListeners();
  }

  List<add.PrescriptionItems>? prescriptionItems = [];

  saveMedication() {
    var item = add.PrescriptionItems(
        mName: medicationController.text.trim(),
        days: medicationDays,
        mTimes: medicationTimeList.toList(),
        toBeTaken: toBeTaken,
        createdBy: userProfileId);
    prescriptionItems?.add(item);
    print('PrescriptionList:: ${prescriptionItems?.last.toJson()}');
    resetMedication();
    notifyListeners();
  }

  resetMedication() {
    medicationController.clear();
    setMedicationDays = 1;
    medicationTimeList.clear();
    toBeTaken = '';
    notifyListeners();
  }

  TextEditingController followUpDateController = TextEditingController();
  TextEditingController followUpNoteController = TextEditingController();

  Future<void> selectDate(BuildContext context, {DateTime? initialDate}) async {
    final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: initialDate ?? DateTime.now(),
        firstDate: DateTime.now(),
        lastDate: DateTime(2101));
    if (picked != null) {
      followUpDateController.text = HelperFunction().changeDateTimeFormat('yyyy-MM-dd', picked.toString());
    }
    notifyListeners();
  }

  bool isLoading = false;

  set setLoading(value) {
    isLoading = value;
    notifyListeners();
  }

  addPrescription(BuildContext context, {int? patientId, int? appointmentId}) async {
    setLoading = true;
    add.PrescriptionAddRequestModel requestModel = add.PrescriptionAddRequestModel(
        doctorId: userProfileId,
        patientId: patientId,
        appointmentId: appointmentId,
        diseaseNames: diagnostics,
        tests: tests,
        prescriptionItems: prescriptionItems,
        followUp: add.FollowUp(date: followUpDateController.text, note: followUpNoteController.text.trim()),
        createdBy: userEncryptedId);

    print("request:: ${requestModel.toJson()}");

    try {
      var response = await PrescriptionService().addPrescription(context, requestModel.toJson());
      print('response:: ${response}');
      if (response.responseData != null && response.responseData!.success!) {
        resetAll();
        ShowToast().showToast(context, 'Prescription added successfully');
        Navigator.pop(context, true);
      }
    } catch (e) {
      print("exception:: $e");
      ShowToast().showToast(context, 'something went wrong', error: true);
    } finally {
      setLoading = false;
    }
  }

  resetAll() {
    diagnosticsController.clear();
    diagnostics.clear();
    testController.clear();
    tests.clear();
    resetMedication();
    prescriptionItems?.clear();
    followUpDateController.clear();
    followUpNoteController.clear();
    prescriptionStep.clear();
    notifyListeners();
  }
}
