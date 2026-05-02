import 'package:flutter/material.dart';
import 'scanner_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Smart QR Router")),
      body: Center(
        child: ElevatedButton(
          child: const Text("Scan QR"),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => ScannerScreen()),
            );
          },
        ),
      ),
    );
  }
}