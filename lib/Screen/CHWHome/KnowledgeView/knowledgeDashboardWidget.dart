import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Model/KnowledgeModel/KnowledgeCategoryResponseModel.dart';
import 'package:taurus/Provider/KnowledgeProvider/KnowledgeProvider.dart';
import 'package:taurus/Screen/CHWHome/KnowledgeView/knowledgeCategoryCard.dart';
import 'package:taurus/Screen/CHWHome/KnowledgeView/knowledgeDashboardWidgetUI.dart';
import 'package:taurus/Service/KnowledgeServices/knowledgeServices.dart';

import '../../../Components/Text/StaticLocalizeText.dart';
import '../../../Service/Api/ApiCallResponse.dart';
import '../../../Utils/Constants/ColorConstants.dart';

class KnowledgeDashboardWidget extends StatefulWidget {
  const KnowledgeDashboardWidget({super.key});

  @override
  State<KnowledgeDashboardWidget> createState() => _KnowledgeDashboardWidgetState();
}

class _KnowledgeDashboardWidgetState extends State<KnowledgeDashboardWidget> {
  Future<ApiCallResponse<KnowledgeCategoryResponseModel>>? _getKnowledgeCategories;

  @override
  void initState() {
    // TODO: implement initState
    _getKnowledgeCategories = KnowledgeServices().getKnowledgeCategories(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.sizeOf(context);
    return FutureBuilder<ApiCallResponse<KnowledgeCategoryResponseModel>?>(
        future: _getKnowledgeCategories,
        builder: (context, AsyncSnapshot<ApiCallResponse<KnowledgeCategoryResponseModel>?> snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CupertinoActivityIndicator());
          } else if (snapshot.hasError) {
            return SizedBox();
          } else {
            return KnowledgeDashboardWidgetUI();
          }
        });
  }
}
