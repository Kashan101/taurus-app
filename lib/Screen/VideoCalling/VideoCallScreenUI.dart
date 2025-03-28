import 'dart:collection';
import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:developer' as dev;

import 'package:taurus/Components/ShowToast/ShowToast.dart';

class VideoCallScreenUI extends StatefulWidget {
  final String? webUrl;

  const VideoCallScreenUI({super.key, this.webUrl});

  @override
  State<VideoCallScreenUI> createState() => _VideoCallScreenUIState();
}

class _VideoCallScreenUIState extends State<VideoCallScreenUI> {
  bool isLoading = true;
  InAppWebViewController? webViewController;
  InAppWebViewSettings settings = InAppWebViewSettings(
      isInspectable: kDebugMode,
      mediaPlaybackRequiresUserGesture: false,
      useOnDownloadStart: true,
      // allowsInlineMediaPlayback: true,
      iframeAllow: "camera; microphone",
      iframeAllowFullscreen: true);

  @override
  void initState() {
    super.initState();
    print("URL:: ${widget.webUrl}");
    askForPermission();
    // Future.delayed(const Duration(seconds: 2), () {
    //   webViewController?.loadUrl(urlRequest:URLRequest());
    // });
  }

  askForPermission() async {
    await Permission.camera.request();
    await Permission.microphone.request();
  }

  @override
  void dispose() {
    super.dispose();
  }

  DateTime? currentBackPressTime;
  bool canPopNow = false;
  int requiredSeconds = 2;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return PopScope(
      canPop: canPopNow,
      onPopInvoked: (val) {
        DateTime now = DateTime.now();
        if (currentBackPressTime == null ||
            now.difference(currentBackPressTime!) > Duration(seconds: requiredSeconds)) {
          currentBackPressTime = now;
          ShowToast().showToast(context, 'Press again to exit');
          Future.delayed(
            Duration(seconds: requiredSeconds),
            () {
              // Disable pop invoke and close the toast after 2s timeout
              setState(() {
                canPopNow = false;
              });
              // Fluttertoast.cancel();
            },
          );
          // Ok, let user exit app on the next back press
          setState(() {
            canPopNow = true;
          });
        }
      },
      child: Scaffold(
        // appBar: CustomAppBarWidget(
        //   title: 'VideoCall',
        //   showBackButton: true
        // ),
        body: InAppWebView(
          onWebViewCreated: (controller) async {
            webViewController = controller;
          },
          initialUrlRequest: URLRequest(url: WebUri(widget.webUrl!)),
          initialUserScripts: UnmodifiableListView<UserScript>([]),
          initialSettings: settings,
          onConsoleMessage: (controller, consoleMessage) {
            print(consoleMessage);
          },
          onPermissionRequest: (controller, request) async {
            return PermissionResponse(resources: request.resources, action: PermissionResponseAction.GRANT);
          },
          onUpdateVisitedHistory: (controller, url, _) {
            if (url == WebUri('https://tele-health-doctor.vercel.app/')) {
              Future.delayed(Duration(milliseconds: 500), () {
                Navigator.pop(context);
              });
            }
          },
          onDownloadStartRequest: (controller, request) async {
            await Permission.storage.request();
            // dev.log("onDownloadStart ${request}");
            downloadBase64File(request.url.toString().split(',').last, request.suggestedFilename.toString());
          },
        ),
      ),
    );
  }

  Future<void> downloadBase64File(String base64String, String fileName) async {
    try {
      // Decode Base64 String to bytes
      base64.normalize(base64String);
      Uint8List bytes = base64.decode(base64String);

      // Get the directory where the file will be saved
      Directory? directory = await getDownloadsDirectory();

      // Create the full file path
      String filePath = '${directory?.path}/$fileName';

      // Write the bytes to the file
      File file = File(filePath);
      await file.writeAsBytes(bytes);

      print('File saved at: $filePath');
      ShowToast().showToast(context, 'File saved at: $filePath');

      // // You can use Dio to download the file if it's hosted online
      // var dio = Dio();
      // String url = 'https://example.com/file.zip'; // Your file URL
      // String downloadPath = '${directory.path}/downloaded_file.zip';
      // await dio.download(url, downloadPath);
      //
      // print('File downloaded at: $downloadPath');
    } catch (e) {
      print('Error: $e');
    }
  }
}
