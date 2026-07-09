import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class Argumentos {
  final Color cor;
  final String nome;

  Argumentos(this.cor, this.nome);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/',
      routes: {
        '/': (context) => const TelaPrincipal(),
        TelaCor.routeName: (context) => const TelaCor(),
      },
    );
  }
}

class TelaPrincipal extends StatelessWidget {
  const TelaPrincipal({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Argumentos> botoes = [
      Argumentos(Colors.red, 'Vermelho'),
      Argumentos(Colors.green, 'Verde'),
      Argumentos(Colors.blue, 'Azul'),
      Argumentos(Colors.yellow, 'Amarelo'),
      Argumentos(Colors.black, 'Preto'),
      Argumentos(Colors.purple, 'Roxo'),
      Argumentos(Colors.brown, 'Marrom'),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tela Principal'),
        backgroundColor: Colors.amber,
      ),
      body: ListView(
        children: botoes.map((botao) {
          return SizedBox(
            width: double.infinity,
            height: 60,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: botao.cor,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  TelaCor.routeName,
                  arguments: botao,
                );
              },
              child: Text(botao.nome),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class TelaCor extends StatelessWidget {
  static const routeName = '/TelaCor';

  const TelaCor({super.key});

  @override
  Widget build(BuildContext context) {
    final argumentos = ModalRoute.of(context)!.settings.arguments as Argumentos;

    return Scaffold(
      appBar: AppBar(
        title: Text('Tela Cor ${argumentos.nome}'),
        backgroundColor: argumentos.cor,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: argumentos.cor,
        child: Center(
          child: ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('Voltar'),
          ),
        ),
      ),
    );
  }
}
