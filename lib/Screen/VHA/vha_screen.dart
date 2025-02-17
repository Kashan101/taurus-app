import 'package:flutter/material.dart';

import '../../../Components/Text/StaticLocalizeText.dart';
import '../../../Utils/Constants/ColorConstants.dart';
import '../../Utils/Constants/AssetsConstants.dart';

class VHAScreen extends StatefulWidget {
  const VHAScreen({super.key, required this.title});

  final Object title;

  @override
  State<VHAScreen> createState() => _VHAScreenState();
}

class _VHAScreenState extends State<VHAScreen> {
  late final Object title;

  @override
  initState() {
    title = widget.title;

    // new Future.delayed(Duration.zero, () {
    //   _aashowMyDialog(context);
    // });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: StaticLocalizedText(
          "Virtual Health Assistant",
          fontWeight: FontWeight.bold,
          fontColor: ColorConstants.blackColor,
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [Image(image: AssetImage(AssetConstants().vha))],
          ),
        ),
      ),
    );
  }
}
