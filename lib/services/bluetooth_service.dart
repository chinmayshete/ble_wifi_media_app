import 'package:flutter/material.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';

class BluetoothService extends ChangeNotifier {

  List<BluetoothDevice> devices = [];

  /// Start scanning for BLE devices
  void scanDevices() {

    devices.clear();

    FlutterBluePlus.startScan(
      timeout: const Duration(seconds: 5),
    );

    FlutterBluePlus.scanResults.listen((results) {

      final uniqueDevices = <String, BluetoothDevice>{};

      for (ScanResult r in results) {
        final device = r.device;
        uniqueDevices[device.remoteId.str] = device;
      }

      devices = uniqueDevices.values.toList();

      notifyListeners();
    });
  }

  /// Connect to selected device
  Future<void> connect(BluetoothDevice device) async {
    try {
      await device.connect();
    } catch (e) {
      debugPrint("Connection error: $e");
    }
  }

}