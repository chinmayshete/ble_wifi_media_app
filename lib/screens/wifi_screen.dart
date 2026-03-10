import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/wifi_service.dart';

class WifiScreen extends StatelessWidget {
  const WifiScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final wifi = Provider.of<WiFiService>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("WiFi Scanner")),
      floatingActionButton: FloatingActionButton(
        onPressed: wifi.scan,
        child: const Icon(Icons.wifi),
      ),
      body: ListView.builder(
        itemCount: wifi.networks.length,
        itemBuilder: (context, index) {

          final net = wifi.networks[index];

          return ListTile(
            title: Text(net.ssid),
            subtitle: Text("Signal: ${net.level}"),
          );
        },
      ),
    );
  }
}