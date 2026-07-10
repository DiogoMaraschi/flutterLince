import 'package:flutter/material.dart';

class telaInicial extends StatelessWidget {
  const telaInicial({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Cadastro')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                print('botao 1');
              },
              child: Text('Cadastrar Pessoa'),
            ),
            ElevatedButton(
              onPressed: () {
                print('botao 2');
              },
              child: Text('Listar Pessoas'),
            ),
          ],
        ),
      ),
    );
  }
}
