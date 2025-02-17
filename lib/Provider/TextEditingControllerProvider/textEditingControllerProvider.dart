import 'package:flutter/cupertino.dart';

class TextEditingControllerProvider extends ChangeNotifier {
  TextEditingController nameController = TextEditingController();
  TextEditingController relationController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController cnicController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController ageController = TextEditingController();
  TextEditingController heightController = TextEditingController();
  TextEditingController weightController = TextEditingController();

  clearAllControllers() {
    nameController.clear();
    relationController.clear();
    emailController.clear();
    cnicController.clear();
    phoneNumberController.clear();
    ageController.clear();
    heightController.clear();
    weightController.clear();
    notifyListeners();
  }
}
