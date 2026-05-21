import 'package:flutter/material.dart';

class InkWellTest extends StatefulWidget {
  const InkWellTest({super.key});

  @override
  State<InkWellTest> createState() => _InkWellTestState();
}

class _InkWellTestState extends State<InkWellTest> {
  // true = interface 1
  // false = interface 2
  bool afficherInterface1 = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Test InkWell')),
      body: Center(child: afficherInterface1 ? interface1() : interface2()),
    );
  }

  // ---------------- INTERFACE 1 ----------------
  Widget interface1() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        InkWell(
          onTap: () {
            setState(() {
              afficherInterface1 = false;
            });
          },
          child: Column(
            children: [
            const Icon(Icons.info, size: 80, color: Colors.blue),
              

              const SizedBox(height: 10),
              const Text(
                "Appuyez sur l'image afin d'obtenir la\nsignification du panneau",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ---------------- INTERFACE 2 ----------------
  Widget interface2() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        InkWell(
          onLongPress: () {
            setState(() {
              afficherInterface1 = true;
            });
          },
          child: const Text(
            "ℹ Vous devez passer à droite",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.red,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          "Faites un longPress sur le texte en rouge pour\nréinitialiser",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.blue,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
