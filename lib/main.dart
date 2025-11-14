import 'package:fac/uuid_factory.dart';
import 'package:flutter/material.dart';
import 'package:fac/services/ble_advertiser.dart';
import 'package:fac/services/ble_scanner.dart';
import 'dart:developer' as developer;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Find And Connect'),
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
  String advertiseStatus = "Start";
  String scanStatus = "Start";
  final advertiser = BleAdvertiser();
  final scanner = BleScanner();
  void onPressedAdvertise() async {
    try {
      if (advertiseStatus == "Start") {
        await advertiser.startAdvertising(UuidFactory.generateUuid());
        setState(() {
          advertiseStatus = "Stop";
        });
      } else {
        await advertiser.stopAdvertising();
        setState(() {
          advertiseStatus = "Start";
        });
      }
    } catch (e) {
      developer.log('Error: $e');
    }
  }

  void onPressedScan() async {
    try {
      if (scanStatus == "Start") {
        await scanner.startScan(onResult: (result) {
          developer.log('Scanned device: ${result.device.platformName}');
        });
        setState(() {
          scanStatus = "Stop";
        });
      } else {
        await scanner.stopScan();
        setState(() {
          scanStatus = "Start";
        });
      }
    } catch (e) {
      developer.log('Error: $e');
    }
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
            ElevatedButton(
                onPressed: onPressedAdvertise,
                child: Text("$advertiseStatus Advertise")),
            ElevatedButton(
                onPressed: onPressedScan, child: Text("$scanStatus Scan"))
          ],
        )));
  }
}
