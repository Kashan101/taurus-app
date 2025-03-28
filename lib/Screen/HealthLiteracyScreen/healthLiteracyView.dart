import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:taurus/Model/HealthLiteracyContentModel/HealthLiteracyContentResponseModel.dart';
import 'package:taurus/Screen/HealthLiteracyScreen/HealthLiteracyListViewUI.dart';
import 'package:taurus/Service/HealthLiteracyContentService/HealthLiteracyContentService.dart';

import '../../Components/CustomAppBarWidget/CustomAppBarWidget.dart';
import '../../Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import '../../Service/Api/ApiCallResponse.dart';

class HealthLiteracyView extends StatefulWidget {
  final int? categoryId;
  final String? categoryName;

  const HealthLiteracyView({super.key, this.categoryId, this.categoryName});

  @override
  State<HealthLiteracyView> createState() => _HealthLiteracyViewState();
}

class _HealthLiteracyViewState extends State<HealthLiteracyView> {
  Future<ApiCallResponse<HealthLiteracyContentResponseModel>>? _getHealthLiteracyContent;

  @override
  void initState() {
    // TODO: implement initState
    _getHealthLiteracyContent =
        HealthLiteracyContentService().getHealthLiteracyContent(context, categoryId: widget.categoryId);
    super.initState();
  }

  Future<void> _handleRefresh() async {
    setState(() {
      _getHealthLiteracyContent =
          HealthLiteracyContentService().getHealthLiteracyContent(context, categoryId: widget.categoryId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return CustomBackgroundLayer(
        child: Scaffold(
      backgroundColor: Colors.transparent,
      appBar: CustomAppBarWidget(title: widget.categoryName, showBackButton: true),
      body: RefreshIndicator(
        onRefresh: _handleRefresh,
        child: FutureBuilder<ApiCallResponse<HealthLiteracyContentResponseModel>?>(
            future: _getHealthLiteracyContent,
            builder: (context, AsyncSnapshot<ApiCallResponse<HealthLiteracyContentResponseModel>?> snapshot) {
              if (!snapshot.hasData) {
                return const Center(child: CupertinoActivityIndicator());
              } else if (snapshot.hasError) {
                return SizedBox();
              } else {
                return HealthLiteracyListViewUI();
              }
            }),
      ),
    ));
  }
}
