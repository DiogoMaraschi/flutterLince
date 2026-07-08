import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final random = Random();

  String textoBotaoForma = 'Mudar para Quadrado';

  Color corForma = Colors.black;

  BoxShape forma = BoxShape.circle;

  void mudaCor() {
    setState(() {
      final vermelho = random.nextInt(256);
      final azul = random.nextInt(256);
      final verde = random.nextInt(256);

      corForma = Color.fromRGBO(vermelho, verde, azul, 1);
    });
  }

  void mudaForma() {
    setState(() {
      if (forma == BoxShape.circle) {
        forma = BoxShape.rectangle;
        textoBotaoForma = 'Mudar para Circulo';
      } else {
        forma = BoxShape.circle;
        textoBotaoForma = 'Mudar para Quadrado';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Troca Cor e Forma')),
        body: Center(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      mudaForma();
                    },
                    child: Text(textoBotaoForma),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      mudaCor();
                    },
                    child: Text('Cor aleatória'),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(shape: forma, color: corForma),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
