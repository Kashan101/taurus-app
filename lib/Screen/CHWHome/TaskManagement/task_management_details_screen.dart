import 'package:flutter/material.dart';
import 'package:taurus/Model/AppointmentModel.dart';

import '../../../Components/CustomOutlineTextField/CustomOutlineTextField.dart';
import '../../../Components/Text/StaticLocalizeText.dart';
import '../../../Utils/Constants/ColorConstants.dart';
import '../../../Utils/Constants/RouteConstants.dart';

class TaskManagementDetailsScreen extends StatefulWidget {
  const TaskManagementDetailsScreen({super.key, required this.title});

  final Object title;

  @override
  State<TaskManagementDetailsScreen> createState() => _TaskManagementDetailsScreennState();
}

class _TaskManagementDetailsScreennState extends State<TaskManagementDetailsScreen> {
  late final Object title;

  @override
  initState() {
    this.title = widget.title;
  }

  final animationDuration = Duration(microseconds: 300);

  List<Appointments> appointOne = [
    Appointments(
        "Physician Satisfaction Surveys",
        "1 FEB 2024",
        "05 PM",
        "11 PM",
        true,
        "https://www.steverrobbins.com/wp-content/uploads/ceo-midjourney-office-980x653.jpg",
        "video",
        "in - out"),
    Appointments(
        "Physician Satisfaction Surveys",
        "1 FEB 2024",
        "05 PM",
        "11 PM",
        true,
        "https://www.steverrobbins.com/wp-content/uploads/ceo-midjourney-office-980x653.jpg",
        "video",
        "in - out"),
    Appointments(
        "Physician Satisfaction Surveys",
        "2 FEB 2024",
        "05 PM",
        "11 PM",
        true,
        "https://www.steverrobbins.com/wp-content/uploads/ceo-midjourney-office-980x653.jpg",
        "video",
        "in - out"),
    Appointments(
        "Physician Satisfaction Surveys",
        "3 FEB 2024",
        "05 PM",
        "11 PM",
        true,
        "https://www.steverrobbins.com/wp-content/uploads/ceo-midjourney-office-980x653.jpg",
        "video",
        "in - out"),
    Appointments(
        "Physician Satisfaction Surveys",
        "4 FEB 2024",
        "05 PM",
        "11 PM",
        true,
        "https://www.steverrobbins.com/wp-content/uploads/ceo-midjourney-office-980x653.jpg",
        "video",
        "in - out"),
    Appointments(
        "Muhammad Umair",
        "5 FEB 2024",
        "05 PM",
        "11 PM",
        true,
        "https://www.steverrobbins.com/wp-content/uploads/ceo-midjourney-office-980x653.jpg",
        "video",
        "in - out"),
    Appointments(
        "Muhammad Umair",
        "6 FEB 2024",
        "05 PM",
        "11 PM",
        true,
        "https://www.steverrobbins.com/wp-content/uploads/ceo-midjourney-office-980x653.jpg",
        "video",
        "in - out"),
    Appointments(
        "Muhammad Umair",
        "7 FEB 2024",
        "05 PM",
        "11 PM",
        true,
        "https://www.steverrobbins.com/wp-content/uploads/ceo-midjourney-office-980x653.jpg",
        "video",
        "in - out"),
    Appointments(
        "Muhammad Umair",
        "8 FEB 2024",
        "05 PM",
        "11 PM",
        true,
        "https://www.steverrobbins.com/wp-content/uploads/ceo-midjourney-office-980x653.jpg",
        "video",
        "in - out"),
    Appointments(
        "Muhammad Umair",
        "9 FEB 2024",
        "05 PM",
        "11 PM",
        true,
        "https://www.steverrobbins.com/wp-content/uploads/ceo-midjourney-office-980x653.jpg",
        "video",
        "in - out"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 16.0),
            child: CustomOutlineTextFormField(
              innerPadding: 10.0,
              hintText: "Search",
              keyboardType: TextInputType.name,
              borderSideColor: ColorConstants.lightGray,
              suffixIcon: Icon(
                Icons.cancel,
                color: ColorConstants.lightGray,
              ),
            ),
          ),
          SizedBox(
            height: 12.0,
          ),
          ListView.builder(
            physics: ClampingScrollPhysics(),
            shrinkWrap: true,
            scrollDirection: Axis.vertical,
            itemCount: appointOne.length,
            itemBuilder: (BuildContext context, int index) => Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InkWell(
                  onTap: () {
                    print("title : " + title.toString());
                    if (title.toString() == "not submit") {
                      Navigator.of(context).pushNamedAndRemoveUntil(
                          RouteConstant.satisfectionUI, (route) => true,
                          arguments: title);
                    } else {
                      Navigator.of(context).pushNamedAndRemoveUntil(
                          RouteConstant.doctorFaqsUI, (route) => true,
                          arguments: title);
                    }
                  },
                  child: Container(
                    margin: const EdgeInsets.all(6.0),
                    padding: const EdgeInsets.all(8.0),
                    decoration: BoxDecoration(
                        border: Border.all(color: ColorConstants.appLightPrimaryColor),
                        borderRadius: new BorderRadius.all(const Radius.circular(16.0))),
                    child: Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: Row(
                        children: [
                          Visibility(
                            visible: false,
                            child: CircleAvatar(
                              radius: 16.0,
                              backgroundImage: NetworkImage(appointOne[index].image),
                              backgroundColor: ColorConstants.whiteColor,
                            ),
                          ),
                          SizedBox(
                            width: 12.0,
                          ),
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                StaticLocalizedText(
                                  appointOne[index].name,
                                  fontWeight: FontWeight.bold,
                                  fontColor: ColorConstants.appLightPrimaryColor,
                                  maxLines: 2,
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(top: 4.0),
                                  child: StaticLocalizedText(
                                    "Duration: " +
                                        appointOne[index].startTime +
                                        " - " +
                                        appointOne[index].emdTime,
                                    fontColor: title.toString() == "not submit"
                                        ? ColorConstants.appRedColor
                                        : ColorConstants.appLightPrimaryColor,
                                    maxLines: 1,
                                  ),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ));
  }
}
