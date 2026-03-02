import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CalculatorUI(),
    );
  }
}

class CalculatorUI extends StatelessWidget {
  const CalculatorUI({super.key});

  Widget _btn(String text, {bool wide = false}) {
    return Expanded(
      flex: wide ? 2 : 1,
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: ElevatedButton(
          onPressed: () {}, // no logic yet
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 22),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text(text, style: const TextStyle(fontSize: 22)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: SafeArea(
        child: Column(
          children: [
            // Display
            Expanded(
              child: Container(
                alignment: Alignment.bottomRight,
                padding: const EdgeInsets.all(24),
                child: const Text(
                  "0",
                  style: TextStyle(fontSize: 52, fontWeight: FontWeight.bold),
                ),
              ),
            ),

            // Buttons
            Row(children: [_btn("AC"), _btn("+/-"), _btn("%"), _btn("÷")]),
            Row(children: [_btn("7"), _btn("8"), _btn("9"), _btn("×")]),
            Row(children: [_btn("4"), _btn("5"), _btn("6"), _btn("-")]),
            Row(children: [_btn("1"), _btn("2"), _btn("3"), _btn("+")]),
            Row(children: [_btn("0", wide: true), _btn("."), _btn("=")]),
          ],
        ),
      ),
    );
  }
}