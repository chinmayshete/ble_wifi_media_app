import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/diagnostics_service.dart';

class DiagnosticsScreen extends StatelessWidget {
  const DiagnosticsScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final diag = Provider.of<DiagnosticsService>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Device Diagnostics")),
      floatingActionButton: FloatingActionButton(
        onPressed: diag.loadInfo,
        child: const Icon(Icons.refresh),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Text(diag.info),
      ),
    );
  }
}