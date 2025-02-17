library globals;

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

int globalInt = 0;
int? userProfileId;
String? userType;
String? loggedInAs;
String? userEncryptedId;
bool globalBoolean = true;
String globalString = "";
double globalDouble = 10.0;
final GlobalKey<ScaffoldState> globalKey = GlobalKey();
String comeFrom = "";
List<String> gender = ['Male', 'Female', 'Transgender'];
List<String> bloodGroup = ['O+', 'A+', 'B+', 'AB+', 'O-', 'A-', 'B-', 'AB-'];
List<String> maritalStatus = ['Married', 'Divorced', 'Separated', 'Unmarried'];
List<String> relations = ['Father', 'Mother', 'Wife', 'Son', 'Daughter', 'Brother', 'Sister'];
List colors = [];
String? fcmToken;
String? fcmPayload;
final RegExp nameRegExp = RegExp('[a-zA-Z]');
Position? position;

///
int? selectedAppointmentDoctorId;
int? selectedAppointmentPatientId;
int? selectedAppointmentId;
