import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/bluetooth_service.dart';

class BluetoothScreen extends StatelessWidget {
  const BluetoothScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final bt = Provider.of<BluetoothService>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Bluetooth Scanner")),
      floatingActionButton: FloatingActionButton(
        onPressed: bt.scanDevices,
        child: const Icon(Icons.search),
      ),
      body: ListView.builder(
        itemCount: bt.devices.length,
        itemBuilder: (context, index) {

          final device = bt.devices[index];

          return ListTile(
            title: Text(device.name.isEmpty ? "Unknown Device" : device.name),
            subtitle: Text(device.id.toString()),
            trailing: ElevatedButton(
              child: const Text("Connect"),
              onPressed: () => bt.connect(device),
            ),
          );
        },
      ),
    );
  }
}