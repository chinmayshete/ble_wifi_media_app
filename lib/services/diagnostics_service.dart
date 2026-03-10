import 'package:flutter/material.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:battery_plus/battery_plus.dart';

class DiagnosticsService extends ChangeNotifier {

  String info = "";

  Future loadInfo() async {

    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    Battery battery = Battery();

    final android = await deviceInfo.androidInfo;
    final level = await battery.batteryLevel;

    info = """
Model: ${android.model}
Brand: ${android.brand}
Android Version: ${android.version.release}
Battery: $level%
""";

    notifyListeners();
  }
}