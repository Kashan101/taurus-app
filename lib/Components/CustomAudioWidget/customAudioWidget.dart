import 'dart:convert';
import 'dart:typed_data';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:audio_waveforms/audio_waveforms.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/ShowToast/ShowToast.dart';
import 'package:taurus/Components/Text/StaticLocalizeText.dart';
import 'package:taurus/Provider/AudioPlayerProvider/audioPlayerProvider.dart';
import 'package:taurus/Provider/MedicalHistoryProvider/MedicalHistoryProvider.dart';
import 'package:taurus/Utils/Constants/ColorConstants.dart';

class CustomAudioWidget extends StatefulWidget {
  final String? audioUrl;
  final bool isRecordMode;
  final Function(dynamic value)? onFileSave;

  const CustomAudioWidget({super.key, this.audioUrl, this.isRecordMode = false, this.onFileSave});

  @override
  State<CustomAudioWidget> createState() => _CustomAudioWidgetState();
}

class _CustomAudioWidgetState extends State<CustomAudioWidget> {
  late RecorderController recordController = RecorderController();
  final PlayerController playerController = PlayerController();

  bool _isRecording = false;
  bool _isPlaying = false;

  Future<String> getAppDirectory() async {
    final directory =
        Platform.isAndroid ? await getApplicationDocumentsDirectory() : await getTemporaryDirectory();
    return directory.path;
  }

  setIsPlaying() {
    setState(() {
      _isPlaying = !_isPlaying;
    });
  }

  setIsRecording() {
    setState(() {
      _isRecording = !_isRecording;
    });
  }

  @override
  void initState() {
    super.initState();
    if (widget.isRecordMode) {
      _initRecorder();
    } else {
      if (widget.audioUrl != null) {
        _buffAudioUrl();
      }
    }
  }

  ///Recorder Functions
  Future<void> _initRecorder() async {
    recordController = RecorderController()..iosEncoder = IosEncoder.kAudioFormatMPEG4AAC;
    await _requestPermissions();
  }

  Future<void> _requestPermissions() async {
    var status = await Permission.microphone.request();
    if (status != PermissionStatus.granted) {
      ShowToast().showToast(context, 'Permission not granted');
    }
  }

  void _startRecording() async {
    Directory tempDir =
        Platform.isIOS ? await getApplicationDocumentsDirectory() : await getTemporaryDirectory();
    String filePath = '${tempDir.path}/${Platform.isAndroid ? 'flutter_sound.mp3' : 'recording.m4a'}';
    context.read<AudioPlayerProvider>().setAudioFilePath = filePath;
    setIsRecording();
    await recordController.record(
      path: filePath,
      // codec: Codec.aacADTS,
      sampleRate: 50,
    );
    recordController.refresh();
    context.read<AudioPlayerProvider>().bufferedAudioPath = null;
    recordController.onCurrentDuration.listen((e) {
      context.read<AudioPlayerProvider>().setTotalDuration(e.inSeconds);
    });
  }

  void _stopRecording() async {
    await recordController.stop();
    var audioPlayerProvider = context.read<AudioPlayerProvider>();
    setState(() {
      _isRecording = false;
      audioPlayerProvider.setBufferedAudioPath = audioPlayerProvider.audioFilePath;
      initPlayer(audioPlayerProvider.bufferedAudioPath);
      setInProvider();
    });
  }

  setInProvider() {
    File? audioFile = File(context.read<AudioPlayerProvider>().bufferedAudioPath!);
    var audioType = audioFile.path.split(".").last;
    List<int> audioBytes = audioFile.readAsBytesSync(); //convert to bytes
    var audioInBase64 = base64Encode(audioBytes);
    PickedAudio pickedAudio =
        PickedAudio(audio: audioFile, audioType: audioType, audioInBase64: audioInBase64);
    context.read<MedicalHistoryProvider>().setPickedAudio = pickedAudio;
  }

  /// Player Functions
  void initPlayer(String? audioPath) {
    playerController
        .preparePlayer(path: audioPath!, shouldExtractWaveform: true, noOfSamples: 40)
        .then((value) {
      if (mounted) {
        setState(() {});
      }
    });
    if (!widget.isRecordMode) {
      playerController.onCurrentDurationChanged.listen((event) {
        context.read<AudioPlayerProvider>().setTotalDuration(event ~/ 1000);
      });
    }

    playerController.onCompletion.listen((event) {
      setState(() {
        playerController.setRefresh(true);
      });
      setIsPlaying();
    });
  }

  void _playPause() async {
    if (_isPlaying) {
      await playerController.pausePlayer();
    } else if (widget.audioUrl != null || context.read<AudioPlayerProvider>().bufferedAudioPath != null) {
      await playerController.startPlayer(finishMode: FinishMode.pause);
    }
    setIsPlaying();
  }

