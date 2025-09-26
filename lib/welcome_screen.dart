import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  final String email;

  const WelcomeScreen({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nebula IoT - Bienvenida')),
      body: Center(
        child: Text(
          'Bienvenido $email',
          style: const TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}