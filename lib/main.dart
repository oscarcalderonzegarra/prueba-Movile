import 'package:flutter/material.dart';
import '/login_screen.dart';

void main() => runApp(const NebulaIoTApp());

class NebulaIoTApp extends StatelessWidget {
  const NebulaIoTApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nebula IoT',
      theme: ThemeData(
        primarySwatch: Colors.red,
      ),
      home: const LoginScreen(),
    );
  }
}
