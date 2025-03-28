import 'dart:async';
import 'dart:io';
import 'dart:math';
import 'dart:ui' as ui;
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:intl/intl.dart';
import 'package:native_exif/native_exif.dart';
import 'package:taurus/Components/ShowToast/ShowToast.dart';
import 'package:taurus/Model/DoctorModel/AddSlotRequestModel.dart';
import 'package:taurus/Utils/Constants/ColorConstants.dart';

import '../../Components/SideMenu/chw_side_menu.dart';
import '../../Components/SideMenu/doctor_side_menu.dart';
import '../../Components/SideMenu/patient_side_menu.dart';
import '../../Service/ConnectivityServices/connectivityServices.dart';
import '../globalvariables.dart';

class HelperFunction {
  String formatID(String input) {
    if (input.length != 13) {
      throw ArgumentError('Input must be exactly 13 characters long.');
    }

    return '${input.substring(0, 5)}-${input.substring(5, 12)}-${input.substring(12, 13)}';
  }

  changeDateTimeFormat(String? format, String? value, {bool convertToTimeOfDay = false}) {
    DateTime? dateTime;
    if (convertToTimeOfDay) {
      final timeOfDay = TimeOfDay.fromDateTime(DateTime.parse("0000-00-00 $value"));
      dateTime = DateTime.now().copyWith(hour: timeOfDay.hour, minute: timeOfDay.minute);
    } else {
      dateTime = DateTime.parse(value!);
    }

    return DateFormat(format ?? 'EEEE, d MMM, yyyy').format(dateTime);
  }

  generateTimeSlots(String startTime, String endTime, int sessionDuration) {
    DateFormat inputFormat = DateFormat('HH:mm');
    DateFormat outputFormat = DateFormat('hh:mm a');

    DateTime startDateTime = inputFormat.parse(startTime);
    DateTime endDateTime = inputFormat.parse(endTime);
    List<AppointmentsTime>? slots = [];

    while (startDateTime.isBefore(endDateTime)) {
      DateTime sessionEnd = startDateTime.add(Duration(minutes: sessionDuration));

      if (sessionEnd.isAfter(endDateTime)) {
        break; // Stop if the next slot end time exceeds the end time
      }

      slots.add(AppointmentsTime(
        sTime: outputFormat.format(startDateTime),
        eTime: outputFormat.format(sessionEnd),
      ));

      startDateTime = sessionEnd;
    }

    return slots;
  }

  bool checkMinimumTimeDifference(DateTime startTime, DateTime endTime) {
    var st = DateTime(DateTime.now().year, 1, 1, startTime.hour, startTime.minute);
    var et = DateTime(DateTime.now().year, 1, 1, endTime.hour, endTime.minute);
    Duration difference = et.difference(st);
    print('Difference:: $difference');
    return difference.inMinutes >= 15;
  }

  String formatDate(String dateString, {bool shortStyle = false, bool shortDate = false}) {
    DateTime parsedDate = DateTime.parse(dateString);
    if (shortStyle) {
      DateFormat dateFormat = DateFormat('dd MMM, EEE');
      return dateFormat.format(parsedDate);
    } else if (shortDate) {
      DateFormat dateFormat = DateFormat('dd MMM');
      return dateFormat.format(parsedDate);
    } else {
      DateFormat formatter = DateFormat('dd MMM y');
      String formattedDate = formatter.format(parsedDate);
      return formattedDate;
    }
  }

  Future<void> selectDate(BuildContext context, DateTime? initialDate, Function(String) onDateSelected,
      {DateTime? disablePreviousDate, bool isToSelection = false}) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: disablePreviousDate ?? DateTime(1900, 8),
      lastDate: DateTime(2101),
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: ColorScheme.light(primary: ColorConstants.appPrimaryColor),
            buttonTheme: ButtonThemeData(textTheme: ButtonTextTheme.primary),
          ),
          child: child!,
        );
      },
    );

    if (picked != null && picked != initialDate) {
      initialDate = picked;
      var formattedDate = DateFormat('yyyy-MM-dd').format(initialDate);
      print(formattedDate);
      onDateSelected(formattedDate);
    }
  }

  Widget getDrawer(BuildContext context) {
    if (userType == "chw") {
      return const CHWSideMenu();
    } else if (userType == 'doctor') {
      return const DoctorSideMenu();
    } else {
      return const PatientSideMenu();
    }
  }

  Future<File> compressImage(File file) async {
    // Compress the image
    print("Compressing the image");
    final compressedImage = await FlutterImageCompress.compressAndGetFile(
        file.absolute.path, '${file.parent.path}/${getRandomString(4)}.jpg',
        // Provide the path for the compressed image
        quality: 50, // Adjust the quality as per your requirements (0 - 100)
        minWidth: 800, // Set the target width
        minHeight: 600,
        keepExif: true);
    print("Path:: ${compressedImage?.path}");
    Exif exif = await Exif.fromPath(compressedImage!.path);
    // attributes = await exif!.getAttributes();
    final dateFormat = DateFormat('yyyy:MM:dd HH:mm:ss');
    await exif.writeAttribute('DateTimeOriginal', dateFormat.format(DateTime.now()));
    return File(compressedImage.path);
  }

  static const _chars = 'AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsTtUuVvWwXxYyZz1234567890';
  final Random _rnd = Random();

  String getRandomString(int length) =>
      String.fromCharCodes(Iterable.generate(length, (_) => _chars.codeUnitAt(_rnd.nextInt(_chars.length))));

  bool hasTextOverflow(String text, TextStyle style, double textScaleFactor,
      {double minWidth = 0, double maxWidth = double.infinity, int maxLines = 2}) {
    final TextPainter textPainter = TextPainter(
      text: TextSpan(text: text, style: style),
      maxLines: maxLines,
      textDirection: ui.TextDirection.ltr,
      textScaleFactor: textScaleFactor,
    )..layout(minWidth: minWidth, maxWidth: maxWidth);
    return textPainter.didExceedMaxLines;
  }
}
