import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() {
    return _MyAppState();
  }
}

class _MyAppState extends State<MyApp> {
  final random = Random();

  final List<String> botoes = ['A', 'B', 'C'];

  String botaoCorreto = '';
  int tentativas = 0;
  String mensagem = '';
  Color corFundo = Colors.white;

  @override
  void initState() {
    super.initState();

    botaoCorreto = botoes[random.nextInt(botoes.length)];
  }

  void verificar(String botaoEscolhido) {
    setState(() {
      if (botaoEscolhido == botaoCorreto) {
        mensagem = 'Você acertou!';
        corFundo = Colors.green;
      } else {
        tentativas++;

        if (tentativas >= 2) {
          mensagem = 'Você perdeu';
          corFundo = Colors.red;
        } else {
          mensagem = 'Tente novamente';
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: corFundo,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(mensagem),

              ElevatedButton(
                onPressed: () {
                  verificar('A');
                },
                child: const Text('A'),
              ),

              ElevatedButton(
                onPressed: () {
                  verificar('B');
                },
                child: const Text('B'),
              ),

              ElevatedButton(
                onPressed: () {
                  verificar('C');
                },
                child: const Text('C'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
