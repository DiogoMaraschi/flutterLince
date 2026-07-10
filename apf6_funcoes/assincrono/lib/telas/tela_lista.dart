import 'package:assincrono/main.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TelaLista extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Lista de Pessoas')),

      body: Consumer<EstadoListaDePessoas>(
        builder: (context, estado, child) {
          final pessoas = estado.pessoas;
          print(pessoas.length);
          return ListView.builder(
            itemCount: pessoas.length,
            itemBuilder: (context, index) {
              final p = pessoas[index];

              return ListTile(title: Text(p.nome), subtitle: Text(p.email));
            },
          );
        },
      ),
    );
  }
}
