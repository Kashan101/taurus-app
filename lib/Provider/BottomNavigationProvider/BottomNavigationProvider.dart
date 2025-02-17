import 'package:flutter/material.dart';

class BottomNavigationProvider extends ChangeNotifier {
  int selectedIndex = 0;
  bool shouldCloseApp = false;

  setSelectedIndex(int index) {
    selectedIndex = index;
    if (index != 0) {
      setShouldClose = false;
    } else {
      setShouldClose = true;
    }
    notifyListeners();
  }

  set setShouldClose(bool value) {
    shouldCloseApp = value;
    notifyListeners();
  }
}
