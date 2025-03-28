import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taurus/Components/CustomAppBarWidget/CustomAppBarWidget.dart';
import 'package:taurus/Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import 'package:taurus/Model/VisitsModel/visitsResponseModel.dart';
import 'package:taurus/Screen/CHWHome/VisitsView/addVisitView.dart';
import 'package:taurus/Screen/CHWHome/VisitsView/visitDetailView.dart';
import 'package:taurus/Screen/CHWHome/VisitsView/visitsListViewUI.dart';
import 'package:taurus/Service/VisitsServices/visitsServices.dart';
import '../../../Components/Buttons/CustomFillButton.dart';
import '../../../Service/Api/ApiCallResponse.dart';
import '../../../Utils/Constants/ColorConstants.dart';

class VisitsListView extends StatefulWidget {
  final bool isFromTasks;
  final int? taskId;

  const VisitsListView({super.key, this.isFromTasks = false, this.taskId});

  @override
  State<VisitsListView> createState() => _VisitsListViewState();
}

class _VisitsListViewState extends State<VisitsListView> {
  Future<ApiCallResponse<VisitsResponseModel>>? _getVisitsList;

  @override
  void initState() {
    // TODO: implement initState
    _getVisitsList = VisitsServices().getVisitsList(context);
    super.initState();
  }

  Future<void> _handleRefresh() async {
    setState(() {
      _getVisitsList = VisitsServices().getVisitsList(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.sizeOf(context);
    return CustomBackgroundLayer(
      child: RefreshIndicator(
        onRefresh: _handleRefresh,
        child: Scaffold(
            backgroundColor: Colors.transparent,
            floatingActionButton: Padding(
              padding: const EdgeInsets.all(10),
              child: InkWell(
                onTap: () {
                  Navigator.of(context).push(CupertinoPageRoute(builder: (context) {
                    return const AddVisitPage(
                      fromVisits: true,
                    );
                  })).then((value) {
                    if (value != null && value) {
                      _handleRefresh();
                    }
                  });
                },
                child: CircleAvatar(
                  radius: 24.r,
                  backgroundColor: ColorConstants.appPrimaryColor,
                  child: Icon(
                    Icons.add,
                    color: ColorConstants.whiteColor,
                    size: 24.sp,
                  ),
                ),
              ),
            ),
            appBar: CustomAppBarWidget(
              title: 'Visits',
              showBackButton: true,
            ),
            body: FutureBuilder<ApiCallResponse<VisitsResponseModel>?>(
                future: _getVisitsList,
                builder: (context, AsyncSnapshot<ApiCallResponse<VisitsResponseModel>?> snapshot) {
                  if (!snapshot.hasData) {
                    return const Center(child: CupertinoActivityIndicator());
                  } else if (snapshot.hasError) {
                    return const SizedBox();
                  } else {
                    return VisitsListViewUI(
                      isFromTasks: widget.isFromTasks,
                      taskId: widget.taskId,
                    );
                  }
                })),
      ),
    );
  }
}
