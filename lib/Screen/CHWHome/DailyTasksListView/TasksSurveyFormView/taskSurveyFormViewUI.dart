import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/Buttons/CustomFillButton.dart';
import 'package:taurus/Components/CustomOutlineTextField/customTextArea.dart';
import 'package:taurus/Components/Text/StaticLocalizeText.dart';
import 'package:taurus/Provider/TasksProvider/tasksProvider.dart';
import 'package:taurus/Utils/Constants/ColorConstants.dart';
import 'package:taurus/Utils/globalvariables.dart';

import '../../../../Components/CustomOutlineTextField/CustomOutlineTextField.dart';
import '../../../../Model/SurveyFormModel/surveyFormResponseModel.dart';
import '../../../../Utils/HelperFunction/HelperFunction.dart';

class TaskSurveyFormViewUI extends StatefulWidget {
  final int? messageId;

  const TaskSurveyFormViewUI({super.key, this.messageId});

  @override
  State<TaskSurveyFormViewUI> createState() => _TaskSurveyFormViewUIState();
}

class _TaskSurveyFormViewUIState extends State<TaskSurveyFormViewUI> {
  @override
  Widget build(BuildContext context) {
    return Consumer<TasksProvider>(builder: (context, tasksProvider, child) {
      var surveyData = tasksProvider.surveyFormResponseModel?.data;
      var surveyQuestionsList = surveyData?.questions?.toList() ?? [];
      return surveyQuestionsList.isNotEmpty
          ? Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.sp),
              child: Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: surveyQuestionsList.length,
                        itemBuilder: (context, index) {
                          var surveyQuestionData = surveyQuestionsList[index];
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              StaticLocalizedText(
                                surveyQuestionData.title ?? '',
                                fontSize: 15.sp,
                                fontWeight: FontWeight.w400,
                                fontColor: ColorConstants.lightGray,
                              ),
                              SizedBox(
                                height: 12.sp,
                              ),
                              tasksProvider.dynamicList.isNotEmpty
                                  ? surveyQuestionData.type == 'radio'
                                      ? _buildRadioType(surveyQuestionData, tasksProvider)
                                      : surveyQuestionData.type == 'checkbox'
                                          ? _buildCheckboxType(surveyQuestionData, tasksProvider)
                                          : surveyQuestionData.type == 'text'
                                              ? _buildTextType(surveyQuestionData, tasksProvider)
                                              : surveyQuestionData.type == 'date'
                                                  ? _buildDateType(surveyQuestionData, tasksProvider)
                                                  : SizedBox()
                                  : SizedBox(),
                            ],
                          );
                        }),
                  ),
                  SizedBox(
                    height: 18.sp,
                  ),
                  tasksProvider.isLoading
                      ? CupertinoActivityIndicator()
                      : CustomFilledButton(
                          height: 54.sp,
                          title: 'Submit',
                          btnColor: ColorConstants.appPrimaryColor,
                          onPressed: () {
                            userType == 'user'
                                ? tasksProvider.submitSurveyForm(context, surveyData!.id!, widget.messageId!)
                                : tasksProvider.submitSurveyFormWithVisit(context, surveyData!.id!);
                          },
                        )
                ],
              ),
            )
          : SizedBox();
    });
  }

  Widget _buildRadioType(SurveyQuestions surveyQuestionData, TasksProvider tasksProvider) {
    return ListView.builder(
        shrinkWrap: true,
        padding: EdgeInsets.only(bottom: 38.sp),
        physics: const NeverScrollableScrollPhysics(),
        itemCount: surveyQuestionData.options?.length,
        itemBuilder: (context, index) {
          var optionsData = surveyQuestionData.options?[index];
          return Theme(
            data: Theme.of(context).copyWith(
              listTileTheme: const ListTileThemeData(
                  horizontalTitleGap: 0,
                  contentPadding: EdgeInsets.zero,
                  minLeadingWidth: 0,
                  minVerticalPadding: 0),
            ),
            child: RadioListTile(
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                dense: true,
                activeColor: ColorConstants.lightGray,
                title: StaticLocalizedText(
                  optionsData?.title ?? '',
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                  fontColor: ColorConstants.lightGray,
                ),
                value: tasksProvider.dynamicList
                        .where((element) => element.questionId == surveyQuestionData.id)
                        .first
                        .answer ==
                    optionsData?.id.toString(),
                groupValue: true,
                onChanged: (val) {
                  tasksProvider.updateAnswer(
                      optionsData?.id.toString(), surveyQuestionData.id!, surveyQuestionData.type!);
                }),
          );
        });
  }

  Widget _buildCheckboxType(SurveyQuestions surveyQuestionData, TasksProvider tasksProvider) {
    return ListView.builder(
        shrinkWrap: true,
        padding: EdgeInsets.only(bottom: 38.sp),
        physics: const NeverScrollableScrollPhysics(),
        itemCount: surveyQuestionData.options?.length,
        itemBuilder: (context, index) {
          var optionsData = surveyQuestionData.options?[index];
          return Theme(
            data: Theme.of(context).copyWith(
              listTileTheme: const ListTileThemeData(
                  horizontalTitleGap: 0,
                  contentPadding: EdgeInsets.zero,
                  minLeadingWidth: 0,
                  minVerticalPadding: 0),
            ),
            child: CheckboxListTile(
                controlAffinity: ListTileControlAffinity.leading,
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                dense: true,
                activeColor: ColorConstants.lightGray,
                title: StaticLocalizedText(
                  optionsData?.title ?? '',
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                  fontColor: ColorConstants.lightGray,
                ),
                value: tasksProvider.dynamicList
                        .where((element) => element.questionId == surveyQuestionData.id)
                        .first
                        .answer ==
                    optionsData?.id.toString(),
                onChanged: (val) {
                  tasksProvider.updateAnswer(
                      optionsData?.id.toString(), surveyQuestionData.id!, surveyQuestionData.type!);
                }),
          );
        });
  }

  Widget _buildTextType(SurveyQuestions surveyQuestionData, TasksProvider tasksProvider) {
    return Padding(
      padding: EdgeInsets.only(bottom: 38.sp),
      child: CustomTextArea(
        height: 109.sp,
        hintText: 'Write details',
        borderRadius: 12.r,
        controller: tasksProvider.dynamicList
            .where((element) => element.questionId == surveyQuestionData.id)
            .first
            .answer,
      ),
    );
  }

  Widget _buildDateType(SurveyQuestions surveyQuestionData, TasksProvider tasksProvider) {
    var controller = tasksProvider.dynamicList
        .where((element) => element.questionId == surveyQuestionData.id)
        .first
        .answer;

    return Padding(
      padding: EdgeInsets.only(bottom: 38.sp),
      child: CustomOutlineTextFormField(
        readOnly: true,
        onTap: () async {
          var selectedDate = await tasksProvider.selectDate(context,
              initialDate: controller.text.isNotEmpty ? DateTime.parse(controller.text) : null);
          print(selectedDate);
          if (selectedDate != null) {
            controller.text = HelperFunction().changeDateTimeFormat('yyyy-MM-dd', selectedDate.toString());
          }
        },
        controller: controller,
        fontSize: 12.sp,
        borderRadius: 7.r,
        hintText: 'Select Date',
        suffixIcon: Icon(
          CupertinoIcons.calendar,
          color: ColorConstants.appPrimaryColor,
          size: 14.sp,
        ),
      ),
    );
  }
}
