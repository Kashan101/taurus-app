import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../Components/CustomOutlineTextField/customTextArea.dart';
import '../../../Components/Text/StaticLocalizeText.dart';
import '../../../Model/SubmittedTasksModel/submittedTasksSurveyResponseModel.dart';
import '../../../Model/SurveyFormModel/surveyFormResponseModel.dart';
import '../../../Provider/TasksProvider/tasksProvider.dart';
import '../../../Utils/Constants/ColorConstants.dart';

class SubmittedTaskDetailViewUI extends StatefulWidget {
  const SubmittedTaskDetailViewUI({super.key});

  @override
  State<SubmittedTaskDetailViewUI> createState() => _SubmittedTaskDetailViewUIState();
}

class _SubmittedTaskDetailViewUIState extends State<SubmittedTaskDetailViewUI> {
  @override
  Widget build(BuildContext context) {
    return Consumer<TasksProvider>(builder: (context, tasksProvider, child) {
      var surveyData = tasksProvider.submittedTaskSurveyResponseModel?.data;
      var surveyQuestionsList = surveyData?.questions?.toList() ?? [];
      var answersList = surveyData?.answers?.toList() ?? [];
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
                          var answerData = answersList
                              .firstWhere((element) => element.questionId == surveyQuestionData.id);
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
                              surveyQuestionData.type == 'radio'
                                  ? _buildRadioType(surveyQuestionData, answerData)
                                  : surveyQuestionData.type == 'checkbox'
                                      ? _buildCheckboxType(surveyQuestionData, answerData)
                                      : surveyQuestionData.type == 'text'
                                          ? _buildTextType(surveyQuestionData, answerData)
                                          : SizedBox(),
                            ],
                          );
                        }),
                  ),
                  SizedBox(
                    height: 18.sp,
                  ),
                ],
              ),
            )
          : SizedBox();
    });
  }

  Widget _buildRadioType(SurveyQuestions surveyQuestionData, Answers answers) {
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
                value: answers.answer!.isNotEmpty
                    ? answers.answer?.first.toString() == optionsData?.id.toString()
                    : false,
                groupValue: true,
                onChanged: (val) {}),
          );
        });
  }

  Widget _buildCheckboxType(SurveyQuestions surveyQuestionData, Answers answers) {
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
                value: answers.answer!.isNotEmpty
                    ? answers.answer?.first.toString() == optionsData?.id.toString()
                    : false,
                onChanged: (val) {}),
          );
        });
  }

  Widget _buildTextType(SurveyQuestions surveyQuestionData, Answers answers) {
    print('Answer:: ${answers.toJson()}');
    return CustomTextArea(
      height: 109.sp,
      hintText: 'Write details',
      borderRadius: 12.r,
      initialValue: answers.answer.toString(),
    );
  }
}
