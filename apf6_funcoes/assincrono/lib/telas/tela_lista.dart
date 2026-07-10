import 'package:assincrono/main.dart';
import 'package:assincrono/model/tipo_sanguineo.dart';
import 'package:assincrono/telas/tela_formulario.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TelaLista extends StatefulWidget {
  @override
  State<TelaLista> createState() => _TelaListaState();
}

class _TelaListaState extends State<TelaLista> {
  String filtro = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Lista de Pessoas')),

      body: Column(
        children: [
          TextField(
            onChanged: (value) {
              setState(() {
                filtro = value;
              });
            },
          ),
          Expanded(
            child: Consumer<EstadoListaDePessoas>(
              builder: (context, estado, child) {
                final pessoas = estado.pessoas.where((pessoa) {
                  return pessoa.nome.toLowerCase().contains(
                    filtro.toLowerCase(),
                  );
                }).toList();
                print(pessoas.length);
                return ListView.builder(
                  itemCount: pessoas.length,
                  itemBuilder: (context, index) {
                    final p = pessoas[index];

                    return Container(
                      color: corTipoSanguineo(p.tipoSanguineo),
                      child: ListTile(
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) {
                                      return TelaFormulario(pessoa: p);
                                    },
                                  ),
                                );
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete),
                              onPressed: () {
                                estado.excluir(p);
                              },
                            ),
                          ],
                        ),
                        title: Text(p.nome),
                        subtitle: Text(
                          'E-mail: ${p.email}\n'
                          'Telefone: ${p.telefone}\n'
                          'GitHub: ${p.github}\n'
                          'Tipo sanguíneo: ${nomeTipoSanguineo(p.tipoSanguineo)}',
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
