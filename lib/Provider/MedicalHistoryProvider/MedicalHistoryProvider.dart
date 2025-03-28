import 'package:flutter/cupertino.dart';
import 'package:taurus/Components/CustomAudioWidget/customAudioWidget.dart';
import 'package:taurus/Components/ShowToast/ShowToast.dart';
import 'package:taurus/Model/MedicalHistoryModel/AddMedicalHistoryRequestModel.dart';
import 'package:taurus/Model/MedicalHistoryModel/AddMedicalHistoryResponseModel.dart';
import 'package:taurus/Service/MedicalHistoryService/MedicalHistoryService.dart';

import '../../Components/CustomImagePicker/CustomImagePicker.dart';
import '../../Service/SharePreferencesService/SharePreferenceService.dart';
import '../../Utils/Constants/KeysConstants.dart';

class MedicalHistoryProvider extends ChangeNotifier {
  AddMedicalHistoryResponseModel? _addMedicalHistoryResponseModel;

  AddMedicalHistoryResponseModel? get addMedicalHistoryResponseModel => _addMedicalHistoryResponseModel;

  set setAddMedicalHistoryResponse(AddMedicalHistoryResponseModel? responseModel) {
    _addMedicalHistoryResponseModel = responseModel;
    notifyListeners();
  }

  TextEditingController diseaseController = TextEditingController();
  TextEditingController fromDateController = TextEditingController();
  TextEditingController toDateController = TextEditingController();
  TextEditingController diseaseDetailController = TextEditingController();
  TextEditingController medicationNameController = TextEditingController();
  TextEditingController currentDateController = TextEditingController();
  TextEditingController importantNoteController = TextEditingController();

  List<String> medicationTime = ['Morning', 'Evening', 'Night'];
  List<String> selectedTime = [];
  List<String> toBeTaken = ['After Food', 'Before Food'];
  String selectedInstruction = '';
  int days = 1;
  bool stillUsingIt = false;
  bool isLoading = false;

  PickedImage? pickedImage;
  PickedAudio? pickedAudio;

  set setPickedImage(val) {
    pickedImage = val;
    debugPrint("ImageTYpe:: ${pickedImage?.imageType}");
    notifyListeners();
  }

  set setPickedAudio(val) {
    pickedAudio = val;
    debugPrint("AudioType:: ${pickedAudio?.audioType}");
    notifyListeners();
  }

  set setLoading(val) {
    isLoading = val;
    notifyListeners();
  }

  setDays(int val) {
    days = val;
    notifyListeners();
  }

  setStillUsingIt(bool val) {
    stillUsingIt = val;
    notifyListeners();
  }

  addMedicationTime(String value) {
    if (selectedTime.contains(value)) {
      selectedTime.remove(value);
    } else {
      selectedTime.add(value);
    }
    notifyListeners();
  }

  set setSelectedInstruction(String value) {
    selectedInstruction = value;
    notifyListeners();
  }

  addMedicalHistory(BuildContext context, id) async {
    setLoading = true;
    var encryptedId = await SharedPreferencesService().getString(KeysConstant.encryptedId);
    var report = pickedImage != null
        ? "data:image/${pickedImage?.imageType};base64,${pickedImage?.imageInBase64}"
        : null;
    var audio = pickedAudio != null
        ? "data:audio/${pickedAudio?.audioType};base64,${pickedAudio?.audioInBase64}"
        : null;

    AddMedicalHistoryRequestModel requestModel = AddMedicalHistoryRequestModel(
        uid: id,
        diseaseName: diseaseController.text.trim(),
        fromDate: fromDateController.text,
        toDate: toDateController.text,
        detail: diseaseDetailController.text.trim(),
        mName: medicationNameController.text.trim(),
        cDate: currentDateController.text,
        days: days,
        stillUsing: stillUsingIt ? 'Yes' : 'No',
        mTimes: selectedTime,
        toBeTaken: selectedInstruction,
        note: importantNoteController.text.trim(),
        createdBy: encryptedId,
        reports: report != null ? [report] : [],
        audio: audio);

    debugPrint('RequestBody:: ${requestModel.toJson()}');
    try {
      var response = await MedicalHistoryService().addMedicalHistory(context, requestModel.toJson());
      if (response.responseData != null && response.responseData!.success!) {
        resetProvider();
        Navigator.pop(context, true);
        // ShowToast().showToast(context, 'Medication added successfully');
      } else {
        print('Error:: ${response}');
      }
    } catch (e) {
      setLoading = false;
      ShowToast().showToast(context, 'Something went wrong');
    } finally {
      setLoading = false;
    }
  }

  resetProvider() {
    diseaseController.clear();
    fromDateController.clear();
    toDateController.clear();
    diseaseDetailController.clear();
    medicationNameController.clear();
    currentDateController.clear();
    days = 1;
    stillUsingIt = false;
    selectedTime.clear();
    selectedInstruction = '';
    importantNoteController.clear();
    pickedImage = null;
    pickedAudio = null;
    notifyListeners();
  }
}
