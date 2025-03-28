import 'package:flutter/material.dart';
import 'package:taurus/Screen/CHWHome/TaskManagement/task_management_details_screen.dart';

import '../../../Components/Text/StaticLocalizeText.dart';
import '../../../Utils/Constants/ColorConstants.dart';

class TaskManagementScreen extends StatefulWidget {
  const TaskManagementScreen({super.key, required this.title});

  final Object title;

  @override
  State<TaskManagementScreen> createState() => _TaskManagementScreenState();
}

class _TaskManagementScreenState extends State<TaskManagementScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: StaticLocalizedText(
          "Task Management",
          fontWeight: FontWeight.bold,
          fontColor: ColorConstants.blackColor,
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 0.0),
        child: DefaultTabController(
          length: 2,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const TabBar(
                tabs: [
                  Tab(
                    // icon: Icon(Icons.directions_car),
                    text: "Not Submit",
                  ),
                  Tab(
                    // icon: Icon(Icons.directions_transit),
                    text: "Submitted",
                  ),
                ],
              ),
              Expanded(
                child: const TabBarView(
                  children: [
                    // used not submit for color change in next screen
                    TaskManagementDetailsScreen(title: "not submit"),
                    TaskManagementDetailsScreen(title: "submitted"),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      // SfPdfViewer.network(
      //   'https://cdn.syncfusion.com/content/PDFViewer/flutter-succinctly.pdf',
      //   key: _pdfViewerKey,
      // )
    );
  }
}
