import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:taurus/Components/AppLoader/AppLoader.dart';

class ShowLoaderLayer extends StatelessWidget {
  bool startLoading;
  Widget? child;

  ShowLoaderLayer({this.startLoading = false, this.child});

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: startLoading,
      opacity: 0.6,
      progressIndicator: AppLoader(),
      child: child!,
    );
  }
}
