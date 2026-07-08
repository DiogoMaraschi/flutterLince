import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

enum EstadoJogo { jogando, ganhou, perdeu }

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(body: Center(child: MyWidget())),
    );
  }
}

class MyWidget extends StatefulWidget {
  const MyWidget({super.key});

  @override
  State<MyWidget> createState() {
    return _MyWidgetState();
  }
}

class _MyWidgetState extends State<MyWidget> {
  final random = Random();

  int botaoCorreto = 0;
  int tentativas = 0;

  int vitorias = 0;
  int derrotas = 0;

  EstadoJogo estado = EstadoJogo.jogando;

  @override
  void initState() {
    super.initState();

    sortearBotao();
  }

  void sortearBotao() {
    botaoCorreto = random.nextInt(3);
  }

  void tentativa(int opcao) {
    setState(() {
      if (opcao == botaoCorreto) {
        estado = EstadoJogo.ganhou;
        vitorias++;
      } else {
        tentativas++;

        if (tentativas >= 2) {
          estado = EstadoJogo.perdeu;
          derrotas++;
        }
      }
    });
  }

  void reiniciar() {
    setState(() {
      tentativas = 0;
      estado = EstadoJogo.jogando;
      sortearBotao();
    });
  }

  @override
  Widget build(BuildContext context) {
    return switch (estado) {
      EstadoJogo.jogando => telaJogando(),

      EstadoJogo.ganhou => telaResultado(Colors.green, 'Você ganhou'),

      EstadoJogo.perdeu => telaResultado(Colors.red, 'Você perdeu'),
    };
  }

  Widget telaJogando() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('Vitórias: $vitorias'),

        Text('Derrotas: $derrotas'),

        ElevatedButton(
          onPressed: () {
            tentativa(0);
          },
          child: const Text('A'),
        ),

        ElevatedButton(
          onPressed: () {
            tentativa(1);
          },
          child: const Text('B'),
        ),

        ElevatedButton(
          onPressed: () {
            tentativa(2);
          },
          child: const Text('C'),
        ),
      ],
    );
  }

  Widget telaResultado(Color cor, String texto) {
    return Container(
      color: cor,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(texto),

          Text('Vitórias: $vitorias'),

          Text('Derrotas: $derrotas'),

          ElevatedButton(onPressed: reiniciar, child: const Text('Reiniciar')),
        ],
      ),
    );
  }
}
