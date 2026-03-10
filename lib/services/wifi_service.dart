import 'package:flutter/material.dart';
import 'package:wifi_scan/wifi_scan.dart';

class WiFiService extends ChangeNotifier {

  List<WiFiAccessPoint> networks = [];

  Future<void> scan() async {

    /// Check if scanning is supported
    final canScan = await WiFiScan.instance.canStartScan();

    if (canScan != CanStartScan.yes) {
      debugPrint("WiFi scan not allowed: $canScan");
      return;
    }

    /// Start scan
    await WiFiScan.instance.startScan();

    /// Get results
    networks = await WiFiScan.instance.getScannedResults();

    notifyListeners();
  }
}