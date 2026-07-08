import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Color corFundo = Colors.white;

  final random = Random();

  void sorteiaCor() {
    int vermelho = random.nextInt(256);
    int verde = random.nextInt(256);
    int azul = random.nextInt(256);

    setState(() {
      corFundo = Color.fromRGBO(vermelho, verde, azul, 1);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: corFundo,
        body: Center(
          child: ElevatedButton(
            onPressed: () {
              sorteiaCor();
            },
            child: Text('Clique aqui'),
          ),
        ),
      ),
    );
  }
}
