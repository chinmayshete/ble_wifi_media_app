import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Widget buildButton(BuildContext context, String title, String route) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: ElevatedButton(
        onPressed: () => Navigator.pushNamed(context, route),
        child: Text(title),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Device Tester")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            buildButton(context, "Bluetooth Scanner", "/bluetooth"),
            buildButton(context, "WiFi Scanner", "/wifi"),
            buildButton(context, "Media Player", "/media"),
            buildButton(context, "Device Diagnostics", "/diagnostics"),
          ],
        ),
      ),
    );
  }
}