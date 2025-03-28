import 'package:flutter/material.dart';
import 'package:flutter_vonage_opentok/flutter_vonage_opentok.dart';

class VideoCallingOpenTok extends StatefulWidget {
  @override
  _VideoCallingOpenTokState createState() => _VideoCallingOpenTokState();
}

class _VideoCallingOpenTokState extends State<VideoCallingOpenTok> {
  final _opentok = const FlutterVonageOpentok();

  Publisher? publisher;

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    try {
      final granted = await _opentok.requestPermissions();

      if (!granted) {
        return;
      }

      publisher = await _opentok.initPublisher();

      final session = _opentok.initSession(
        apiKey: 'ef1446c2-2211-4352-bbbb-109494648546',
        sessionId:
            '2_MX5lZjE0NDZjMi0yMjExLTQzNTItYmJiYi0xMDk0OTQ2NDg1NDZ-fjE3NDI3OTg5Nzg5MDF-dU5vN1kxelptbVhidjY2UXAzZkhzNnI3fn5-',
        token:
            'eyJhbGciOiJSUzI1NiJ9.eyJhcHBsaWNhdGlvbl9pZCI6ImVmMTQ0NmMyLTIyMTEtNDM1Mi1iYmJiLTEwOTQ5NDY0ODU0NiIsImlhdCI6MTc0Mjc5ODk3OSwianRpIjoiZWYxNDQ2YzItMjIxMS00MzUyLWJiYmItMTA5NDk0NjQ4NTQ2Iiwic2NvcGUiOiJzZXNzaW9uLmNvbm5lY3QiLCJzZXNzaW9uX2lkIjoiMl9NWDVsWmpFME5EWmpNaTB5TWpFeExUUXpOVEl0WW1KaVlpMHhNRGswT1RRMk5EZzFORFotZmpFM05ESTNPVGc1TnpnNU1ERi1kVTV2TjFreGVscHRiVmhpZGpZMlVYQXpaa2h6Tm5JM2ZuNS0iLCJyb2xlIjoicHVibGlzaGVyIiwiaW5pdGlhbF9sYXlvdXRfY2xhc3NfbGlzdCI6IiJ9.fKG6fZpjJ9HJxpaVY368Cs3ZPZRnKwA0NMuIxQHCcwv4snSYCnLZCnTraeo-sM013S1B7d7h3-JQuF-5R5vR-VjvbbncIPp2Q60XspPbqufhMdLrOAxIDJAoJK6ju8AHQkVsXTV1EThxhQKVWYo8YQAVu3jsNSP7SXQPco9HSf4GhJtzTCyw95mv8X6KLs73ZnUWSafdC8BpJKOjPEn0ypHgUlN_TdSm4sz7ToSzK8navyb2fuODkBFcNCXbkHBXkJFfO-tJKiIB-VIP_h06uIGSV7AqUg2dVSEeVQ9aVtSDOoLgjGaIT1vTqc8_CgQP5ZoIvbllX_jv72WS3os5-g',
        publisher: publisher!,
      );

      await session.connect();

      await session.publish();
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  @override
  void dispose() {
    publisher!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Video Calling"),
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          Center(
            child: PlatformDivElement(
              DivProps.publisher(afterCreate: _init),
            ),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            width: 500,
            height: 500,
            child: PlatformDivElement(
              DivProps.subscriber(),
            ),
          ),
        ],
      ),
    );
  }
}
