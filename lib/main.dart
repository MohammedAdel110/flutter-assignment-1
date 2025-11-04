import 'package:flutter/material.dart';
import 'home_screen.dart'; // Import the new home screen file

void main() {
  runApp(const NameTransferApp());
}

// --- App Root ---

class NameTransferApp extends StatelessWidget {
  const NameTransferApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Name Transfer Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blueGrey,
        useMaterial3: true,
      ),
      // Set the initial screen
      home: const HomeScreen(),
    );
  }
}
