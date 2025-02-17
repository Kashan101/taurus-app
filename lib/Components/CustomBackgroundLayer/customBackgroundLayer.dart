import 'package:flutter/material.dart';

import '../../Utils/Constants/AssetsConstants.dart';

class CustomBackgroundLayer extends StatefulWidget {
  final Widget child;

  const CustomBackgroundLayer({super.key, required this.child});

  @override
  State<CustomBackgroundLayer> createState() => _CustomBackgroundLayerState();
}

class _CustomBackgroundLayerState extends State<CustomBackgroundLayer> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.sizeOf(context);
    return Stack(
      children: <Widget>[
        Image.asset(
          AssetConstants().bgImage,
          height: size.height,
          width: size.width,
          fit: BoxFit.cover,
        ),
        widget.child
      ],
    );
  }
}
