import 'package:flutter/material.dart';
import 'package:mobile/services/health_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Health Connect Permissions'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final HealthService _healthService = HealthService();
  bool? _hasPermissions;

  Future<void> _requestPermissions() async {
    final now = DateTime.now();
    // Fetching vitals triggers the configure and requestAuthorization flow in health_service.
    final vitals = await _healthService.fetchAllVitals(
      startTime: now.subtract(const Duration(days: 1)),
      endTime: now,
    );

    setState(() {
      _hasPermissions = vitals != null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_hasPermissions == null)
              const Text(
                'Press the button to request Health Connect permissions.',
              )
            else if (_hasPermissions!)
              const Text(
                'Permissions Granted!',
                style: TextStyle(color: Colors.green, fontSize: 18),
              )
            else
              const Text(
                'Permissions Denied.',
                style: TextStyle(color: Colors.red, fontSize: 18),
              ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _requestPermissions,
              child: const Text('Authorize Health Connect'),
            ),
          ],
        ),
      ),
    );
  }
}
