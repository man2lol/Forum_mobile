import 'package:flutter/material.dart';

class AproposPage extends StatelessWidget {
  const AproposPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('À propos')),
      body: const Padding(
        padding: EdgeInsets.all(24.0),
        child: Text(
          'Bienvenue sur notre application de forum !',
          style: TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}