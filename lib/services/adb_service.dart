import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AdbService extends ChangeNotifier {

  String output = "";

  Future runCommand(String cmd) async {

    final res = await http.post(
      Uri.parse("http://localhost:5000/adb"),
      body: {"command": cmd},
    );

    output = res.body;

    notifyListeners();
  }
}