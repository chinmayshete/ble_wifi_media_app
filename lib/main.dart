import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'screens/home_screen.dart';
import 'screens/bluetooth_screen.dart';
import 'screens/wifi_screen.dart';
import 'screens/media_screen.dart';
import 'screens/diagnostics_screen.dart';

import 'services/bluetooth_service.dart';
import 'services/wifi_service.dart';
import 'services/media_service.dart';
import 'services/diagnostics_service.dart';
import 'services/adb_service.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => BluetoothService()),
        ChangeNotifierProvider(create: (_) => WiFiService()),
        ChangeNotifierProvider(create: (_) => MediaService()),
        ChangeNotifierProvider(create: (_) => DiagnosticsService()),
        ChangeNotifierProvider(create: (_) => AdbService()),
      ],
      child: const TesterApp(),
    ),
  );
}

class TesterApp extends StatelessWidget {
  const TesterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Device Tester',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      routes: {
        "/": (context) => const HomeScreen(),
        "/bluetooth": (context) => const BluetoothScreen(),
        "/wifi": (context) => const WifiScreen(),
        "/media": (context) => const MediaScreen(),
        "/diagnostics": (context) => const DiagnosticsScreen(),
      },
    );
  }
}