  _buffAudioUrl() async {
    var audioPlayerProvider = context.read<AudioPlayerProvider>();
    Directory tempDir = await getTemporaryDirectory();
    Response response = await Dio().get(widget.audioUrl!, options: Options(responseType: ResponseType.bytes));
    Uint8List bytes = response.data;
    File file = File('${tempDir.path}/audio1.mp3');

    if (response.statusCode == 200) {
      await file.writeAsBytes(bytes);
      audioPlayerProvider.setBufferedAudioPath = file.path;
      initPlayer(audioPlayerProvider.bufferedAudioPath);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AudioPlayerProvider>(builder: (context, audioPlayerProvider, child) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              widget.isRecordMode
                  ? InkWell(
                      onTap: _isRecording ? _stopRecording : _startRecording,
                      child: Padding(
                        padding: EdgeInsets.only(right: 8.0.w),
                        child: Container(
                          width: 34.sp,
                          height: 34.sp,
                          decoration:
                              BoxDecoration(shape: BoxShape.circle, color: ColorConstants.appPrimaryColor),
                          child: Padding(
                            padding: EdgeInsets.symmetric(vertical: 9.sp),
                            child: FittedBox(
                              child: Icon(
                                _isRecording ? Icons.stop : CupertinoIcons.mic_fill,
                                color: ColorConstants.whiteColor,
                              ),
                            ),
                          ),
                        ),
                      ),
                    )
                  : SizedBox(),
              Container(
                height: 47.sp,
                width: 224.w,
                decoration: BoxDecoration(
                    color: ColorConstants.appPrimaryColor, borderRadius: BorderRadius.circular(12.r)),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        audioPlayerProvider.bufferedAudioPath != null
                            ? IconButton(
                                icon: Icon(
                                  _isPlaying ? Icons.pause : Icons.play_arrow_rounded,
                                  color: Colors.white,
                                ),
                                onPressed: _playPause,
                              )
                            : SizedBox(),
                        widget.audioUrl != null || audioPlayerProvider.bufferedAudioPath != null
                            ? AudioFileWaveforms(
                                size: Size(160.w, 15.sp),
                                continuousWaveform: false,
                                playerController: playerController,
                                waveformType: WaveformType.fitWidth,
                                playerWaveStyle: const PlayerWaveStyle(scaleFactor: 50),
                                waveformData: playerController.waveformData,
                              )
                            : audioPlayerProvider.audioFilePath != null
                                ? AudioWaveforms(
                                    recorderController: recordController,
                                    size: Size(224.w, 15.sp),
                                    // showDurationLabel: false,
                                    // showXAxis: false,
                                    waveStyle: const WaveStyle(
                                      extendWaveform: true,
                                      waveColor: ColorConstants.whiteColor,
                                      showMiddleLine: true,
                                      durationLinesColor: ColorConstants.whiteColor,
                                      middleLineColor: ColorConstants.transparent,
                                      showDurationLabel: false,
                                      showTop: true,
                                      showBottom: true,
                                    ),
                                  )
                                : SizedBox(),
                      ],
                    ),
                    Positioned(
                      right: 13.w,
                      bottom: 3.sp,
                      child: StaticLocalizedText(
                        formatTime(audioPlayerProvider.totalDuration),
                        fontSize: 9.sp,
                        fontWeight: FontWeight.w500,
                        fontColor: ColorConstants.whiteColor,
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
          widget.isRecordMode
              ? Padding(
                  padding: EdgeInsets.only(top: 10.sp),
                  child: StaticLocalizedText(
                    '* Tap on icon above to start recording',
                    fontSize: 9.sp,
                    fontWeight: FontWeight.w500,
                    fontColor: ColorConstants.lightTextColor,
                  ),
                )
              : SizedBox()
        ],
      );
    });
  }

  @override
  void dispose() {
    recordController.dispose();
    playerController.dispose();
    super.dispose();
  }
}

String formatTime(int value) {
  print("Value in seconds:: $value");
  int h, m, s;

  h = value ~/ 3600;

  m = ((value - h * 3600)) ~/ 60;

  s = value - (h * 3600) - (m * 60);

  String hourLeft = h.toString().length < 2 ? "0" + h.toString() : h.toString();

  String minuteLeft = m.toString().length < 2 ? "0" + m.toString() : m.toString();

  String secondsLeft = s.toString().length < 2 ? "0" + s.toString() : s.toString();

  String result = "$minuteLeft:$secondsLeft";

  return result;
}
// LinearProgressIndicator(
//   value: _totalDuration > 0 ? _currentPosition / _totalDuration : 0,
//   minHeight: 3,
// ),

class PickedAudio {
  final File? audio;
  final String? audioType;
  final String? audioInBase64;

  PickedAudio({this.audio, this.audioType, this.audioInBase64});
}
