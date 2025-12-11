import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  static const platform = MethodChannel('app_blocker_channel');

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Future<void> openAccessibility() async {
    try {
      await MyApp.platform.invokeMethod('openAccessibilitySettings');
    } on PlatformException catch (e) {
      debugPrint("PlatformException: ${e.message}");
    }
  }

  Future<void> openBatterySettings() async {
    try {
      await MyApp.platform.invokeMethod('openBatteryOptimizationSettings');
    } on PlatformException catch (e) {
      debugPrint("PlatformException: ${e.message}");
    }
  }

  Future<void> startForegroundService() async {
    try {
      await MyApp.platform.invokeMethod('startForegroundService');
    } on PlatformException catch (e) {
      debugPrint("startForegroundService error: ${e.message}");
    }
  }

  Future<void> hideLauncherIcon(bool hide) async {
    try {
      await MyApp.platform.invokeMethod('setLauncherHidden', {'hide': hide});
    } on PlatformException catch (e) {
      debugPrint("hideLauncherIcon error: ${e.message}");
    }
  }

  bool isServiceRunning = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'System Helper',
      home: Scaffold(
        appBar: AppBar(title: const Text('System Helper')),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
            isServiceRunning?  const  Text(
                'Steps (do these after installing APK):\n1) Open Accessibility settings -> enable "PUBG Blocker Service".\n2) Open Battery optimization -> Exclude app (so service remains alive).\n3) (Optional) Hide launcher icon.',
                style: TextStyle(fontSize: 14),
              ):SizedBox(),
              const SizedBox(height: 16),
              ElevatedButton(
                onLongPress: () {
                  
                  setState(() {
                    isServiceRunning = !isServiceRunning;
                  });
                },
                onPressed: openAccessibility,
                child: const Text('Open Accessibility Settings'),
              ),
              const SizedBox(height: 8),
              ElevatedButton(
                onPressed: openBatterySettings,
                child: const Text('Open Battery Optimization Settings'),
              ),
              const SizedBox(height: 8),
              ElevatedButton(
                onPressed: startForegroundService,
                child: const Text('Start Background Service (recommended)'),
              ),
              const SizedBox(height: 8),
              ElevatedButton(
                onPressed: () => hideLauncherIcon(true),
                child: const Text('Hide Launcher Icon (optional)'),
              ),
              const SizedBox(height: 8),
              ElevatedButton(
                onPressed: () => hideLauncherIcon(false),
                child: const Text('Show Launcher Icon (if hidden)'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
