import 'dart:convert';

import 'package:hive_flutter/adapters.dart';
import 'package:path_provider/path_provider.dart';

import 'HiveBoxes.dart';

class HiveService {
  List<Box?> boxList = [];

  Future<List<Box?>> openBox() async {
    var dir = await getApplicationDocumentsDirectory();
    Hive.init(dir.path);
    // initBox = await Hive.openBox('Init Service');
    // dashboardBox = await Hive.openBox('DashBoard Service');
    localizationBox = await Hive.openBox('Localization Service');
    // keycloakUserBox = await Hive.openBox('KeyCloak Service');
    // cartBox = await Hive.openBox('Cart Items');
    // boxList.add(initBox);
    // boxList.add(dashboardBox);
    boxList.add(localizationBox);
    // boxList.add(keycloakUserBox);
    // boxList.add(cartBox);
    return boxList;
  }

  Future putData(dynamic data, {required boxName}) async {
    await boxName.clear();
    boxName.putAll(data);
  }

  // Future putCartData(List<ItemDataModel> data, {required Box boxName}) async {
  //   await boxName.clear();
  //   cartBox.;
  // }

  Future putList(dynamic data, {required Box boxName}) async {
    await boxName.clear();
    boxName.addAll(data);
  }

  Future clearHiveBox({required Box? boxName}) async {
    await boxName!.clear();
    print("${boxName.name} Cleared");
  }

  Map<String, dynamic>? parser(dynamic hiveMap) {
    final jsonString = jsonEncode(hiveMap);
    return jsonDecode(jsonString);
  }
}
