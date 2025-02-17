import 'package:flutter/cupertino.dart';

class AudioPlayerProvider extends ChangeNotifier {
  String? audioFilePath;
  String? bufferedAudioPath;
  int totalDuration = 0;

  set setAudioFilePath(value) {
    audioFilePath = value;
    notifyListeners();
  }

  set setBufferedAudioPath(value) {
    bufferedAudioPath = value;
    notifyListeners();
  }

  setTotalDuration(value) {
    totalDuration = value;
    notifyListeners();
  }
}
